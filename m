From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_19: fix building libclc, add aliases
Date: Sun, 22 Sep 2024 18:49:19 +0000
Message-ID: <336465.rc1770613263@nixpkgs.nixlore.dev>
In-Reply-To: <336465.rc1759977726@nixpkgs.nixlore.dev>
References: <336465@nixpkgs.nixlore.dev> <336465.rc1759977726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336465#discussion_r1770613263
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
> @@ -96,7 +100,8 @@ stdenv.mkDerivation {
>      "-DLLVM_SPIRV_BUILD_EXTERNAL=YES"
>      # RPATH of binary /nix/store/.../bin/llvm-spirv contains a forbidden reference to /build/
>      "-DCMAKE_SKIP_BUILD_RPATH=ON"
> -  ] ++ lib.optional (llvmMajor != "11") "-DLLVM_EXTERNAL_SPIRV_HEADERS_SOURCE_DIR=${spirv-headers.src}";
> +  ] ++ lib.optional (llvmMajor != "11") "-DLLVM_EXTERNAL_SPIRV_HEADERS_SOURCE_DIR=${spirv-headers.src}"
> +    ++ lib.optional (llvmMajor == "19") "-DBASE_LLVM_VERSION=${lib.versions.majorMinor llvm.version}.0";

It'll be obvious in the configure phase. The CMake files runs a version check which would cause the entire build to fail.
