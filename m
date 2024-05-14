From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: add support for native FreeBSD
Date: Tue, 14 May 2024 23:49:16 +0000
Message-ID: <311777.rc1600786990@nixpkgs.nixlore.dev>
In-Reply-To: <311777.patch.e49098e99d69@nixpkgs.nixlore.dev>
References: <311777@nixpkgs.nixlore.dev> <311777.patch.e49098e99d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311777#discussion_r1600786990
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -13,7 +13,7 @@
>  , python3
>  , fixDarwinDylibNames
>  , version
> -, cxxabi ? if stdenv.hostPlatform.isFreeBSD then libcxxrt else null
> +, cxxabi ? null

not sure if it matters, but to get `libcxxrt` working correctly i had to add `-DLIBCXX_ENABLE_NEW_DELETE_DEFINITIONS=ON` to the cxxCMakeFlags  https://libcxx.llvm.org/BuildingLibcxx.html#using-libcxxrt-on-linux to get freebsd cross and linux pkgsLLVM to work for various packages that used c++.
