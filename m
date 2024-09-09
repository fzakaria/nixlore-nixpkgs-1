From: "GiyoMoon" <GiyoMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.0.2 -> 9.1.0
Date: Mon, 09 Sep 2024 08:56:18 +0000
Message-ID: <338598.c2337530304@nixpkgs.nixlore.dev>
In-Reply-To: <338598@nixpkgs.nixlore.dev>
References: <338598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338598#issuecomment-2337530304
X-GitHub-Login: GiyoMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, `qemu 9.1.0` fails to build on my system.
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.20.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
```
error: builder for '/nix/store/czyw7yx2ywwf7bzndsdkmc9zlfsh5qpa-qemu-9.1.0.drv' failed with exit code 1;
       last 25 log lines:
       > [958/6499] Compiling C object libblock.a.p/block_monitor_bitmap-qmp-cmds.c.o
       > [959/6499] Compiling C object libblock.a.p/block_file-posix.c.o
       > FAILED: libblock.a.p/block_file-posix.c.o
       > clang -Ilibblock.a.p -I. -I.. -Iqapi -Itrace -Iui -Iui/shader -Iblock -I/nix/store/jcjsb1j4wgisax1yxg70fqkns226a1a7-zstd-1.5.6-dev/include -I/nix/store/msk5fbqh4w4sr4sn9p9hm8fnmk2d4f65-zlib-1.3.1-dev/include -I/nix/store/ms2wc83ixqvv9ynmwr3z7ki0fd8q4hnm-libiscsi-1.20.0/include -I/nix/store/g4zbipp4xgqynsss9sb068hm2khp7jij-curl-8.9.1-dev/include -I/nix/store/9n38970sj7ygcj02gb0cp3d4f6nd9crx-glib-2.80.4-dev/include/glib-2.0 -I/nix/store/7djvgxggk62mmpy877rs6kjy8nfdj3xa-glib-2.80.4/lib/glib-2.0/include -I/nix/store/9n38970sj7ygcj02gb0cp3d4f6nd9crx-glib-2.80.4-dev/include -fdiagnostics-color=auto -Wall -Winvalid-pch -std=gnu11 -O2 -g -fstack-protector-strong -Wempty-body -Wendif-labels -Wexpansion-to-defined -Wformat-security -Wformat-y2k -Wignored-qualifiers -Winit-self -Wmissing-format-attribute -Wmissing-prototypes -Wnested-externs -Wold-style-definition -Wredundant-decls -Wstrict-prototypes -Wtype-limits -Wundef -Wvla -Wwrite-strings -Wno-gnu-variable-sized-type-not-at-end -Wno-initializer-overrides -Wno-missing-include-dirs -Wno-psabi -Wno-shift-negative-value -Wno-string-plus-int -Wno-tautological-type-limit-compare -Wno-typedef-redefinition -iquote . -iquote /private/tmp/nix-build-qemu-9.1.0.drv-0/qemu-9.1.0 -iquote /private/tmp/nix-build-qemu-9.1.0.drv-0/qemu-9.1.0/include -iquote /private/tmp/nix-build-qemu-9.1.0.drv-0/qemu-9.1.0/host/include/aarch64 -iquote /private/tmp/nix-build-qemu-9.1.0.drv-0/qemu-9.1.0/host/include/generic -iquote /private/tmp/nix-build-qemu-9.1.0.drv-0/qemu-9.1.0/tcg/aarch64 -D_GNU_SOURCE -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fno-strict-aliasing -fno-common -fwrapv -fno-pie -ftrivial-auto-var-init=zero -fzero-call-used-regs=used-gpr -MD -MQ libblock.a.p/block_file-posix.c.o -MF libblock.a.p/block_file-posix.c.o.d -o libblock.a.p/block_file-posix.c.o -c ../block/file-posix.c
       > In file included from ../block/file-posix.c:51:
       > In file included from /nix/store/104lz9wl5cb0wm11cqfmx29h0q07qav1-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h:49:
       > /nix/store/104lz9wl5cb0wm11cqfmx29h0q07qav1-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOTypes.h:81:49: error: expected ';' after top level declarator
       > typedef mach_vm_address_t       IOVirtualAddress __kernel_ptr_semantics;
       >                                                 ^
       > In file included from ../block/file-posix.c:51:
       > In file included from /nix/store/104lz9wl5cb0wm11cqfmx29h0q07qav1-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h:52:
       > /nix/store/104lz9wl5cb0wm11cqfmx29h0q07qav1-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/OSMessageNotification.h:120:53: error: expected ';' after top level declarator
       > typedef natural_t OSAsyncReference[kOSAsyncRefCount] __kernel_ptr_semantics;
       >                                                     ^
       > 2 errors generated.
       > [960/6499] Compiling C object libblock.a.p/block_vvfat.c.o
       > [961/6499] Compiling C object libblockdev.a.p/job-qmp.c.o
       > [962/6499] Compiling C object libblock.a.p/block_curl.c.o
       > [963/6499] Compiling C object libblockdev.a.p/block_export_export.c.o
       > [964/6499] Compiling C object libblockdev.a.p/iothread.c.o
       > [965/6499] Compiling C object libblockdev.a.p/blockdev-nbd.c.o
       > [966/6499] Compiling C object libblock.a.p/block_iscsi.c.o
       > [967/6499] Compiling C object libblockdev.a.p/blockdev.c.o
       > [968/6499] Compiling C object libblockdev.a.p/nbd_server.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix-store -l /nix/store/czyw7yx2ywwf7bzndsdkmc9zlfsh5qpa-qemu-9.1.0.drv'.
```
