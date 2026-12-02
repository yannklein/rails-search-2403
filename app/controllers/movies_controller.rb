class MoviesController < ApplicationController
  def index
    keyword = params["query"]
    @movies = Movie.all
    if keyword.present?
      # @movies = @movies.where("title ILIKE ?", "%#{params[:query]}%")

      # sql_subquery = "title ILIKE :query OR synopsis ILIKE :query"
      # @movies = @movies.where(sql_subquery, query: "%#{params[:query]}%")

      # sql_subquery = <<~SQL
      #   movies.title @@ :query
      #   OR movies.synopsis @@ :query
      #   OR directors.first_name @@ :query
      #   OR directors.last_name @@ :query
      # SQL
      # @movies = @movies.joins(:director).where(sql_subquery, query: params[:query])

      # @movies = Movie.search_by_title_and_synopsis(params[:query])
      @movies = Movie.global_search(params[:query])

    end
  end
end
