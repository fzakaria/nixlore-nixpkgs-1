From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Thu, 07 Aug 2025 13:07:38 +0000
Message-ID: <383165.rc2260274863@nixpkgs.nixlore.dev>
In-Reply-To: <383165.rc2250040493@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.rc2250040493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2260274863
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -56,7 +56,7 @@
>    gmp,
>  
>    # If enabled, use -fPIC when compiling static libs.
> -  enableRelocatedStaticLibs ? stdenv.targetPlatform != stdenv.hostPlatform,
> +  enableRelocatedStaticLibs ? !stdenv.targetPlatform.canExecute stdenv.hostPlatform,

W.r.t. cross-compiling, I'm not quite as I wasn't around for the [change](https://github.com/nixos/nixpkgs/commit/398ac54593d1a1300f63d3a6d4869f66126b9e86), maybe @Ericson2314 remembers.

In the case of `pkgsStatic` I assume it is crucial for the internal linker of the GHC rts to be able to load statically linked libraries (since that requires relocation). Also later, `-fexternal-dynamic-refs` was added to this conditional which is definitely required for the internal linker to load static libs, see 4884fcc0d2b7581ef670a3cbd71363023a3ee6eb and <https://www.tweag.io/blog/2020-09-30-bazel-static-haskell/>.
