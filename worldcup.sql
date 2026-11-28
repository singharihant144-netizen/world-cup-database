--
-- PostgreSQL database dump
-- World Cup Database (worldcup)
--

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE IF EXISTS worldcup;
CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';
ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;
SET search_path = public, pg_catalog;

CREATE TABLE public.teams (
    team_id SERIAL PRIMARY KEY,
    name VARCHAR(60) UNIQUE NOT NULL
);
CREATE TABLE public.games (
    game_id SERIAL PRIMARY KEY,
    year INT NOT NULL,
    round VARCHAR(60) NOT NULL,
    winner_id INT NOT NULL REFERENCES teams(team_id),
    opponent_id INT NOT NULL REFERENCES teams(team_id),
    winner_goals INT NOT NULL,
    opponent_goals INT NOT NULL
);

ALTER TABLE public.teams OWNER TO freecodecamp;
ALTER TABLE public.games OWNER TO freecodecamp;
ALTER SEQUENCE public.teams_team_id_seq OWNER TO freecodecamp;
ALTER SEQUENCE public.games_game_id_seq OWNER TO freecodecamp;

INSERT INTO public.teams (name) VALUES
('France'),
('Croatia'),
('Belgium'),
('England'),
('Russia'),
('Sweden'),
('Brazil'),
('Uruguay'),
('Colombia'),
('Switzerland'),
('Japan'),
('Mexico'),
('Denmark'),
('Spain'),
('Portugal'),
('Argentina'),
('Germany'),
('Netherlands'),
('Costa Rica'),
('Chile'),
('Nigeria'),
('Algeria'),
('Greece'),
('United States');

INSERT INTO public.games (year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES
(2018, 'Final', 1, 2, 4, 2),
(2018, 'Third Place', 3, 4, 2, 0),
(2018, 'Semi-Final', 2, 4, 2, 1),
(2018, 'Semi-Final', 1, 3, 1, 0),
(2018, 'Quarter-Final', 2, 5, 3, 2),
(2018, 'Quarter-Final', 4, 6, 2, 0),
(2018, 'Quarter-Final', 3, 7, 2, 1),
(2018, 'Quarter-Final', 1, 8, 2, 0),
(2018, 'Eighth-Final', 4, 9, 2, 1),
(2018, 'Eighth-Final', 6, 10, 1, 0),
(2018, 'Eighth-Final', 3, 11, 3, 2),
(2018, 'Eighth-Final', 7, 12, 2, 0),
(2018, 'Eighth-Final', 2, 13, 2, 1),
(2018, 'Eighth-Final', 5, 14, 2, 1),
(2018, 'Eighth-Final', 8, 15, 2, 1),
(2018, 'Eighth-Final', 1, 16, 4, 3),
(2014, 'Final', 17, 16, 1, 0),
(2014, 'Third Place', 18, 7, 3, 0),
(2014, 'Semi-Final', 16, 18, 1, 0),
(2014, 'Semi-Final', 17, 7, 7, 1),
(2014, 'Quarter-Final', 18, 19, 1, 0),
(2014, 'Quarter-Final', 16, 3, 1, 0),
(2014, 'Quarter-Final', 7, 9, 2, 1),
(2014, 'Quarter-Final', 17, 1, 1, 0),
(2014, 'Eighth-Final', 7, 20, 2, 1),
(2014, 'Eighth-Final', 9, 8, 2, 0),
(2014, 'Eighth-Final', 1, 21, 2, 0),
(2014, 'Eighth-Final', 17, 22, 2, 1),
(2014, 'Eighth-Final', 18, 12, 2, 1),
(2014, 'Eighth-Final', 19, 23, 2, 1),
(2014, 'Eighth-Final', 16, 10, 1, 0),
(2014, 'Eighth-Final', 3, 24, 2, 1);
