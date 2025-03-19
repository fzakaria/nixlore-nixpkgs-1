From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlir: emit libMLIR.so for not-static host platforms
Date: Wed, 19 Mar 2025 15:16:39 +0000
Message-ID: <390756.rc2003605905@nixpkgs.nixlore.dev>
In-Reply-To: <390756.patch.e3f1e70eaf55@nixpkgs.nixlore.dev>
References: <390756@nixpkgs.nixlore.dev> <390756.patch.e3f1e70eaf55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390756#discussion_r2003605905
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
> @@ -61,6 +61,8 @@ stdenv.mkDerivation rec {
>      "-DLLVM_ENABLE_DUMP=ON"
>      "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.tblgen}/bin/llvm-tblgen"
>      "-DMLIR_TABLEGEN_EXE=${buildLlvmTools.tblgen}/bin/mlir-tblgen"
> +  ] ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
> +    "-DLLVM_BUILD_LLVM_DYLIB=ON"

Usually it's better to add these unconditionally using `lib.cmakeBool` unless we want to leave it to the default in other cases for some reason.  In this case, I think we'd always want the dylib on non-static platforms, and never want it on static.
