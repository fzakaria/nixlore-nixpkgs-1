From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 02:54:03 +0000
Message-ID: <365057.rc1928016572@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1927995291@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1927995291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1928016572
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11989,7 +11997,7 @@ with pkgs;
>  
>    busybox = callPackage ../os-specific/linux/busybox {
>      # Fixes libunwind from being dynamically linked to a static binary.
> -    stdenv = if (stdenv.targetPlatform.useLLVM or false) then
> +    stdenv = if stdenv.cc.isClang && stdenv.hostPlatform.unwinderlib == "libunwind" then
>        overrideCC stdenv buildPackages.llvmPackages.clangNoLibcxx
>      else stdenv;
>    };

`pkgsStatic` isn't the problem, `pkgsLLVM` is the problem. `busybox` is static and `libunwind` is dynamic.
