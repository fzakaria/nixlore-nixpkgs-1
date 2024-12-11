From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: Split tablegen into its own derivation
Date: Wed, 11 Dec 2024 06:00:20 +0000
Message-ID: <362384.rc1879394183@nixpkgs.nixlore.dev>
In-Reply-To: <362384.patch.59331c3a1744@nixpkgs.nixlore.dev>
References: <362384@nixpkgs.nixlore.dev> <362384.patch.59331c3a1744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362384#discussion_r1879394183
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
> @@ -65,8 +65,8 @@ stdenv.mkDerivation rec {
>      "-DLLVM_BUILD_STATIC=ON"
>      "-DLLVM_LINK_LLVM_DYLIB=OFF"
>    ] ++ lib.optionals ((stdenv.hostPlatform != stdenv.buildPlatform) && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) [

ditto, make it unconditional
