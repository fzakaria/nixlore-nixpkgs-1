From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Sat, 28 Sep 2024 18:45:24 +0000
Message-ID: <344849.rc1779733066@nixpkgs.nixlore.dev>
In-Reply-To: <344849.patch.2668d660b6ce@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev> <344849.patch.2668d660b6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849#discussion_r1779733066
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -215,35 +217,33 @@ let
> [...]
> -        fi
> -      '');
> +    (toVimPlugin (stdenv.mkDerivation {
> +      name = "treesitter-grammar-${name}";
> +
> +      origGrammar = grammar;
> +      grammarName = name;
> +      installQueries = false;

Should this be in `passthru`? I don't really know what `passthru` is for to be honest.
