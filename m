From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use -oso_prefix to relativize object file paths in debug info with ld64 on macOS
Date: Sat, 06 Apr 2024 15:29:34 +0000
Message-ID: <299904.c2041118841@nixpkgs.nixlore.dev>
In-Reply-To: <299904@nixpkgs.nixlore.dev>
References: <299904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299904#issuecomment-2041118841
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building hello manually (see below), and it seems to work. It probably should be added an extra input to the stdenv, which would allow it to be dropped when cross-compiling.

```shell
$ export NIX_LDFLAGS+=" -oso_prefix $(realpath "$NIX_BUILD_TOP")/"
$ genericBuild
$ nm -a $out/bin/hello | rg OSO
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(c-strcasecmp.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(close-stream.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(closeout.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(error.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(exitfail.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(fpending.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(getopt.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(getopt1.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(localcharset.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(progname.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(propername.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(quotearg.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(version-etc-fsf.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(version-etc.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(xalloc-die.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/./lib/libhello.a(xmalloc.o)
0000000000000000 - 00 0001   OSO hello-2.12.1/src/hello.o
```
