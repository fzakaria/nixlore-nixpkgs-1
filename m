From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.0-rc3 -> 20.1.1
Date: Wed, 05 Mar 2025 04:56:06 +0000
Message-ID: <387155.rc1980694184@nixpkgs.nixlore.dev>
In-Reply-To: <387155.patch.76de34c157cd@nixpkgs.nixlore.dev>
References: <387155@nixpkgs.nixlore.dev> <387155.patch.76de34c157cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387155#discussion_r1980694184
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -356,7 +356,11 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
>      "-DLLVM_BUILD_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
>      "-DLLVM_ENABLE_FFI=ON"
> -    "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
> +    "-DLLVM_HOST_TRIPLE=${

`LLVM_DEFAULT_TARGET_TRIPLE` below needs the same treatment I believe.
