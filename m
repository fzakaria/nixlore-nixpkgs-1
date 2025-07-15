From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Tue, 15 Jul 2025 09:29:40 +0000
Message-ID: <424368.rc2206974702@nixpkgs.nixlore.dev>
In-Reply-To: <424368.rc2205776351@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.rc2205776351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2206974702
X-GitHub-Login: wolfgangwalther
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

Hm, no, AFAIK `env.xxx` should be bare strings, not anything else.

Edit: Right, it's checked in `mkDerivation`:

https://github.com/NixOS/nixpkgs/blob/9b2b281ea87a7362123163b3f643eba94cb2feea/pkgs/stdenv/generic/make-derivation.nix#L779-L799

> The `env` attribute set can only contain derivation, string, boolean or integer attributes.
