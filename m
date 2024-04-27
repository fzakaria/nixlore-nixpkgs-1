From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] FreeBSD: Rework scope + building libc
Date: Sat, 27 Apr 2024 02:11:10 +0000
Message-ID: <298849.rc1581712243@nixpkgs.nixlore.dev>
In-Reply-To: <298849.rc1546358080@nixpkgs.nixlore.dev>
References: <298849@nixpkgs.nixlore.dev> <298849.rc1546358080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298849#discussion_r1581712243
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/setup-hook.sh b/pkgs/os-specific/bsd/setup-hook.sh
> @@ -49,7 +49,6 @@ addMakeFlags() {
>    makeFlags="LIBDIR=${!outputLib}/lib $makeFlags"
>    makeFlags="SHLIBDIR=${!outputLib}/lib $makeFlags"
>    makeFlags="SHAREDIR=${!outputLib}/share $makeFlags"
> -  makeFlags="MANDIR=${!outputMan}/share/man $makeFlags"

FreeBSD treats it a bit differently. On NetBSD you might set `MANDIR=/usr/share/man` then put man files in `$(MANDIR)/man3`, on FreeBSD you'd set `MANDIR=/usr/share/man/man` then put man files in `$(MANDIR)3`
I added the original back to NetBSD but it may not have made it into this PR.
