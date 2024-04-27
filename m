From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] FreeBSD: Rework scope + building libc
Date: Sat, 27 Apr 2024 13:48:08 +0000
Message-ID: <298849.rc1581833750@nixpkgs.nixlore.dev>
In-Reply-To: <298849.patch.2cc214b4c3e8@nixpkgs.nixlore.dev>
References: <298849@nixpkgs.nixlore.dev> <298849.patch.2cc214b4c3e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298849#discussion_r1581833750
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch
> @@ -0,0 +1,13 @@
> [...]
> +@@ -10,8 +10,8 @@
> + SRCS=  compare.c crc.c create.c excludes.c misc.c mtree.c spec.c specspec.c \
> +        verify.c getid.c pack_dev.c only.c
> + .if (${HOSTPROG:U} == "")
> +-DPADD+= ${LIBUTIL}
> +-LDADD+= -lutil
> ++LIBADD+= ${LIBUTIL}
> ++#LIBADD+= -lutil

Do we want this line?
