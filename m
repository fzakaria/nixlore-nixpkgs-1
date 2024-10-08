From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixing JOE, the fully functional text editor, on macOS
Date: Tue, 08 Oct 2024 20:40:59 +0000
Message-ID: <346118.rc1792481329@nixpkgs.nixlore.dev>
In-Reply-To: <346118.rc1790941028@nixpkgs.nixlore.dev>
References: <346118@nixpkgs.nixlore.dev> <346118.rc1790941028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346118#discussion_r1792481329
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

It doesn't.

As I said before, the patch should be sent to the upstream, because they can incorporate it so that other users outside Nixpkgs (e.g. [Homebrew](https://brew.sh/)) can benefit from this.

But in the original form the patch can't be applied because it would break on non-Darwin platforms. The Joe's developers would reject it.

In other words, the patch you proposed should be portable. Previous non-Darwin users will not be affected by it, and new Darwin users can use it.
