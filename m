From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Sat, 12 Jul 2025 16:13:08 +0000
Message-ID: <424368.rc2202791860@nixpkgs.nixlore.dev>
In-Reply-To: <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2202791860
X-GitHub-Login: sternenseemann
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

Shouldn't we be able to use `env = env'` here, too?
