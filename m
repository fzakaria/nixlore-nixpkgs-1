From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Wed, 18 Jun 2025 07:16:22 +0000
Message-ID: <384974.c2982980513@nixpkgs.nixlore.dev>
In-Reply-To: <384974@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#issuecomment-2982980513
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm odd, frontend build for radarr on darwin and sonarr on linux is failing now... Could be OOM though, I'll try building both separately

Linux build issue was indeed just OOM (confirmed building on another machine now), but on darwin I get these two failing tests:

- `should_add_collection_movie_if_valid_mediainfo`:
  ```
  Moq.MockException : 
  Expected invocation on the mock once, but was 0 times: v => v.AddToCollection(It.Is<TraktCollectMoviesResource>(t => (((t.Movies.First<TraktCollectMovie>().Audio == "dts" && t.Movies.First<TraktCollectMovie>().AudioChannels == "5.1") && t.Movies.First<TraktCollectMovie>().Resolution == "uhd_4k") && t.Movies.First<TraktCollectMovie>().MediaType == "bluray") && t.Movies.First<TraktCollectMovie>().Hdr == "hdr10"), It.IsAny<string>())
  
  Performed invocations:
     Mock<ITraktProxy:2> (v):
        ITraktProxy.AddToCollection(TraktCollectMoviesResource, "")
  ```
- `should_format_audio_channels_to_one_decimal_when_adding_collection_movie`:
  ```
  Moq.MockException : 
  Expected invocation on the mock once, but was 0 times: v => v.AddToCollection(It.Is<TraktCollectMoviesResource>(t => (((t.Movies.First<TraktCollectMovie>().Audio == "dts" && t.Movies.First<TraktCollectMovie>().AudioChannels == "2.0") && t.Movies.First<TraktCollectMovie>().Resolution == "uhd_4k") && t.Movies.First<TraktCollectMovie>().MediaType == "bluray") && t.Movies.First<TraktCollectMovie>().Hdr == "hdr10"), It.IsAny<string>())
  
  Performed invocations:
     Mock<ITraktProxy:3> (v):
        ITraktProxy.AddToCollection(TraktCollectMoviesResource, "")
  ```
Both tests haven't been touched in years upstream, so I'm somehow doubtful the update caused them to break, and they passed before in a previous nixpkgs-review run... (and are passing on Linux)

For now I'd just disable both of them for darwin specifically.
