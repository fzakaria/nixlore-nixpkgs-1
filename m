From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Fri, 22 Mar 2024 17:05:47 +0000
Message-ID: <296284.rc1535913413@nixpkgs.nixlore.dev>
In-Reply-To: <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1535913413
X-GitHub-Login: ghost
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

```suggestion
```
this causes a build error cause the symlink already exists.
