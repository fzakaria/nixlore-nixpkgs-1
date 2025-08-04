From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 04 Aug 2025 15:54:11 +0000
Message-ID: <383165.rc2251894763@nixpkgs.nixlore.dev>
In-Reply-To: <383165.patch.abd801591520@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.patch.abd801591520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2251894763
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -596,6 +598,15 @@ stdenv.mkDerivation (
> [...]
> +      # "native cross", e.g. pkgsStatic & co, should not be treated as "cross" by hadrian / GHC, otherwise
> +      # the internal interpreter and iserve are not built, and Template Haskell will not be supported.
> +      + lib.optionalString (hostPlatform.canExecute targetPlatform) ''
> +        substituteInPlace configure \
> +          --replace-fail 'CrossCompiling=YES' \
> +                         'CrossCompiling=NO' \
> +          --replace-fail 'cross_compiling=yes' \
> +                         'cross_compiling=no'

If we're going to do this, we should use <https://gitlab.haskell.org/ghc/ghc/-/commit/81577fe7c1913c53608bf03e48f84507be904620>.
