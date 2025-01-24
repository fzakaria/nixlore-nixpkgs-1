From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 00:24:52 +0000
Message-ID: <365057.rc1927918605@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927918605
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -80,15 +77,15 @@ let
> [...]
>      # to the libc++.so linker script. We want FreeBSD's so-called libgcc instead of libunwind.
>      "-DLIBCXXABI_USE_LLVM_UNWINDER=OFF"
> -  ] ++ lib.optionals useLLVM [
> +  ] ++ lib.optionals (stdenv.hostPlatform.rtlib == "compiler-rt" && !stdenv.hostPlatform.isDarwin) [
>      "-DLIBCXX_USE_COMPILER_RT=ON"
> -  ] ++ lib.optionals (useLLVM && !stdenv.hostPlatform.isFreeBSD && lib.versionAtLeast release_version "16") [
> +  ] ++ lib.optionals (stdenv.hostPlatform.rtlib == "compiler-rt" && !stdenv.hostPlatform.isFreeBSD && !stdenv.hostPlatform.isDarwin && lib.versionAtLeast release_version "16") [
>      "-DLIBCXX_ADDITIONAL_LIBRARIES=unwind"

Presumably this should be looking at `unwinderlib == "libunwind"` instead, in which case the Darwin check would be redundant? (Is FreeBSD also a `libunwind-system` platform?)
