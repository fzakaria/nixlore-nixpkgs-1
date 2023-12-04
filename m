From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs and split llvm
Date: Mon, 04 Dec 2023 08:23:58 +0000
Message-ID: <271379.rc1413517884@nixpkgs.nixlore.dev>
In-Reply-To: <271379.patch.fcab3fbd7127@nixpkgs.nixlore.dev>
References: <271379@nixpkgs.nixlore.dev> <271379.patch.fcab3fbd7127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271379#discussion_r1413517884
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
> @@ -25,17 +28,12 @@ stdenv.mkDerivation rec {
> [...]
> -    "-DLLVM_ENABLE_OCAMLDOC=OFF"
> -    "-DLLVM_BUILD_EXAMPLES=OFF"
> -    "-DLLVM_OPTIMIZED_TABLEGEN=ON"
> -    "-DLLVM_ENABLE_PROJECTS=mlir"
> -    "-DLLVM_EXTERNAL_PROJECTS=circt"
> -    "-DLLVM_EXTERNAL_CIRCT_SOURCE_DIR=.."
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DMLIR_DIR=${circt-llvm.dev}/lib/cmake/mlir"

```suggestion
    "-DMLIR_DIR=${circt-llvm.dev}/lib/cmake/mlir"

    # LLVM_EXTERNAL_LIT is executed by python3, the wrapped bash script will not work
    "-DLLVM_EXTERNAL_LIT=${lit}/bin/.lit-wrapped"
```

Adding lit in this way seemed to work
