From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agrep: fix build failure
Date: Sat, 11 May 2024 14:07:26 +0000
Message-ID: <310847.rc1597454349@nixpkgs.nixlore.dev>
In-Reply-To: <310847.r2051210918@nixpkgs.nixlore.dev>
References: <310847@nixpkgs.nixlore.dev> <310847.r2051210918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310847#discussion_r1597454349
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/agrep/Makefile.patch b/pkgs/tools/text/agrep/Makefile.patch
> @@ -0,0 +1,11 @@
> +--- Makefile	2024-05-11 22:16:29
> ++++ Makefile.fixed	2024-05-11 22:16:19
> +@@ -14,7 +14,7 @@
> + # use
> + # make CROSS=i686-pc-mingw32-
> + 
> +-CC=$(CROSS)gcc
> ++CC=$(CROSS)gcc -ansi -O3 -w

Maybe this patch can be dispensed and you can set `makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];` in default.nix.

P.S.: Does this software respect CFLAGS?
