From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlir: emit libMLIR.so for not-static host platforms
Date: Fri, 21 Mar 2025 00:48:59 +0000
Message-ID: <390756.rc2006668871@nixpkgs.nixlore.dev>
In-Reply-To: <390756.rc2003605905@nixpkgs.nixlore.dev>
References: <390756@nixpkgs.nixlore.dev> <390756.rc2003605905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390756#discussion_r2006668871
X-GitHub-Login: picostove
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

Ack, made this unconditional with `lib.cmakeBool`
