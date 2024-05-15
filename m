From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 08:52:37 +0000
Message-ID: <311836.rc1601227939@nixpkgs.nixlore.dev>
In-Reply-To: <311836.r2057320951@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.r2057320951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601227939
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libc/libpthread-no-werror.patch b/pkgs/os-specific/bsd/openbsd/pkgs/libc/libpthread-no-werror.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/lib/librthread/Makefile
> ++++ b/lib/librthread/Makefile
> +@@ -3,7 +3,7 @@
> + LIB=pthread
> + LIBCSRCDIR=    ${.CURDIR}/../libc
> +
> +-CFLAGS+=-Wall -g -Werror -Wshadow
> ++CFLAGS+=-Wall -g -Wshadow

Could we use NIX_CFLAGS_COMPILE rather than a patch?
