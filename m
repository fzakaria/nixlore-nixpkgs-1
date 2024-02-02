From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: add mingw support
Date: Fri, 02 Feb 2024 21:14:23 +0000
Message-ID: <285875.rc1476737532@nixpkgs.nixlore.dev>
In-Reply-To: <285875.rc1476721554@nixpkgs.nixlore.dev>
References: <285875@nixpkgs.nixlore.dev> <285875.rc1476721554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285875#discussion_r1476737532
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lzip/default.nix b/pkgs/tools/compression/lzip/default.nix
> @@ -27,6 +30,13 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>    enableParallelBuilding = true;
>  
> +  installPhase =
> +    if stdenv.hostPlatform.isMinGW then ''
> +      sed -i '/^\s*$(INSTALL_PROGRAM) .\/$(progname) "\$(DESTDIR)$(bindir)\/$(progname)"$/s/$(progname)/$(progname).exe/g' Makefile

Okay managed to get it the way you suggested. Way cleaner.
