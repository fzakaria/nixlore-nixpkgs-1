From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] treewide: deprecate `libelf` package in favor of `elfutils`
Date: Sat, 02 Dec 2023 21:28:20 +0000
Message-ID: <271568.rc1412878940@nixpkgs.nixlore.dev>
In-Reply-To: <271568.rc1412834463@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev> <271568.rc1412834463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568#discussion_r1412878940
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25994,7 +26000,10 @@ with pkgs;
>  
>    # Clasp Common Lisp
>    clasp-common-lisp = wrapLisp {
> -    pkg = callPackage ../development/compilers/clasp { };
> +    pkg = callPackage ../development/compilers/clasp {
> +      stdenv = clang15Stdenv;
> +      inherit (llvmPackages_15) llvm libclang;

`clang15Stdenv` is an alias, use `llvmPackages_15.stdenv`
