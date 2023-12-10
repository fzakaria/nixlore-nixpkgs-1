From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB scanner does not work because SANE tries to write to lock file in /nix/store
Date: Sun, 10 Dec 2023 06:04:11 +0000
Message-ID: <273280.c1848869021@nixpkgs.nixlore.dev>
In-Reply-To: <273280@nixpkgs.nixlore.dev>
References: <273280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273280#issuecomment-1848869021
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grepping further:

https://github.com/miurahr/sane-backends/blob/9fc683d8837f176db761b0aaf2a9140feec8febf/configure.in#L570-L587
```
dnl Check for lock dir

AC_ARG_WITH(lockdir, AC_HELP_STRING([--with-lockdir=DIR],
                                    [set SANE lockdir @<:@localstatedir/lock/sane@:>@]),
                                    [locksanedir=$withval],[locksanedir=${localstatedir}/lock/sane])
AC_SUBST(locksanedir)

configdir="${sysconfdir}/sane.d"
AC_SUBST(configdir)

dnl ***********************************************************************
dnl enable/disable backends and features based on previous tests and user's
dnl choice
dnl ***********************************************************************

CPPFLAGS="${CPPFLAGS} -DPATH_SANE_CONFIG_DIR=\$(configdir) \
	  -DPATH_SANE_DATA_DIR=\$(datadir) \
	  -DPATH_SANE_LOCK_DIR=\$(locksanedir) \
	  -DV_MAJOR=${V_MAJOR} -DV_MINOR=${V_MINOR}"
```
Indeed, the build logs show the wrong `Lockfiles` path:
```
% nix --extra-experimental-features nix-command log /nix/store/4wxksva2132pc1ddy4rk83mx2j8q9p82-sane-backends-1.2.1/ | grep -i lock

checking whether to enable device locking... yes
checking for struct flock in fcntl.h... yes
AM_CPPFLAGS=" -D_REENTRANT -DPATH_SANE_CONFIG_DIR=$(configdir) -DPATH_SANE_DATA_DIR=$(datadir) -DPATH_SANE_LOCK_DIR=$(locksanedir) -DV_MAJOR=1 -DV_MINOR=2"
Lockfiles:     /nix/store/4wxksva2132pc1ddy4rk83mx2j8q9p82-sane-backends-1.2.1/var/lock
```
