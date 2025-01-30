From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-hall: fix cross build
Date: Thu, 30 Jan 2025 19:14:14 +0000
Message-ID: <377762.c2625360958@nixpkgs.nixlore.dev>
In-Reply-To: <377762@nixpkgs.nixlore.dev>
References: <377762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377762#issuecomment-2625360958
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The guile package doesn't cross compiles
```
guile> configurePhase completed in 1 minutes 6 seconds
guile> Running phase: buildPhase
guile> build flags: SHELL=/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash
guile> make -C libguile scmconfig.h
guile> make[1]: Entering directory '/build/guile-3.0.10/libguile'
guile>   GEN      gen-scmconfig.o
guile> In file included from ../libguile/inline.h:28,
guile>                  from ../libguile/gc.h:25,
guile>                  from ./strings.h:25,
guile>                  from /nix/store/hn4s3cq7368jkb2db02gzxhdzfa3g9zp-glibc-2.40-36-dev/include/string.h:462,
guile>                  from gen-scmconfig.c:142:
guile> ../libguile/scm.h:30:10: fatal error: libguile/scmconfig.h: No such file or directory
guile>    30 | #include "libguile/scmconfig.h"
guile>       |          ^~~~~~~~~~~~~~~~~~~~~~
guile> compilation terminated.
guile> make[1]: *** [Makefile:4478: gen-scmconfig.o] Error 1
guile> make[1]: Leaving directory '/build/guile-3.0.10/libguile'
guile> make: *** [Makefile:2615: libguile/scmconfig.h] Error 2
```
