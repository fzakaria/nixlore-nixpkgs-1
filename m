From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 00:20:22 +0000
Message-ID: <365057.rc1927915882@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927915882
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -629,7 +629,7 @@ let
>        clang =
>          if stdenv.targetPlatform.libc == null then
>            tools.clangNoLibc
> -        else if stdenv.targetPlatform.useLLVM or false then
> +        else if stdenv.targetPlatform.cc == "clang" && stdenv.targetPlatform.cxxlib == "libcxx" && stdenv.targetPlatform.bintools == "llvm" && stdenv.targetPlatform.rtlib == "compiler-rt" && !stdenv.targetPlatform.isDarwin then

Is excluding Darwin correct here?

This is presumably going to be what breaks setups that try to vary these independently. These Clang packages will have to be factored out to respect these variables independently before we can make them the primary interface. That doesn’t have to happen now, of course, but it seems like it’d be a good idea to add an assertion that all of these variables match so that we can’t forget to do it later.
