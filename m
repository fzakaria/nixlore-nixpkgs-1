From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:54:04 +0000
Message-ID: <346043.rc1786270365@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.34ce30c35aa9@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.34ce30c35aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786270365
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -342,13 +348,13 @@ stdenv.mkDerivation (rec {
>      ];
>    in flagsForLlvmConfig ++ [
>      "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
> -    "-DLLVM_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
> +    "-DLLVM_BUILD_TESTS=${if finalAttrs.doCheck then "ON" else "OFF"}"

You want `finalAttrs.finalPackage.doCheck`. I forget why, but I learned this the hard way.
