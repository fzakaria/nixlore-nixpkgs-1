From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 21 Jan 2025 14:59:57 +0000
Message-ID: <365057.rc1923884417@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1923770063@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1923770063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1923884417
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -629,7 +629,7 @@ let
>        clang =
>          if stdenv.targetPlatform.libc == null then
>            tools.clangNoLibc
> -        else if stdenv.targetPlatform.useLLVM or false then
> +        else if stdenv.targetPlatform.cc == "clang" && stdenv.targetPlatform.cxxlib == "libcxx" && stdenv.targetPlatform.bintools == "llvm" && stdenv.targetPlatform.rtlib == "compiler-rt" then

> Won’t this cause Darwin to use `clangUseLLVM`?

Yes, I'll add an exclusion

> Should there also be a check for `targetPlatform.linker == "lld"`?

I don't really think so once we get the linker attribute wired up correctly. It checks bintools at least which matters more for `clangUseLLVM`.
