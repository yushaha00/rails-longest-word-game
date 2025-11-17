require "json"
require "open-uri"

class GamesController < ApplicationController
  def new
    @letters = Array.new(10) { ("A".."Z").to_a.sample }
  end

  def score
    @word = params[:word].to_s.strip.downcase
    @letters = params[:letters].downcase.split(" ")
    @message = ""

    if !word_in_grid?(@word, @letters)
      @message = "The word can't be built out of the grid"
    elsif !english_word?(@word)
      @message = "Sorry but #{@word} does not seem to be a valid English word"
    else
      @score = @word.length
      @message = "Congratulations! #{@word} is a valid English word"
    end
  end

  private

  def word_in_grid?(word, letters)
    word.chars.all? { |letter| letters.include?(letter) }
  end

  def english_word?(word)
    url = "https://dictionary.lewagon.com/#{word}"
    word_result = URI.open(url).read
    JSON.parse(word_result)["found"]
  rescue OpenURI::HTTPError
    false
  end
end
