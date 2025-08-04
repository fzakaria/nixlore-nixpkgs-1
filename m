From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 04 Aug 2025 16:02:57 +0000
Message-ID: <383165.rc2251929023@nixpkgs.nixlore.dev>
In-Reply-To: <383165.patch.abd801591520@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.patch.abd801591520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2251929023
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -841,7 +852,7 @@ stdenv.mkDerivation (
>  
>        # TODO(@sternenseemann): there's no stage0:exe:haddock target by default,
>        # so haddock isn't available for GHC cross-compilers. Can we fix that?
> -      hasHaddock = stdenv.hostPlatform == stdenv.targetPlatform;
> +      hasHaddock = stdenv.hostPlatform.canExecute stdenv.targetPlatform;

If we are going to do this, we need to make this clearer since this is very confusing. Most of the old `stdenv.hostPlatform == stdenv.targetPlatform` basically mean “hadrian thinks we're cross compiling“. A lot of them are purely descriptive, e.g. in this case: There is no way to force hadrian to build haddock even if we wanted to.

We should probably make a bind somewhere that is `hadrianThinksCross` or something like that. It'd probably also be good if we made the CrossCompiling=NO hack configurable, e.g. a `forceDisableCross` or similar argument.
