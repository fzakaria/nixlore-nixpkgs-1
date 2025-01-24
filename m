From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 02:55:14 +0000
Message-ID: <365057.rc1928017361@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1927991868@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1927991868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1928017361
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9494,7 +9502,7 @@ with pkgs;
>    libcomps = callPackage ../tools/package-management/libcomps { python = python3; };
>  
>    libcxxrt = callPackage ../development/libraries/libcxxrt {
> -    stdenv = if stdenv.hostPlatform.useLLVM or false
> +    stdenv = if stdenv.hostPlatform.cxxlib == "libcxx" && !stdenv.hostPlatform.isDarwin
>               then overrideCC stdenv buildPackages.llvmPackages.tools.clangNoLibcxx
>               else stdenv;
>    };

I think this was to prevent a build error or infinite recursion.
