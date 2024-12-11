From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: Split tablegen into its own derivation
Date: Wed, 11 Dec 2024 05:59:59 +0000
Message-ID: <362384.rc1879393880@nixpkgs.nixlore.dev>
In-Reply-To: <362384.patch.59331c3a1744@nixpkgs.nixlore.dev>
References: <362384@nixpkgs.nixlore.dev> <362384.patch.59331c3a1744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362384#discussion_r1879393880
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bolt/default.nix b/pkgs/development/compilers/llvm/common/bolt/default.nix
> @@ -42,18 +43,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    buildInputs = [
>      libllvm
> -    libclang
>      libxml2
>    ];
>  
>    cmakeFlags =
>      lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [

We should make it unconditional now
