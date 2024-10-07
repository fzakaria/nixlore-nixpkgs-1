From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixing JOE, the fully functional text editor, on macOS
Date: Mon, 07 Oct 2024 22:12:24 +0000
Message-ID: <346118.rc1790941028@nixpkgs.nixlore.dev>
In-Reply-To: <346118.patch.a3d6777eff51@nixpkgs.nixlore.dev>
References: <346118@nixpkgs.nixlore.dev> <346118.patch.a3d6777eff51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346118#discussion_r1790941028
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joe/macos-fix.patch b/pkgs/by-name/jo/joe/macos-fix.patch
> @@ -0,0 +1,11 @@
> +diff -Naru i/joe/tty.c w/joe/tty.c
> +--- ./joe/tty.c	2018-01-10 17:28:34
> ++++ ../joe-i-4.6/joe/tty.c	2024-10-02 14:08:22
> +@@ -6,6 +6,7 @@
> +  *	This file is part of JOE (Joe's Own Editor)
> +  */
> + #include "types.h"
> ++#include <util.h>

You should enclose this in guards, or else it will break on Linux:

https://github.com/cpredef/predef/blob/master/OperatingSystems.md#macos
```c
#if defined(__APPLE__) && defined(__MACH__)
#include <util.h>
#endif
```
