From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Sun, 29 Sep 2024 17:47:44 +0000
Message-ID: <344849.rc1780097015@nixpkgs.nixlore.dev>
In-Reply-To: <344849.rc1779733066@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev> <344849.rc1779733066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849#discussion_r1780097015
X-GitHub-Login: PerchunPak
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

`passthru` is for settings, that are not available during build, and thus don't trigger a rebuild. In Vim plugins it's used for dependencies, because you don't have plugin dependencies during the build (it only downloads a GitHub repo and reorganizes some files)

https://nixos.org/manual/nixpkgs/unstable/#chap-passthru
