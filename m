From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 16:52:45 +0000
Message-ID: <311836.rc1601968607@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1601227205@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1601227205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601968607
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

Every make variable that doesn't use := is just a default.  The only different the ? makes is that it will prefer a value set in the environment (rather than as a make flag) to the default, which IMO is quite fragile unless it's a conventional environment variable like CC.
