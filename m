From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: Fix build on native FreeBSD
Date: Thu, 16 May 2024 07:52:00 +0000
Message-ID: <311788.rc1602794648@nixpkgs.nixlore.dev>
In-Reply-To: <311788.patch.f31f33987b20@nixpkgs.nixlore.dev>
References: <311788@nixpkgs.nixlore.dev> <311788.patch.f31f33987b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311788#discussion_r1602794648
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -40,7 +40,7 @@ stdenv.mkDerivation {
>  
>    # ncurses is required to build `makedoc'
>    # this feature is introduced by the ./cross-tools-flags.patch
> -  NATIVE_TOOLS_CFLAGS = if crossBuildTools then "-I${getDev buildPackages.ncurses}/include" else null;
> +  NATIVE_TOOLS_CFLAGS = lib.optionals crossBuildTools [ "-I${getDev buildPackages.ncurses}/include" ];

Might as well drop this hunk now, right?
