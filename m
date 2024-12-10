From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: proxysql
Date: Tue, 10 Dec 2024 15:08:09 +0000
Message-ID: <363946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363946
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build .#proxysql ` on current `master` and `release-24.11` branch

## Build log

Build Log
```
error: builder for '/nix/store/w5sa5mmhi12991v7wisiqbar45sz4z2c-proxysql-2.6.0.drv' failed with exit code 2;
       last 25 log lines:
       > /nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=link gcc -fno-strict-aliasing   -g -O2   -o largepost largepost.o ../../src/microhttpd/libmicrohttpd.la
       > libtool: link: gcc -fno-strict-aliasing -g -O2 -o .libs/logging logging.o  ../../src/microhttpd/.libs/libmicrohttpd.so -pthread -Wl,-rpath -Wl,/usr/local/lib
       > libtool: link: gcc -fno-strict-aliasing -g -O2 -o .libs/hellobrowser hellobrowser.o  ../../src/microhttpd/.libs/libmicrohttpd.so -pthread -Wl,-rpath -Wl,/usr/local/lib
       > libtool: link: gcc -fno-strict-aliasing -g -O2 -o .libs/responseheaders responseheaders.o  ../../src/microhttpd/.libs/libmicrohttpd.so -pthread -Wl,-rpath -Wl,/usr/local/lib
       > libtool: link: gcc -fno-strict-aliasing -g -O2 -o .libs/basicauthentication basicauthentication.o  ../../src/microhttpd/.libs/libmicrohttpd.so -pthread -Wl,-rpath -Wl,/usr/local/lib
       > /nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=link gcc -fno-strict-aliasing   -g -O2   -o sessions sessions.o ../../src/microhttpd/libmicrohttpd.la
       > libtool: link: gcc -fno-strict-aliasing -g -O2 -o .libs/tlsauthentication tlsauthentication.o  ../../src/microhttpd/.libs/libmicrohttpd.so -pthread -Wl,-rpath -Wl,/usr/local/lib
       > libtool: link: gcc -fno-strict-aliasing -g -O2 -o .libs/largepost largepost.o  ../../src/microhttpd/.libs/libmicrohttpd.so -pthread -Wl,-rpath -Wl,/usr/local/lib
       > libtool: link: gcc -fno-strict-aliasing -g -O2 -o .libs/simplepost simplepost.o  ../../src/microhttpd/.libs/libmicrohttpd.so -pthread -Wl,-rpath -Wl,/usr/local/lib
       > libtool: link: gcc -fno-strict-aliasing -g -O2 -o .libs/sessions sessions.o  ../../src/microhttpd/.libs/libmicrohttpd.so -pthread -Wl,-rpath -Wl,/usr/local/lib
       > make[6]: Leaving directory '/build/source/deps/libmicrohttpd/libmicrohttpd-1.0.1/doc/examples'
       > make[5]: Leaving directory '/build/source/deps/libmicrohttpd/libmicrohttpd-1.0.1/doc/examples'
       > make[4]: Leaving directory '/build/source/deps/libmicrohttpd/libmicrohttpd-1.0.1/doc'
       > make[3]: Leaving directory '/build/source/deps/libmicrohttpd/libmicrohttpd-1.0.1'
       > make[2]: Leaving directory '/build/source/deps/libmicrohttpd/libmicrohttpd-1.0.1'
       > cd sqlite3/sqlite3 && gcc -shared -o libsqlite3.so sqlite3.o
       > ar crus lib/libjemalloc_pic.a src/jemalloc.pic.o src/arena.pic.o src/background_thread.pic.o src/base.pic.o src/bin.pic.o src/bitmap.pic.o src/ckh.pic.o src/ctl.pic.o src/div.pic.o src/extent.pic.o src/extent_dss.pic.o src/extent_mmap.pic.o src/hash.pic.o src/hook.pic.o src/large.pic.o src/log.pic.o src/malloc_io.pic.o src/mutex.pic.o src/mutex_pool.pic.o src/nstime.pic.o src/pages.pic.o src/prng.pic.o src/prof.pic.o src/rtree.pic.o src/stats.pic.o src/sc.pic.o src/sz.pic.o src/tcache.pic.o src/test_hooks.pic.o src/ticker.pic.o src/tsd.pic.o src/witness.pic.o src/jemalloc_cpp.pic.o
       > gcc -shared -Wl,-soname,libjemalloc.so.2  -o lib/libjemalloc.so.2 src/jemalloc.pic.o src/arena.pic.o src/background_thread.pic.o src/base.pic.o src/bin.pic.o src/bitmap.pic.o src/ckh.pic.o src/ctl.pic.o src/div.pic.o src/extent.pic.o src/extent_dss.pic.o src/extent_mmap.pic.o src/hash.pic.o src/hook.pic.o src/large.pic.o src/log.pic.o src/malloc_io.pic.o src/mutex.pic.o src/mutex_pool.pic.o src/nstime.pic.o src/pages.pic.o src/prng.pic.o src/prof.pic.o src/rtree.pic.o src/stats.pic.o src/sc.pic.o src/sz.pic.o src/tcache.pic.o src/test_hooks.pic.o src/ticker.pic.o src/tsd.pic.o src/witness.pic.o src/jemalloc_cpp.pic.o  -lm -lstdc++ -lgcc -lm -pthread
       > ar: `u' modifier ignored since `D' is the default (see `U')
       > ln -sf libjemalloc.so.2 lib/libjemalloc.so
       > ar crus lib/libjemalloc.a src/jemalloc.o src/arena.o src/background_thread.o src/base.o src/bin.o src/bitmap.o src/ckh.o src/ctl.o src/div.o src/extent.o src/extent_dss.o src/extent_mmap.o src/hash.o src/hook.o src/large.o src/log.o src/malloc_io.o src/mutex.o src/mutex_pool.o src/nstime.o src/pages.o src/prng.o src/prof.o src/rtree.o src/stats.o src/sc.o src/sz.o src/tcache.o src/test_hooks.o src/ticker.o src/tsd.o src/witness.o src/jemalloc_cpp.o
       > ar: `u' modifier ignored since `D' is the default (see `U')
       > make[2]: Leaving directory '/build/source/deps/jemalloc/jemalloc-5.2.0'
       > make[1]: Leaving directory '/build/source/deps'
       > make: *** [Makefile:108: build_deps] Error 2
       For full logs, run 'nix log /nix/store/w5sa5mmhi12991v7wisiqbar45sz4z2c-proxysql-2.6.0.drv'.
```
## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.3, NixOS, 24.11 (Vicuna), 24.11.20241210.e6aebef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, powerpc64le-linux, riscv64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/bimspgs3cpapsbz7a2vi690916fgrvs5-lix-2.91.1/share`
 - nixpkgs: `/nix/store/k91sngrgn6rq2dlz58jwkbz4kq71xspp-source`
 ```
## Notify maintainers

@dasJ @helsinki-Jo @Scriptkiddi @SlothOfAnarchy

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363946
