From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add MLIR package to llvm 17
Date: Wed, 21 Feb 2024 14:30:37 +0000
Message-ID: <280572.rc1497675384@nixpkgs.nixlore.dev>
In-Reply-To: <280572.patch.da2ccc5719c7@nixpkgs.nixlore.dev>
References: <280572@nixpkgs.nixlore.dev> <280572.patch.da2ccc5719c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280572#discussion_r1497675384
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/mlir/default.nix b/pkgs/development/compilers/llvm/17/mlir/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ]  ++ lib.optionals stdenv.hostPlatform.isStatic [
> +    # Disables building of shared libs, -fPIC is still injected by cc-wrapper
> +    "-DLLVM_ENABLE_PIC=OFF"
> +    "-DLLVM_BUILD_STATIC=ON"
> +    "-DLLVM_LINK_LLVM_DYLIB=off"
> +  ] ++ lib.optionals ((stdenv.hostPlatform != stdenv.buildPlatform) && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) [
> +    "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/llvm-tblgen"
> +    #"-DMLIR_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/mlir-tblgen"

```suggestion
    "-DMLIR_TABLEGEN_EXE=${buildLlvmTools.mlir}/bin/mlir-tblgen"
```
