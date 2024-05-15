From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: Fix build on native FreeBSD
Date: Wed, 15 May 2024 08:22:10 +0000
Message-ID: <311788.rc1601176239@nixpkgs.nixlore.dev>
In-Reply-To: <311788.patch.f31f33987b20@nixpkgs.nixlore.dev>
References: <311788@nixpkgs.nixlore.dev> <311788.patch.f31f33987b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311788#discussion_r1601176239
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -40,7 +40,8 @@ stdenv.mkDerivation {
>  
>    # ncurses is required to build `makedoc'
>    # this feature is introduced by the ./cross-tools-flags.patch
> -  NATIVE_TOOLS_CFLAGS = if crossBuildTools then "-I${getDev buildPackages.ncurses}/include" else null;
> +  NATIVE_TOOLS_CFLAGS = lib.optionals crossBuildTools [ "-I${getDev buildPackages.ncurses}/include" ]
> +  ++ lib.optionals stdenv.isFreeBSD [ "-I${libintl}/include" ];

How come it doesn't get added to the search path just by being added as an input?
