From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Sun, 24 Mar 2024 03:55:27 +0000
Message-ID: <296284.rc1536732236@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1535913413@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1535913413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1536732236
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/llvm/default.nix b/pkgs/development/compilers/llvm/18/llvm/default.nix
> @@ -0,0 +1,436 @@
> [...]
> +    substituteInPlace "$dev/lib/cmake/llvm/LLVMExports-${if debugVersion then "debug" else "release"}.cmake" \
> +      --replace "\''${_IMPORT_PREFIX}/lib/lib" "$lib/lib/lib" \
> +      --replace "$out/bin/llvm-config" "$dev/bin/llvm-config"
> +    substituteInPlace "$dev/lib/cmake/llvm/LLVMConfig.cmake" \
> +      --replace 'set(LLVM_BINARY_DIR "''${LLVM_INSTALL_PREFIX}")' 'set(LLVM_BINARY_DIR "'"$lib"'")'
> +  ''
> +  + optionalString (stdenv.isDarwin && enableSharedLibraries) ''
> +    ln -s $lib/lib/libLLVM.dylib $lib/lib/libLLVM-${shortVersion}.dylib

Done
