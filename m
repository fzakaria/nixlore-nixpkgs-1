From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve arm none eabi generated binary size
Date: Thu, 27 Jun 2024 17:23:53 +0000
Message-ID: <283629.rc1657520239@nixpkgs.nixlore.dev>
In-Reply-To: <283629.rc1655429562@nixpkgs.nixlore.dev>
References: <283629@nixpkgs.nixlore.dev> <283629.rc1655429562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283629#discussion_r1657520239
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/extra-target-flags.nix b/pkgs/development/compilers/gcc/common/extra-target-flags.nix
> @@ -9,8 +9,11 @@ in
>    # It would be good to consolidate the generation of makeFlags
>    # ({C,CXX,LD}FLAGS_FOR_{BUILD,TARGET}, etc...) at some point.
>    EXTRA_FLAGS_FOR_TARGET = let
> +      commonFlags = "-O2";
> +      nanoFlags = "-g -Os -fdata-sections -ffunction-sections -fno-exceptions";
>        mkFlags = dep: langD: lib.optionals (targetPlatform != hostPlatform && dep != null && !langD) ([
> -        "-O2 -idirafter ${lib.getDev dep}${dep.incdir or "/include"}"
> +        "${if targetPlatform.isNone && targetPlatform.libc == "newlib-nano" then nanoFlags else commonFlags}"

`isNone` in this case refers to the os of the GNU target triplet. It applies when we are building for freestanding usage. Noted about the string interpolation, it is a leftover from experimenting.
