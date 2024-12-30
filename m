From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsync: fix build
Date: Mon, 30 Dec 2024 00:47:53 +0000
Message-ID: <368971.c2564906604@nixpkgs.nixlore.dev>
In-Reply-To: <368971@nixpkgs.nixlore.dev>
References: <368971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368971#issuecomment-2564906604
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it might make more sense to pull source from [cph6/zsync](https://github.com/cph6/zsync?rgh-link-date=2024-12-30T00%3A32%3A09Z) (i think this is the official abandoned repo) instead of internet archive.

I've tried using the source mentioned, but could not get it to configure correctly.
After using autoreconfHook:
```
error: builder for '/nix/store/9lamrhyhxb5zzpdvvrahwrribl16sgj0-zsync-0.6.2-unstable-2017-04-25.drv' failed with exit code 2;
       last 25 log lines:
       > Making all in librcksum
       > make[2]: Entering directory '/build/source/c/librcksum'
       > gcc -DHAVE_CONFIG_H -I. -I..     -g -O2 -g -Wall -Wwrite-strings -Winline -Wextra -Winline -Wmissing-noreturn -Wredundant-decls -Wnested-externs -Wundef -Wbad-function-cast -Wcast-align -Wvolatile-register-var -ffast-math -c -o md4test.o md4test.c
       > In file included from /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/libc-header-start.h:33,
       >                  from /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/string.h:26,
       >                  from md4test.c:18:
       > /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/features.h:197:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
       >   197 | # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
       >       |   ^~~~~~~
       > gcc -DHAVE_CONFIG_H -I. -I..     -g -O2 -g -Wall -Wwrite-strings -Winline -Wextra -Winline -Wmissing-noreturn -Wredundant-decls -Wnested-externs -Wundef -Wbad-function-cast -Wcast-align -Wvolatile-register-var -ffast-math -c -o md4.o md4.c
       > md4.c:36: warning: ignoring '#pragma clang diagnostic' [-Wunknown-pragmas]
       >    36 | #pragma clang diagnostic ignored "-Wconversion"
       > gcc  -g -O2 -g -Wall -Wwrite-strings -Winline -Wextra -Winline -Wmissing-noreturn -Wredundant-decls -Wnested-externs -Wundef -Wbad-function-cast -Wcast-align -Wvolatile-register-var -ffast-math   -o md4test md4test.o md4.o
       > gcc -DHAVE_CONFIG_H -I. -I..     -g -O2 -g -Wall -Wwrite-strings -Winline -Wextra -Winline -Wmissing-noreturn -Wredundant-decls -Wnested-externs -Wundef -Wbad-function-cast -Wcast-align -Wvolatile-register-var -ffast-math -c -o rsum.o rsum.c
       > In file included from /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/libc-header-start.h:33,
       >                  from /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/stdio.h:28,
       >                  from rsum.c:23:
       > /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/features.h:197:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
       >   197 | # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
       >       |   ^~~~~~~
       > make[2]: *** No rule to make target 'rsumtest.c', needed by 'rsumtest.o'.  Stop.
       > make[2]: Leaving directory '/build/source/c/librcksum'
       > make[1]: *** [Makefile:751: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source/c'
       > make: *** [Makefile:585: all] Error 2
       For full logs, run 'nix log /nix/store/9lamrhyhxb5zzpdvvrahwrribl16sgj0-zsync-0.6.2-unstable-2017-04-25.drv'.
```
