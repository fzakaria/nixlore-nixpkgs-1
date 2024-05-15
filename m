From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Wed, 15 May 2024 08:34:24 +0000
Message-ID: <311770.rc1601195173@nixpkgs.nixlore.dev>
In-Reply-To: <311770.patch.77ff1492aad9@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev> <311770.patch.77ff1492aad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#discussion_r1601195173
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/expect/fix-darwin-clang16.patch b/pkgs/tools/misc/expect/fix-darwin-clang16.patch
> @@ -14,14 +14,16 @@ diff -ur a/exp_win.c b/exp_win.c
> [...]
> 
>  -#include <pty.h> /* openpty */
>  +/* openpty */
> -+#ifdef __APPLE__
> ++#if defined(__APPLE__)
>  +#include <util.h>
> ++#elif defined(__FreeBSD__)
> ++#include <termios.h>

Could this be upstreamed?  If not, the patch file should at least be renamed.
