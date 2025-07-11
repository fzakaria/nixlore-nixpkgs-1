From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Fri, 11 Jul 2025 21:49:14 +0000
Message-ID: <424368.rc2201939852@nixpkgs.nixlore.dev>
In-Reply-To: <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2201939852
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -553,6 +555,20 @@ let
> [...]
> +      LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
> +    }
> +    # Implicit pointer to integer conversions are errors by default since clang 15.
> +    # Works around https://gitlab.haskell.org/ghc/ghc/-/issues/23456.
> +    // optionalAttrs (stdenv.hasCC && stdenv.cc.isClang) {
> +      NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
> +    }
> +    // env;

This combination is unfortunate, because it's not easily overrideable. I can very well imagine that somebody wants to pass `env = { NIX_CFLAGS_COMPILE = ...; }`, but then will silently override this int-conversion setting.
