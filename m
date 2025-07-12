From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Sat, 12 Jul 2025 14:04:02 +0000
Message-ID: <424368.rc2202683378@nixpkgs.nixlore.dev>
In-Reply-To: <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2202683378
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -985,24 +1001,28 @@ lib.fix (
> [...]
> +              # TODO: is this still valid?
> +              "NIX_${ghcCommandCaps}_DOCDIR" = "${ghcEnv}/share/doc/ghc/html";
> +              "NIX_${ghcCommandCaps}_LIBDIR" =
> +                if ghc.isHaLVM or false then "${ghcEnv}/lib/HaLVM-${ghc.version}" else "${ghcEnv}/${ghcLibdir}";
> +            }
> +            // env'
> +            // optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
> +              # TODO: Why is this `buildPackages` unlike the outer `env'`?

The condition is based on `buildPlatform`, so it needs to match. `LOCALE_ARCHIVE` is set to accompany `LANG` which concerns things we execute on the build platform like `haddock`.

Arguably the outer non `buildPackages` one is incorrect and probably works by accident in most cases since the locale archive is not platform specific (the trouble is that it may sometimes be impossible to cross-compile). At least that would be my assumption.
