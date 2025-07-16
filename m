From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Wed, 16 Jul 2025 07:44:53 +0000
Message-ID: <424368.rc2209563032@nixpkgs.nixlore.dev>
In-Reply-To: <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2209563032
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -553,6 +556,19 @@ let
> [...]
> +    # Implicit pointer to integer conversions are errors by default since clang 15.
> +    # Works around https://gitlab.haskell.org/ghc/ghc/-/issues/23456.
> +    // optionalAttrs (stdenv.hasCC && stdenv.cc.isClang) {
> +      NIX_CFLAGS_COMPILE =
> +        "-Wno-error=int-conversion"
> +        + lib.optionalString (env ? NIX_CFLAGS_COMPILE) (" " + env.NIX_CFLAGS_COMPILE);
> +    }
> +    // env;

To make the whole `NIX_CFLAGS_COMPILE` composition work, the `// env` needs to come *before* the `optionalAttrs`. Otherwise this will always be overwritten again.
