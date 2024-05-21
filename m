From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Tue, 21 May 2024 01:06:16 +0000
Message-ID: <313173.rc1607457786@nixpkgs.nixlore.dev>
In-Reply-To: <313173.rc1607418619@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev> <313173.rc1607418619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#discussion_r1607457786
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -50,14 +50,7 @@ in
> [...]
> -      wxGTK = wxGTK32;
> -      parallelBuild = true;
> -      autoconf = buildPackages.autoconf269;
> -      exdocSupport = true;
> -      exdoc = self.packages.erlang_26.ex_doc;
> -      inherit wxSupport systemdSupport;
> -    };
> +    erlang_27-rc3 = self.interpreters.erlang_27;

> if you are in the `#nix` channel of the Erlanger slack 

Sorry. I don't use slack and I don't know this channel. I stopped with Erlang/Elixir several years ago. I still appreciate the technology. But I'm no longer active in it.

> would love to discuss ways we could simplify the erlang tags.

What do you mean?

> Looks like you did the replacement of `erlangR` -> `erlang_` but we never deprecated the old tags. 

Feel free to do it. It's been a while.

> Also looks like there are some dangling aliases for old versions too.

Erlang & Elixir are lacking upkeep. There are few people doing upkeep. The work you are doing here is important. Because you took an interest in it. I remember finding several problems in how things are structure for Elixir. Like, overrides not working, or some other issue that I don't recall correctly. It is possible to use a better Nix structure, but I suggest you to start slowly with basic things before diving deeper.

I remember having thought about a way to speed up builds with cache for dependencies. But it never materialized. Nix and Elixir is a good match. I wish I had found Nix earlier when I was still using Erlang/Elixir.

Communication today was messy. But I think, you came out of it with a better understanding.
