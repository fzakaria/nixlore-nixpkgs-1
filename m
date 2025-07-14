From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Mon, 14 Jul 2025 17:27:04 +0000
Message-ID: <424368.rc2205446315@nixpkgs.nixlore.dev>
In-Reply-To: <424368.rc2202791860@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.rc2202791860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2205446315
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -985,24 +1001,28 @@ lib.fix (
> [...]
> +              "NIX_${ghcCommandCaps}" = "${ghcEnv}/bin/${ghcCommand}";
> +              "NIX_${ghcCommandCaps}PKG" = "${ghcEnv}/bin/${ghcCommand}-pkg";
> +              # TODO: is this still valid?
> +              "NIX_${ghcCommandCaps}_DOCDIR" = "${ghcEnv}/share/doc/ghc/html";
> +              "NIX_${ghcCommandCaps}_LIBDIR" =
> +                if ghc.isHaLVM or false then "${ghcEnv}/lib/HaLVM-${ghc.version}" else "${ghcEnv}/${ghcLibdir}";
> +            }
> +            // env'

Thanks, didn't think that would work, but it does!
