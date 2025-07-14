From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Mon, 14 Jul 2025 18:41:05 +0000
Message-ID: <424368.rc2205578043@nixpkgs.nixlore.dev>
In-Reply-To: <424368.rc2201938109@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.rc2201938109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2205578043
X-GitHub-Login: 9999years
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

OK, I can do that.
