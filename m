From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Fri, 11 Jul 2025 18:09:07 +0000
Message-ID: <424368.rc2201467785@nixpkgs.nixlore.dev>
In-Reply-To: <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2201467785
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -985,24 +1001,28 @@ lib.fix (
> [...]
> +              "NIX_${ghcCommandCaps}_LIBDIR" =
> +                if ghc.isHaLVM or false then "${ghcEnv}/lib/HaLVM-${ghc.version}" else "${ghcEnv}/${ghcLibdir}";
> +            }
> +            // env'
> +            // optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
> +              # TODO: Why is this `buildPackages` unlike the outer `env'`?
> +              # This needs(?) to be after `env'` so that we can override its `LOCALE_ARCHIVE`.
> +              LOCALE_ARCHIVE = "${buildPackages.glibcLocales}/lib/locale/locale-archive";

it's because it's for having correct translations on the system that is compiling the code and is used by more than just ghc itself im guessing?
