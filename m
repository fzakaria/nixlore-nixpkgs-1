From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:01:19 +0000
Message-ID: <296581.rc1527462321@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527460723@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527460723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527462321
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch b/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
> @@ -0,0 +1,21 @@
> +--- a/lib/builtins/fp_lib.h	1969-12-31 16:00:01.000000000 -0800
> ++++ b/lib/builtins/fp_lib.h	2023-12-21 23:39:36.066927293 -0800
> +@@ -26,18 +26,6 @@
> + #include <stdbool.h>
> + #include <stdint.h>
> +
> +-// x86_64 FreeBSD prior v9.3 define fixed-width types incorrectly in

Indeed, and we don't support FreeBSD<14, maybe in the future to be <13. I suspect the problematic part of this patch was just including sys/param.h, but regardless it prevented literally any i386 freebsd code (in this case, the bootloader) from compiling.
