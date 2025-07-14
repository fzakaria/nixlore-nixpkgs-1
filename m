From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Mon, 14 Jul 2025 20:45:07 +0000
Message-ID: <424368.rc2205776351@nixpkgs.nixlore.dev>
In-Reply-To: <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2205776351
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -553,6 +556,17 @@ let
> [...]
> +  env' =
> +    {
> +      LANG = "en_US.UTF-8"; # GHC needs the locale configured during the Haddock phase.
> +    }
> +    # Implicit pointer to integer conversions are errors by default since clang 15.
> +    # Works around https://gitlab.haskell.org/ghc/ghc/-/issues/23456.
> +    // optionalAttrs (stdenv.hasCC && stdenv.cc.isClang) {
> +      NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";

The simplest way (at the moment) to work around [the mentioned problem](https://github.com/NixOS/nixpkgs/pull/424368/files#r2201939852) would be:

```suggestion
      NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion " + env.NIX_CFLAGS_COMPILE or "";
```
