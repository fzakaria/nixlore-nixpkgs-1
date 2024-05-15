From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 08:52:08 +0000
Message-ID: <311836.rc1601227205@nixpkgs.nixlore.dev>
In-Reply-To: <311836.r2057320951@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.r2057320951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601227205
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libc/libc-no-tags.patch b/pkgs/os-specific/bsd/openbsd/pkgs/libc/libc-no-tags.patch
> @@ -0,0 +1,24 @@
> [...]
> ++++ b/lib/libc/Makefile
> +@@ -26,6 +26,10 @@ SYMBOL_LISTS=	${LIBCSRCDIR}/Symbols.list \
> + LIBCSRCDIR=${.CURDIR}
> + .include "${LIBCSRCDIR}/Makefile.inc"
> + 
> ++all: ${SRCS}
> ++
> ++LIBC_TAGS ?= yes

Why `?=`?
