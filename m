From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: fix Darwin builds
Date: Tue, 02 Jul 2024 20:11:41 +0000
Message-ID: <324137.rc1663107856@nixpkgs.nixlore.dev>
In-Reply-To: <324137.patch.ba16633fea5a@nixpkgs.nixlore.dev>
References: <324137@nixpkgs.nixlore.dev> <324137.patch.ba16633fea5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324137#discussion_r1663107856
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -22,7 +23,10 @@ let
>    pythonpkgs = python3Packages;
>    python = pythonpkgs.python;
>  
> -  crfpp = stdenv.mkDerivation {
> +  # Build fails on Darwin systems with Clang version > 15:
> +  # ISO C++17 does not allow 'register' storage class specifier [-Wregister]
> +  crfppStdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.llvmPackages_15.stdenv else stdenv;
> +  crfpp = crfppStdenv.mkDerivation {

I've seen uses of `stdenv'`, which is something you might like to consider, @malob
```suggestion
  stdenv' = if stdenv.isDarwin then darwin.apple_sdk_11_0.llvmPackages_15.stdenv else stdenv;
  crfpp = stdenv'.mkDerivation {
```
