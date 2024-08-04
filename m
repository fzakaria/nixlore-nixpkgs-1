From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: add openssl dependency to libida64
Date: Sun, 04 Aug 2024 00:39:20 +0000
Message-ID: <331654.c2267218247@nixpkgs.nixlore.dev>
In-Reply-To: <331654@nixpkgs.nixlore.dev>
References: <331654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331654#issuecomment-2267218247
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduction steps:
1. Launch (to ltrace, use command below)
2. Open any binary. Should say in console `Hex-Rays Decompiler plugin has been loaded (v8.4.0.240320)` and `The decompilation hotkey is F5.`
3. Press decompilation key F5. Observe server error even when internet access and decompilation server are working.
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p ltrace ida-free --run 'ltrace -s 128 -e dlopen ida64'
--- Called exec() ---
libQt5Core.so.5->dlopen("/nix/store/rdv8is127viw7jd6vfbdrz4zj0s656d5-ida-free-8.4.240320/opt/plugins/platforms/libqxcb.so.avx2", 4097) = nil
libQt5Core.so.5->dlopen("/nix/store/rdv8is127viw7jd6vfbdrz4zj0s656d5-ida-free-8.4.240320/opt/plugins/platforms/libqxcb.so", 4097)   = 0x56098002e720
libQt5Core.so.5->dlopen("libXcursor.so.1", 1)                                                                                       = nil
--snip--
libida64.so->dlopen("/nix/store/rdv8is127viw7jd6vfbdrz4zj0s656d5-ida-free-8.4.240320/opt/plugins/tds64.so", 2)                      = 0x5609808e0470
libida64.so->dlopen("libcrypto.so.1.1", 2)                                                                                          = nil
libida64.so->dlopen("libcrypto.so.10", 2)                                                                                           = nil
libida64.so->dlopen("libcrypto.so.1.0.2", 2)                                                                                        = nil
libida64.so->dlopen("libcrypto.so.1.0.0", 2)                                                                                        = nil
libida64.so->dlopen("libcrypto.so.3", 2)                                                                                            = nil
libida64.so->dlopen("libcrypto.so", 2)                                                                                              = nil
```
Logs in IDA built-in console:
```
lumina: dlopen: libcrypto.so: cannot open shared object file: No such file or directory
0: cloud: Server is not available
```
We can see that `libcrypto.so` is part of `openssl`:
```console
$ nix-locate --top-level --minimal --at-root "/lib/libcrypto.so"
quictls.out
openssl_3_3.out
openssl_3_2.out
openssl.out
openssl_legacy.out
mailspring.out
libressl_3_8.out
libressl_3_6.out
netcat.out
libressl_3_7.out
glamoroustoolkit.out
```
We turn to `strace` to try and see where this `dlopen()` call is searching for `libcrypto`:
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p strace ida-free --run 'strace -o /tmp/a.strace -ff -s 128 ida64'
$ ls /tmp/a.strace*
/tmp/a.strace.194286  /tmp/a.strace.194287  /tmp/a.strace.194288
$ grep -i libcrypto /tmp/a.strace.*
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/c6r62m84hywf4i6qq1h28f13zv38yqyp-gcc-13.3.0-lib/lib/libcrypto.so.1.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/7gzzk927as120sja4mwqcn28jv08q6s6-gcc-13.3.0-libgcc/lib/libcrypto.so.1.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libcrypto.so.1.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/bihw7p4zdqwyxmnc8h67c06lnjkvdan8-xgcc-13.3.0-libgcc/lib/libcrypto.so.1.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/c6r62m84hywf4i6qq1h28f13zv38yqyp-gcc-13.3.0-lib/lib/libcrypto.so.10", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/7gzzk927as120sja4mwqcn28jv08q6s6-gcc-13.3.0-libgcc/lib/libcrypto.so.10", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libcrypto.so.10", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/bihw7p4zdqwyxmnc8h67c06lnjkvdan8-xgcc-13.3.0-libgcc/lib/libcrypto.so.10", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/c6r62m84hywf4i6qq1h28f13zv38yqyp-gcc-13.3.0-lib/lib/libcrypto.so.1.0.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/7gzzk927as120sja4mwqcn28jv08q6s6-gcc-13.3.0-libgcc/lib/libcrypto.so.1.0.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libcrypto.so.1.0.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/bihw7p4zdqwyxmnc8h67c06lnjkvdan8-xgcc-13.3.0-libgcc/lib/libcrypto.so.1.0.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/c6r62m84hywf4i6qq1h28f13zv38yqyp-gcc-13.3.0-lib/lib/libcrypto.so.1.0.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/7gzzk927as120sja4mwqcn28jv08q6s6-gcc-13.3.0-libgcc/lib/libcrypto.so.1.0.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libcrypto.so.1.0.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/bihw7p4zdqwyxmnc8h67c06lnjkvdan8-xgcc-13.3.0-libgcc/lib/libcrypto.so.1.0.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/c6r62m84hywf4i6qq1h28f13zv38yqyp-gcc-13.3.0-lib/lib/libcrypto.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/7gzzk927as120sja4mwqcn28jv08q6s6-gcc-13.3.0-libgcc/lib/libcrypto.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libcrypto.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/bihw7p4zdqwyxmnc8h67c06lnjkvdan8-xgcc-13.3.0-libgcc/lib/libcrypto.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/c6r62m84hywf4i6qq1h28f13zv38yqyp-gcc-13.3.0-lib/lib/libcrypto.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/7gzzk927as120sja4mwqcn28jv08q6s6-gcc-13.3.0-libgcc/lib/libcrypto.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libcrypto.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
/tmp/a.strace.194286:openat(AT_FDCWD, "/nix/store/bihw7p4zdqwyxmnc8h67c06lnjkvdan8-xgcc-13.3.0-libgcc/lib/libcrypto.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```
For some reason, it only seems to be searching `gcc` related paths.
Here is the `RUNPATH` of the binary, for reference:
```console
$ readelf -d "$(NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link '<nixpkgs>' -A ida-free)"/bin/ida64 | grep 'R.*PATH'
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/7b9llllcd67751rcmmci1nmxjwjb39ds-cairo-1.18.0/lib:/nix/store/wbqwrp6gpf31acmdchik5lsj8zdw2z24-dbus-1.14.10/lib:/nix/store/vnhqx6igicr4aw5gc3d6wfnlq6n8yvaw-fontconfig-2.15.0-bin/lib:/nix/store/gclghd2c4a0gnj994p9ygqv9xiwmalfh-freetype-2.13.2/lib:/nix/store/26j6mq0phgnixz9m8spqh85kfb43i584-glib-2.80.3-bin/lib:/nix/store/3mzh8lvgbynm9daj7c82k2sfsfhrsfsy-gtk+3-3.24.42/lib:/nix/store/r0n418n67p3n7642ana2nzpp1lr40zyy-libdrm-2.4.121/lib:/nix/store/d6gvgzzifggrb7fh1v0yi8bvrdlwhpqa-libglvnd-1.7.0/lib:/nix/store/qwirfr2adh1173hyw34vjygnma4w8azd-libkrb5-1.21.2/lib:/nix/store/dffl5kwymf8zp1jvd6l2l769sxfnipfi-libsecret-0.21.4/lib:/nix/store/hjspqdvym6v553582mxp2a3f84p4aqyr-qtbase-5.15.14-bin/lib:/nix/store/2nsmlz6w6zx43nbpb3hjyf3nxzhxfgfw-libunwind-1.8.1/lib:/nix/store/dmz152ivgpngvvd76gjpdicg3vallny8-libxkbcommon-1.7.0/lib:/nix/store/ppfzl2wqzs7ljfj0dxypcvrhr9x6ka3f-openssl-3.0.14-bin/lib:/nix/store/3s3rjkl3mx05wp0lmxgwkaqhbz9sy6kk-gcc-13.3.0/lib:/nix/store/avi39wkzdrms4f6gjp64zgyh157g9pla-libICE-1.1.1/lib:/nix/store/7w135w67gx1cn97crp5rry3gwd095kpd-libSM-1.2.4/lib:/nix/store/b3sjqm35cp6yi6j5cddb893cigzcpcln-libX11-1.8.9/lib:/nix/store/vyrfp4rhzczf675xm3w5wbw5aymysmnq-libXau-1.0.11/lib:/nix/store/hlmrl1k9smf9xrbsq97cgbkv10176iab-libxcb-1.17.0/lib:/nix/store/a753y1mlbf39xkhifx01dpxczgcjx01h-libXext-1.3.6/lib:/nix/store/jsvaajggagkvj186jcl3siyxwrvvwpzz-libXi-1.8.1/lib:/nix/store/i69mkv3aycilql0ji1gvrhry78jwb52d-libXrender-0.9.11/lib:/nix/store/x065k38b008bgk3lw6qbzcs5bwdc8y39-xcb-util-image-0.4.1/lib:/nix/store/y21y9z821wj7vqz4kzd4y5764cjfn14d-xcb-util-keysyms-0.4.1/lib:/nix/store/7rd4b08axmpg5nnys8kkjbmj7cxlkdlc-xcb-util-renderutil-0.3.10/lib:/nix/store/fiwwkqgfgb4g2f63iycpsx2h5amk2jdv-xcb-util-wm-0.4.2/lib:/nix/store/rc18a8k50zmrif61250sfidkqvlg41ln-zlib-1.3.1/lib]
```
However, if you run with `openssl` in the `LD_LIBRARY_PATH`, the application works:
```console
$ NIXPKGS_ALLOW_UNFREE=1 LD_LIBRARY_PATH="$(nix-build "$(nix-instantiate -E 'with import <nixpkgs> {}; lib.getLib openssl')")"/lib nix-shell -p ida-free --run ida64\
(decompilation works)
```
