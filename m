From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elm: refactor file structure
Date: Thu, 28 Mar 2024 16:32:08 +0000
Message-ID: <299780.rc1543276567@nixpkgs.nixlore.dev>
In-Reply-To: <299780.rc1543266657@nixpkgs.nixlore.dev>
References: <299780@nixpkgs.nixlore.dev> <299780.rc1543266657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299780#discussion_r1543276567
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/avh4-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/avh4-lib.nix
> @@ -22,7 +21,10 @@ mkDerivation {
> [...]
>    testToolDepends = [ tasty-discover ];
> -  doHaddock = false;
>    description = "Common code for haskell projects";
>    license = lib.licenses.bsd3;
> +
> +  # Added manually
> +  configureFlags = [ "--ghc-option=-Wno-error=unused-packages" ];
> +  doHaddock = false;

Sounds much better.
