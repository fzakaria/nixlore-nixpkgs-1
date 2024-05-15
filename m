From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: add support for native FreeBSD
Date: Wed, 15 May 2024 03:55:19 +0000
Message-ID: <311777.rc1600908707@nixpkgs.nixlore.dev>
In-Reply-To: <311777.rc1600786990@nixpkgs.nixlore.dev>
References: <311777@nixpkgs.nixlore.dev> <311777.rc1600786990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311777#discussion_r1600908707
X-GitHub-Login: rhelmot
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

yeah, it seems like for whatever reason it's not required native (I double checked by compiling boost just now). Someone should take a look at cross though...
