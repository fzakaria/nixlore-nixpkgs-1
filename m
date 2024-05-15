From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: add support for native FreeBSD
Date: Wed, 15 May 2024 08:53:22 +0000
Message-ID: <311777.rc1601228998@nixpkgs.nixlore.dev>
In-Reply-To: <311777.rc1600786990@nixpkgs.nixlore.dev>
References: <311777@nixpkgs.nixlore.dev> <311777.rc1600786990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311777#discussion_r1601228998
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

> Doesn't normal FreeBSD use libcxxrt? Are we sure we'd want to be different?

one reason to keep it is to support binaries compiled on vanilla freebsd that expect libcxxrt -- we wouldn't have to add any additional logic when binary patching.

i can't imagine there is code trying to dlopen libcxxrt, but that doesn't mean it doesn't exist.

[edit] tho just having a symlink from libcxxrt.so -> libc++abi.so seems to be sufficient to fix the above issues.

removing libcxxrt (and external cxxabi) from the libcxx derivation reduces complexity and maintenance burden so i'd be happy to see it removed.

if it stays it needs to add `-DLIBCXX_ENABLE_NEW_DELETE_DEFINITIONS=ON`. freebsd has used the libcxx `new.cpp` since llvm12, i think. `libcxxrt` doesn't provide `new [] / delete []` (or some variation of) which breaks linux llvm17+ when building against it, and c++ programs don't build (duckdb) on freebsd cross without it (tho i thought duckdb built fine via cross a few months ago).
