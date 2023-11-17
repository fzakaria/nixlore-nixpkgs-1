From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sratom: 0.6.14 -> 0.6.16
Date: Fri, 17 Nov 2023 02:12:24 +0000
Message-ID: <263860.c1815637137@nixpkgs.nixlore.dev>
In-Reply-To: <263860@nixpkgs.nixlore.dev>
References: <263860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263860#issuecomment-1815637137
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the darwin builds fail while in https://github.com/NixOS/nixpkgs/pull/232496 they worked

```
error: builder for '/nix/store/48vgrasry52vmzhvn0gksvmswfx290r3-zix-0.4.2.drv' failed with exit code 1;
       last 10 log lines:
       > [12/58] Compiling C object libzix-0.0.dylib.p/src_system.c.o
       > [13/58] Compiling C object libzix-0.0.dylib.p/src_tree.c.o
       > [14/58] Compiling C object libzix-0.0.dylib.p/src_posix_filesystem_posix.c.o
       > FAILED: libzix-0.0.dylib.p/src_posix_filesystem_posix.c.o
       > clang -Ilibzix-0.0.dylib.p -I. -I.. -I../include -fvisibility=hidden -fcolor-diagnostics -DNDEBUG -Wall -Winvalid-pch -std=c99 -DZIX_NO_DEFAULT_CONFIG -D_DARWIN_C_SOURCE -DHAVE_CLOCK_GETTIME -DHAVE_FILENO -DHAVE_FLOCK -DHAVE_LSTAT -DHAVE_MLOCK -DHAVE_PATHCONF -DHAVE_POSIX_MEMALIGN -DHAVE_REALPATH -DHAVE_SYSCONF -DHAVE_CLONEFILE -DZIX_INTERNAL -MD -MQ libzix-0.0.dylib.p/src_posix_filesystem_posix.c.o -MF libzix-0.0.dylib.p/src_posix_filesystem_posix.c.o.d -o libzix-0.0.dylib.p/src_posix_filesystem_posix.c.o -c ../src/posix/filesystem_posix.c
       > ../src/posix/filesystem_posix.c:61:56: error: call to undeclared function 'fdatasync'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >   const ZixStatus st0 = zix_posix_status(dst_fd >= 0 ? fdatasync(dst_fd) : 0);
       >                                                        ^
       > 1 error generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/48vgrasry52vmzhvn0gksvmswfx290r3-zix-0.4.2.drv'.
```
