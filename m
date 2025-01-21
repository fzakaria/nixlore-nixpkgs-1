From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 21 Jan 2025 15:04:04 +0000
Message-ID: <365057.rc1923891105@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1923780007@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1923780007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1923891105
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7711,11 +7711,13 @@ with pkgs;
> [...]
> -    else if linker == "cctools" then darwin.binutils-unwrapped
> -    else if linker == "bfd"     then binutils-unwrapped
> -    else if linker == "gold"    then binutils-unwrapped.override { enableGoldDefault = true; }
> +    # We should remove the linker inherit and solely go off of bintools in the future.
> +    # The linker should be specified inside package build systems (cmake, meson, etc).
> +    inherit (stdenv.targetPlatform) linker bintools;
> +  in     if linker == "lld" || bintools == "llvm"      then llvmPackages.bintools-unwrapped
> +    else if linker == "cctools" || bintools == "apple" then darwin.binutils-unwrapped

I just checked and `legacyPackages.aarch64-darwin.bintools-unwrapped` evals to the LLVM one because of how the if statements are.
