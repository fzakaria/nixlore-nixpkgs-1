From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tftp-hpa
Date: Sun, 29 Dec 2024 20:41:07 +0000
Message-ID: <369227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369227
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. Install tftp-hpa via whichever mechanism.

Almost assuredly another victim of the gcc 14 migration.

## Build log

```
error: builder for '/nix/store/99zixhn7xs9cc4gq99jnlqrqpk8z0yci-tftp-hpa-5.2.drv' failed with exit code 2;
       last 25 log lines:
       > gcc -g -O2 -W -Wall -Wpointer-arith -Wbad-function-cast -Wstrict-prototypes -Wmissing-prototypes -Wmissing-declarations -Wnested-externs -Winline -Wwrite-strings -Wundef -Wshadow -Wsign-compare -pipe -fno-strict-aliasing -I/build/tftp-hpa-5.2 -c xmalloc.c
       > gcc -g -O2 -W -Wall -Wpointer-arith -Wbad-function-cast -Wstrict-prototypes -Wmissing-prototypes -Wmissing-declarations -Wnested-externs -Winline -Wwrite-strings -Wundef -Wshadow -Wsign-compare -pipe -fno-strict-aliasing -I/build/tftp-hpa-5.2 -c xstrdup.c
       > rm -f libxtra.a
       > ar cq libxtra.a xmalloc.o xstrdup.o
       > ranlib libxtra.a
       > make[1]: Leaving directory '/build/tftp-hpa-5.2/lib'
       > make -C  common
       > make[1]: Entering directory '/build/tftp-hpa-5.2/common'
       > gcc -g -O2 -W -Wall -Wpointer-arith -Wbad-function-cast -Wstrict-prototypes -Wmissing-prototypes -Wmissing-declarations -Wnested-externs -Winline -Wwrite-strings -Wundef -Wshadow -Wsign-compare -pipe -fno-strict-aliasing -I/build/tftp-hpa-5.2 -c tftpsubs.c
       > rm -f libcommon.a
       > ar cq libcommon.a tftpsubs.o
       > ranlib libcommon.a
       > make[1]: Leaving directory '/build/tftp-hpa-5.2/common'
       > make -C  tftp
       > make[1]: Entering directory '/build/tftp-hpa-5.2/tftp'
       > gcc -g -O2 -W -Wall -Wpointer-arith -Wbad-function-cast -Wstrict-prototypes -Wmissing-prototypes -Wmissing-declarations -Wnested-externs -Winline -Wwrite-strings -Wundef -Wshadow -Wsign-compare -pipe -fno-strict-aliasing -I/build/tftp-hpa-5.2 -c tftp.c
       > tftp.c: In function 'tftp_sendfile':
       > tftp.c:88:5: error: implicit declaration of function 'bsd_signal'; did you mean 'ssignal'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >    88 |     bsd_signal(SIGALRM, timer);
       >       |     ^~~~~~~~~~
       >       |     ssignal
       > tftp.c:88:5: warning: nested extern declaration of 'bsd_signal' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wnested-externs-Wnested-externs8;;]
       > make[1]: *** [../MRULES:6: tftp.o] Error 1
       > make[1]: Leaving directory '/build/tftp-hpa-5.2/tftp'
       > make: *** [Makefile:7: tftp.build] Error 2
       For full logs, run 'nix log /nix/store/99zixhn7xs9cc4gq99jnlqrqpk8z0yci-tftp-hpa-5.2.drv'.
```

Full build failure log at https://gist.github.com/nipsy/92bfb490a8f754b4257b8b5421be0cbe.

## Metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```

## Notify maintainers

@7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369227
