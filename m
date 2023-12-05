From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs and split llvm
Date: Tue, 05 Dec 2023 05:39:09 +0000
Message-ID: <271379.rc1414905502@nixpkgs.nixlore.dev>
In-Reply-To: <271379.rc1414754612@nixpkgs.nixlore.dev>
References: <271379@nixpkgs.nixlore.dev> <271379.rc1414754612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271379#discussion_r1414905502
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/circt-llvm.nix b/pkgs/development/compilers/circt/circt-llvm.nix
> @@ -0,0 +1,61 @@
> [...]
> +    moveToOutput "lib" "$lib"
> +    moveToOutput "lib/cmake" "$dev"
> +    substituteInPlace "$dev/lib/cmake/llvm/LLVMConfig.cmake" \
> +      --replace 'set(LLVM_BINARY_DIR "''${LLVM_INSTALL_PREFIX}")' 'set(LLVM_BINARY_DIR "'"$lib"'")'
> +    substituteInPlace \
> +      "$dev/lib/cmake/llvm/LLVMExports-release.cmake" \
> +      "$dev/lib/cmake/mlir/MLIRTargets-release.cmake" \
> +      --replace "$dev" "$lib"

thanks! I missed that.
