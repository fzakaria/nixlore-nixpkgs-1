From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Sun, 04 May 2025 09:21:07 +0000
Message-ID: <403889.c2849103816@nixpkgs.nixlore.dev>
In-Reply-To: <403889@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#issuecomment-2849103816
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So ran the `printenv` and `env`. One variable stands out `XDG_DATA_DIR`:
```
-XDG_DATA_DIRS=/nix/store/s2bpzn6i8v4873a7jp9m8jwwj99ylq0h-patchelf-0.15.0/share
-TMP=/build
+XDG_DATA_DIRS=
+TMP=/private/tmp/nix-build-oakctl-0.2.12.drv-1
```

Plus the rest of the diff:
```
diff -u /tmp/linux /tmp/darwin
--- /tmp/linux	2025-05-04 11:16:53.261475351 +0200
+++ /tmp/darwin	2025-05-04 11:16:56.942444430 +0200
@@ -1,53 +1,58 @@
 GZIP_NO_TIMESTAMPS=1
+NIX_DONT_SET_RPATH=1
 depsTargetTargetPropagated=
 cmakeFlags=
 NIX_SSL_CERT_FILE=/no-cert-file.crt
 version=0.2.12
+LD_DYLD_PATH=/usr/lib/dyld
 outputs=out
 NIX_STORE=/nix/store
-TMPDIR=/build
+TMPDIR=/private/tmp/nix-build-oakctl-0.2.12.drv-1
 dontUnpack=1
 LD=ld
 NIX_ENFORCE_PURITY=1
-READELF=readelf
 doCheck=
 NIX_LOG_FD=2
+NIX_DONT_SET_RPATH_FOR_BUILD=1
+__propagatedImpureHostDeps=
 depsBuildBuild=
 TERM=xterm-256color
+NIX_NO_SELF_RPATH=1
+PATH_LOCALE=/nix/store/g05ixiavspfyf1fxn1h2x3mq3jhdfrnm-locale-118/share/locale
 SIZE=size
 propagatedNativeBuildInputs=
 strictDeps=
 AR=ar
 AS=as
-TEMP=/build
-NIX_BINTOOLS_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu=1
+TEMP=/private/tmp/nix-build-oakctl-0.2.12.drv-1
 SHLVL=1
-NIX_BUILD_TOP=/build
+NIX_BUILD_TOP=/private/tmp/nix-build-oakctl-0.2.12.drv-1
 NM=nm
-NIX_CFLAGS_COMPILE= -frandom-seed=05356dsmx4
+NIX_CFLAGS_COMPILE= -frandom-seed=1b85apg4d2 -isystem /nix/store/gm5q6ny432c7hg7n29ir4j6xykl9m5fn-libcxx-19.1.7-dev/include -isystem /nix/store/dzv2mymsklzzndanzv4c5qlppsckg0ly-compiler-rt-libc-19.1.7-dev/include -isystem /nix/store/9szgbdimq2rfdi23l60hz185si754vx7-libiconv-109-dev/include -isystem /nix/store/gzkq7qb8g6v5xvx4zik7qi80ksdf57bm-libresolv-83-dev/include -isystem /nix/store/67mvdyn4fzm37x7nqqy2ssh5lfmwmfgf-libsbuf-14.1.0-dev/include -isystem /nix/store/19k3q3rk37llqjlakr1gy6l7pcrschln-cups-headers-2.4.11/include -isystem /nix/store/gm5q6ny432c7hg7n29ir4j6xykl9m5fn-libcxx-19.1.7-dev/include -isystem /nix/store/dzv2mymsklzzndanzv4c5qlppsckg0ly-compiler-rt-libc-19.1.7-dev/include -isystem /nix/store/9szgbdimq2rfdi23l60hz185si754vx7-libiconv-109-dev/include -isystem /nix/store/gzkq7qb8g6v5xvx4zik7qi80ksdf57bm-libresolv-83-dev/include -isystem /nix/store/67mvdyn4fzm37x7nqqy2ssh5lfmwmfgf-libsbuf-14.1.0-dev/include -isystem /nix/store/19k3q3rk37llqjlakr1gy6l7pcrschln-cups-headers-2.4.11/include
+__impureHostDeps=/bin/sh /usr/lib/libSystem.B.dylib /usr/lib/system/libunc.dylib /dev/zero /dev/random /dev/urandom /bin/sh
 patches=
-buildInputs=/nix/store/fzng86iv5f6gws4cdv97s7va7kxnd43q-gcc-14.2.1.20250322-libgcc
+ZERO_AR_DATE=1
+NIX_IGNORE_LD_THROUGH_GCC=1
+buildInputs=
 versionCheckProgramArg=version
 SSL_CERT_FILE=/no-cert-file.crt
 depsBuildTarget=
 OBJCOPY=objcopy
-out=/nix/store/05356dsmx4fc5swrqgj75jjabjx4xmmi-oakctl-0.2.12
+out=/nix/store/1b85apg4d2s2r0s12swfby06vz3nlyg3-oakctl-0.2.12
 STRIP=strip
-XDG_DATA_DIRS=/nix/store/s2bpzn6i8v4873a7jp9m8jwwj99ylq0h-patchelf-0.15.0/share
-TMP=/build
+XDG_DATA_DIRS=
+TMP=/private/tmp/nix-build-oakctl-0.2.12.drv-1
 OBJDUMP=objdump
-PATH=/nix/store/cfykbaxf30y66h3nzwq8d5pg4zd4s5hi-auto-patchelf-0-unstable-2024-08-14/bin:/nix/store/n6a48h70jhwqc4x09kqbbfqsgjhw3ljc-binutils-wrapper-2.44/bin:/nix/store/hzw38c3f7s0w200cgk9645z53al7k8lw-binutils-2.44/bin:/nix/store/lkgfphix3sgfsm38smsw38xk81h3f3ig-glibc-2.40-66-bin/bin:/nix/store/h5rn37dd6vfvr9xb0jq85sq8hf6xchry-coreutils-9.6/bin:/nix/store/s2bpzn6i8v4873a7jp9m8jwwj99ylq0h-patchelf-0.15.0/bin:/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin:/nix/store/qs54xir5n4vhhbi22aydbkvyyq4v8p0l-gcc-14.2.1.20250322/bin:/nix/store/i74bzbaq6i1bgy9frznv9n21b2z77nyd-binutils-wrapper-2.44/bin:/nix/store/h5rn37dd6vfvr9xb0jq85sq8hf6xchry-coreutils-9.6/bin:/nix/store/7l0lfmx3pp9xs9i5q285vdjqy9hc0giv-findutils-4.10.0/bin:/nix/store/9q848nyysljzqgi1wd8hzj8yr7psh9xm-diffutils-3.10/bin:/nix/store/bz6z6c26ajk870qxipxkkp8a6cympj3l-gnused-4.9/bin:/nix/store/8i12gp78n1m9z794miwbsclgyyp5nm5s-gnugrep-3.11/bin:/nix/store/qi25cvn9j1xyvl9p7lp8nw9wqk5k648r-gawk-5.3.1/bin:/nix/store/x0yrczlkrid080mrgw4xrcq5r903djnf-gnutar-1.35/bin:/nix/store/0d3d2c8rk0qn1q9frxfsgzw6yp4cddph-gzip-1.13/bin:/nix/store/ssy7nai103s1q459qir4nsb8xj7abppn-bzip2-1.0.8-bin/bin:/nix/store/70d32kg7b61450yjdgkbfi6jdn3am65v-gnumake-4.4.1/bin:/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin:/nix/store/mk5kbj9vrzkwbxshy5v3r206fidky0f5-patch-2.7.6/bin:/nix/store/b3jrsidhy02p43aprq4393d8lm9vz1k6-xz-5.8.1-bin/bin:/nix/store/zggxy4h431z5r0qi75gwllbyywk2y8xv-file-5.46/bin
+PATH=/nix/store/xpja3ad45p55aryvgng6g9grp8yivvsd-clang-wrapper-19.1.7/bin:/nix/store/k6828vnjgvg78ypjqij39rqs6m3fqjvq-clang-19.1.7/bin:/nix/store/r9y8p97lcpm3kn03jsp157qr3kjhbxyh-coreutils-9.6/bin:/nix/store/1mrg8k5bprv5m9sxam91cbbx3ng5g158-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/19jgcqbfg1bgknq7g8cfiflfn5sz494d-cctools-binutils-darwin-1010.6/bin:/nix/store/sd6ii9z7h0bwkcfp21fmggb5fxdb7a99-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/0ccvgwg4cpgf9jwwc98rz7wxafsmsf44-libiconv-109/bin:/nix/store/r9y8p97lcpm3kn03jsp157qr3kjhbxyh-coreutils-9.6/bin:/nix/store/i79f6sf3nq4n3n435pjrp0782kc395id-findutils-4.10.0/bin:/nix/store/asydkkql8fmcc2jjpiybljk87fb5iwkd-diffutils-3.10/bin:/nix/store/yfk1iriif0acn91as6qg96nwz6hs93si-gnused-4.9/bin:/nix/store/vyfs7l798mabb0kqw5v7xk87mzjn3d3x-gnugrep-3.11/bin:/nix/store/w7m7ys9nqgwqf0h2rwcw50vhgyysqhv0-gawk-5.3.1/bin:/nix/store/rphdiw3w4s7cy16z1y0slryjgaw3xal6-gnutar-1.35/bin:/nix/store/j9ibqjfcya1hf9x5522biyvzj6srsd2q-gzip-1.13/bin:/nix/store/r1pisnlfd4s197gf4r3h4x0i7lrfa790-bzip2-1.0.8-bin/bin:/nix/store/shwsndmpjz2nc236q64cl89rhn6rgy1r-gnumake-4.4.1/bin:/nix/store/xhcgnphdwfg81j79nhspm0876cxglyj3-bash-5.2p37/bin:/nix/store/ikbp0808bn0ydvgx0ivaz5w6i1jzjsp5-patch-2.7.6/bin:/nix/store/96j0xfm60pzczgbqbw1qbn1l1gxlfps7-xz-5.8.1-bin/bin:/nix/store/vify5yqsg42blv631021bd45xbihdhzw-file-5.46/bin
 propagatedBuildInputs=
-CC=gcc
-NIX_CC=/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322
+CC=clang
+NIX_CC=/nix/store/xpja3ad45p55aryvgng6g9grp8yivvsd-clang-wrapper-19.1.7
 depsBuildTargetPropagated=
 depsBuildBuildPropagated=
-NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu=1
-CONFIG_SHELL=/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash
+DEVELOPER_DIR=/nix/store/afinrggjfrk7q9pb7rv50l50cj0y0l63-apple-sdk-11.3
+CONFIG_SHELL=/nix/store/xhcgnphdwfg81j79nhspm0876cxglyj3-bash-5.2p37/bin/bash
 __structuredAttrs=
 RANLIB=ranlib
 NIX_HARDENING_ENABLE=bindnow format fortify fortify3 pic relro stackclashprotection stackprotector strictoverflow zerocallusedregs
-NIX_LDFLAGS=-rpath /nix/store/05356dsmx4fc5swrqgj75jjabjx4xmmi-oakctl-0.2.12/lib  -L/nix/store/fzng86iv5f6gws4cdv97s7va7kxnd43q-gcc-14.2.1.20250322-libgcc/lib -L/nix/store/fzng86iv5f6gws4cdv97s7va7kxnd43q-gcc-14.2.1.20250322-libgcc/lib -L/nix/store/fzng86iv5f6gws4cdv97s7va7kxnd43q-gcc-14.2.1.20250322-libgcc/lib -L/nix/store/fzng86iv5f6gws4cdv97s7va7kxnd43q-gcc-14.2.1.20250322-libgcc/lib
-nativeBuildInputs=/nix/store/asddzsnpw5s1b97mp98ma866r7572r1c-auto-patchelf-hook /nix/store/bx6flpzk0dcs04ncsxxcgg849xaf93z6-version-check-hook
-name=oakctl-0.2.12
-depsHostHostPropagated=
+__darwinAllowLocalNetworking=
+NIX_LDFLAGS= -L/nix/store/b1a3d7b0kvr03q7mgy6may69m1c3k76a-libcxx-19.1.7/lib -L/nix/store/cfzl4zn0n2mqglfx1x757rssi84w0z1v-compiler-rt-libc-19.1.7/lib -L/nix/store/0ccvgwg4cpgf9jwwc98rz7wxafsmsf44-libiconv-109/lib -L/nix/store/w4xszq1syyk2av5qdv59bv4yxba4qgpc-libresolv-83/lib -L/nix/store/isrdkn6nry8ia3rhwzxyx65d83racwhj-libsbuf-14.1.0/lib -L/nix/store/y2m4cb8kk92cn3x0jr842ip1024br266-libutil-72/lib -L/nix/store/b1a3d7b0kvr03q7mgy6may69m1c3k76a-libcxx-19.1.7/lib -L/nix/store/cfzl4zn0n2mqglfx1x757rssi84w0z1v-compiler-rt-libc-19.1.7/lib -L/nix/store/0ccvgwg4cpgf9jwwc98rz7wxafsmsf44-libiconv-109/lib -L/nix/store/w4xszq1syyk2av5qdv59bv4yxba4qgpc-libresolv-83/lib -L/nix/store/isrdkn6nry8ia3rhwzxyx65d83racwhj-libsbuf-14.1.0/lib -L/nix/store/y2m4cb8kk92cn3x0jr842ip1024br266-libutil-72/lib
```
