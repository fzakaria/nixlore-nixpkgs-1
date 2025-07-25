From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Fri, 25 Jul 2025 17:43:34 +0000
Message-ID: <383165.rc2231694875@nixpkgs.nixlore.dev>
In-Reply-To: <383165.patch.abd801591520@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.patch.abd801591520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2231694875
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -596,6 +598,15 @@ stdenv.mkDerivation (
>            "-j$NIX_BUILD_CORES"
>            ${lib.escapeShellArgs hadrianSettings}
>          )
> +      ''
> +      # "native cross", e.g. pkgsStatic & co, should not be treated as "cross" by hadrian / GHC, otherwise
> +      # the internal interpreter and iserve are not built, and Template Haskell will not be supported.

I wonder if instead of this if we can just override the silly logic in hadrian at the moment and force the `internal-interpreter` flags to be enabled in this case. 

I think that should work for all GHC versions as long as the boot GHC version matches the current one. It should also work for GHC>=9.12 without that restriction.
