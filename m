From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 16:49:38 +0000
Message-ID: <311836.rc1601964964@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1601227205@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1601227205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601964964
X-GitHub-Login: Ericson2314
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

To hint that it's just a default. I vaguely recall `?=` isn't as useful for BSD Make as it is for GNU Make, but I forget the details.
