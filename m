From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Fri, 11 Jul 2025 21:48:02 +0000
Message-ID: <424368.rc2201938109@nixpkgs.nixlore.dev>
In-Reply-To: <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2201938109
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -553,6 +555,20 @@ let
> [...]
>  
> +  env' =
> +    {
> +      LANG = "en_US.UTF-8"; # GHC needs the locale configured during the Haddock phase.
> +    }
> +    // optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
> +      LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
> +    }

The way this is constructed is really odd once you put `LOCALE_ARCHIVE` into the `env` argument: It will override the one for the main derivation, but will be overriden by the one in `passthru.env`.

I think this should be overrideable in both cases. Since it differs, it should not be set in `env'`, but where `env = env'` is set, too.
