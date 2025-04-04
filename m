From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.85.0 -> 1.86.0
Date: Fri, 04 Apr 2025 15:42:23 +0000
Message-ID: <395734.c2779133392@nixpkgs.nixlore.dev>
In-Reply-To: <395734@nixpkgs.nixlore.dev>
References: <395734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395734#issuecomment-2779133392
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compilation is broken...

```
% nix-build . -A pkgsCross.aarch64-multiplatform.rustc
these 5 derivations will be built:
  /nix/store/0iaj6mvjcgicy4jxvb405qccbrml8qrg-aarch64-unknown-linux-gnu-rustc-1.86.0.drv
  /nix/store/0n1p3x2wksyi3vqbrp8wc5g93acrl0gy-aarch64-unknown-linux-gnu-rustc-wrapper-1.86.0.drv
  /nix/store/7w63wrfpgsz6hxabc31b12i4dljdc4id-aarch64-unknown-linux-gnu-cargo-1.86.0.drv
  /nix/store/pvg76f4m4yc1bfmabp9f8rzzirc7igvh-rustc-aarch64-unknown-linux-gnu-1.86.0.drv
  /nix/store/6psq4zc3af3dizf7l7z1sa391hv0qhyz-rustc-wrapper-1.86.0.drv
cannot build on 'ssh://localhost': error: cannot connect to 'localhost': error: unable to execute 'bash': No such file or directory
building '/nix/store/0iaj6mvjcgicy4jxvb405qccbrml8qrg-aarch64-unknown-linux-gnu-rustc-1.86.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/7a7vgg8m8nb28mfq2v49alzlnyl50qyk-rustc-1.86.0-src.tar.gz
source root is rustc-1.86.0-src
setting SOURCE_DATE_EPOCH to timestamp 1743457044 of file "rustc-1.86.0-src/x.py"
unpackPhase completed in 48 seconds
Running phase: patchPhase
applying patch /nix/store/wga3bk2y73parj91qg0mp2ij3frc3379-bootstrap-skip-nostd-docs
patching file src/bootstrap/src/core/build_steps/doc.rs
patching script interpreter paths in src/etc
src/etc/cpu-usage-over-time-plot.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/bash"
src/etc/cat-and-grep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/sh"
src/etc/rust-lldb: interpreter directive changed from "#!/bin/sh" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/sh"
src/etc/rust-gdb: interpreter directive changed from "#!/bin/sh" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/sh"
src/etc/generate-deriving-span-tests.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/mb8ppslyqw72l58hbhn97zx2v2zvczhr-python3-3.12.9/bin/python"
src/etc/dec2flt_table.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mb8ppslyqw72l58hbhn97zx2v2zvczhr-python3-3.12.9/bin/python3"
src/etc/pre-push.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/bash"
src/etc/htmldocck.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/mb8ppslyqw72l58hbhn97zx2v2zvczhr-python3-3.12.9/bin/python"
src/etc/installer/pkg/postinstall: interpreter directive changed from "#!/bin/sh" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/sh"
src/etc/rust-gdbgui: interpreter directive changed from "#!/bin/sh" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/sh"
src/etc/indenter: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/mb8ppslyqw72l58hbhn97zx2v2zvczhr-python3-3.12.9/bin/python"
src/etc/generate-keyword-tests.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/mb8ppslyqw72l58hbhn97zx2v2zvczhr-python3-3.12.9/bin/python"
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/sh"
configure flags: --prefix=/nix/store/n5scrahhcbm3j5d9m8pr8v0zjxjqwqkg-aarch64-unknown-linux-gnu-rustc-1.86.0 --sysconfdir=/nix/store/n5scrahhcbm3j5d9m8pr8v0zjxjqwqkg-aarch64-unknown-linux-gnu-rustc-1.86.0/etc --rel
ease-channel=stable --set=build.rustc=/nix/store/s5cgciki0ac83rkcj765pzhgyj33lmi2-rustc-wrapper-1.86.0/bin/rustc --set=build.cargo=/nix/store/csw5qnkigrwd5r7cmyxp2ip7svcgbs83-cargo-1.86.0/bin/cargo --tools=rustc\,r
ustdoc\,rust-analyzer-proc-macro-srv --enable-rpath --enable-vendor --disable-lld --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-gnu --target=aarch64-unknown-linux-gnu --set=target.x86_64-unknown-linu
x-gnu.cc=/nix/store/bbs3vxxbwhy2d7kx3xl0qy94dv4x3nbj-gcc-wrapper-14.2.1.20250322/bin/cc --set=target.x86_64-unknown-linux-gnu.cc=/nix/store/bbs3vxxbwhy2d7kx3xl0qy94dv4x3nbj-gcc-wrapper-14.2.1.20250322/bin/cc --set=
target.aarch64-unknown-linux-gnu.cc=/nix/store/ds0w01q68v9p2vs7wpxwg56n8709r8jk-aarch64-unknown-linux-gnu-gcc-wrapper-14.2.1.20250322/bin/aarch64-unknown-linux-gnu-cc --set=target.x86_64-unknown-linux-gnu.linker=/n
ix/store/bbs3vxxbwhy2d7kx3xl0qy94dv4x3nbj-gcc-wrapper-14.2.1.20250322/bin/cc --set=target.x86_64-unknown-linux-gnu.linker=/nix/store/bbs3vxxbwhy2d7kx3xl0qy94dv4x3nbj-gcc-wrapper-14.2.1.20250322/bin/cc --set=target.
aarch64-unknown-linux-gnu.linker=/nix/store/ds0w01q68v9p2vs7wpxwg56n8709r8jk-aarch64-unknown-linux-gnu-gcc-wrapper-14.2.1.20250322/bin/aarch64-unknown-linux-gnu-cc --set=target.x86_64-unknown-linux-gnu.cxx=/nix/sto
re/bbs3vxxbwhy2d7kx3xl0qy94dv4x3nbj-gcc-wrapper-14.2.1.20250322/bin/c++ --set=target.x86_64-unknown-linux-gnu.cxx=/nix/store/bbs3vxxbwhy2d7kx3xl0qy94dv4x3nbj-gcc-wrapper-14.2.1.20250322/bin/c++ --set=target.aarch64
-unknown-linux-gnu.cxx=/nix/store/ds0w01q68v9p2vs7wpxwg56n8709r8jk-aarch64-unknown-linux-gnu-gcc-wrapper-14.2.1.20250322/bin/aarch64-unknown-linux-gnu-c++ --set=target.x86_64-unknown-linux-gnu.crt-static=false --se
t=target.x86_64-unknown-linux-gnu.crt-static=false --set=target.aarch64-unknown-linux-gnu.crt-static=false --enable-llvm-link-shared --set=target.x86_64-unknown-linux-gnu.llvm-config=/nix/store/yb0618inrdsxiczd6hjd
p3b5a1fvm6yi-llvm-19.1.7-dev/bin/llvm-config --set=target.x86_64-unknown-linux-gnu.llvm-config=/nix/store/yb0618inrdsxiczd6hjdp3b5a1fvm6yi-llvm-19.1.7-dev/bin/llvm-config --set=target.aarch64-unknown-linux-gnu.llvm
-config=/nix/store/yb0618inrdsxiczd6hjdp3b5a1fvm6yi-llvm-19.1.7-dev/bin/llvm-config --disable-llvm-bitcode-linker --enable-profiler
configure: processing command line
configure:
configure: build.configure-args := ['--prefix=/nix/store/n5scrahhcbm3j5d9m8pr8v0z ...
configure: install.prefix       := /nix/store/n5scrahhcbm3j5d9m8pr8v0zjxjqwqkg-aa ...
configure: install.sysconfdir   := /nix/store/n5scrahhcbm3j5d9m8pr8v0zjxjqwqkg-aa ...
configure: rust.channel         := stable
configure: build.rustc          := /nix/store/s5cgciki0ac83rkcj765pzhgyj33lmi2-ru ...
configure: build.cargo          := /nix/store/csw5qnkigrwd5r7cmyxp2ip7svcgbs83-ca ...
configure: target.x86_64-unknown-linux-gnu.cc := /nix/store/bbs3vxxbwhy2d7kx3xl0q ...
configure: target.x86_64-unknown-linux-gnu.cc := /nix/store/bbs3vxxbwhy2d7kx3xl0q ...
configure: target.aarch64-unknown-linux-gnu.cc := /nix/store/ds0w01q68v9p2vs7wpxw ...
configure: target.x86_64-unknown-linux-gnu.linker := /nix/store/bbs3vxxbwhy2d7kx3 ...
configure: target.x86_64-unknown-linux-gnu.linker := /nix/store/bbs3vxxbwhy2d7kx3 ...
configure: target.aarch64-unknown-linux-gnu.linker := /nix/store/ds0w01q68v9p2vs7 ...
configure: target.x86_64-unknown-linux-gnu.cxx := /nix/store/bbs3vxxbwhy2d7kx3xl0 ...
configure: target.x86_64-unknown-linux-gnu.cxx := /nix/store/bbs3vxxbwhy2d7kx3xl0 ...
configure: target.aarch64-unknown-linux-gnu.cxx := /nix/store/ds0w01q68v9p2vs7wpx ...
configure: target.x86_64-unknown-linux-gnu.crt-static := False
configure: target.x86_64-unknown-linux-gnu.crt-static := False
configure: target.aarch64-unknown-linux-gnu.crt-static := False
configure: target.x86_64-unknown-linux-gnu.llvm-config := /nix/store/yb0618inrdsx ...
configure: target.x86_64-unknown-linux-gnu.llvm-config := /nix/store/yb0618inrdsx ...
configure: target.aarch64-unknown-linux-gnu.llvm-config := /nix/store/yb0618inrds ...
configure: build.tools          := ['rustc', 'rustdoc', 'rust-analyzer-proc-macro ...
configure: rust.rpath           := True
configure: build.vendor         := True
configure: rust.lld             := False
configure: build.build          := x86_64-unknown-linux-gnu
configure: build.host           := ['x86_64-unknown-linux-gnu']
configure: build.target         := ['aarch64-unknown-linux-gnu']
configure: llvm.link-shared     := True
configure: rust.llvm-bitcode-linker := False
configure: build.profiler       := True
configure: profile              := dist
configure:
configure: writing `config.toml` in current directory
configure:
configure: run `python /build/rustc-1.86.0-src/x.py --help`
Running phase: buildPhase
Building bootstrap
   Compiling proc-macro2 v1.0.89
   Compiling memchr v2.7.4
   Compiling unicode-ident v1.0.13
   Compiling typenum v1.17.0
   Compiling version_check v0.9.5
   Compiling shlex v1.3.0
   Compiling libc v0.2.167
   Compiling serde v1.0.215
   Compiling crossbeam-utils v0.8.20
   Compiling regex-syntax v0.8.5
   Compiling rustix v0.38.40
   Compiling cfg-if v1.0.0
   Compiling bitflags v2.6.0
   Compiling pkg-config v0.3.31
   Compiling linux-raw-sys v0.4.14
   Compiling heck v0.5.0
   Compiling clap_lex v0.7.2
   Compiling anstyle v1.0.10
   Compiling cc v1.1.22
   Compiling log v0.4.22
   Compiling clap_builder v4.5.20
   Compiling serde_json v1.0.132
   Compiling semver v1.0.23
   Compiling generic-array v0.14.7
   Compiling same-file v1.0.6
   Compiling walkdir v2.5.0
   Compiling ryu v1.0.18
   Compiling aho-corasick v1.1.3
   Compiling itoa v1.0.11
   Compiling bootstrap v0.0.0 (/build/rustc-1.86.0-src/src/bootstrap)
   Compiling cpufeatures v0.2.15
   Compiling object v0.36.5
   Compiling home v0.5.9
   Compiling termcolor v1.4.1
   Compiling crossbeam-epoch v0.9.18
   Compiling cmake v0.1.48
   Compiling quote v1.0.37
   Compiling crossbeam-deque v0.8.5
   Compiling syn v2.0.87
   Compiling lzma-sys v0.1.20
   Compiling filetime v0.2.25
   Compiling regex-automata v0.4.9
   Compiling xz2 v0.1.7
   Compiling block-buffer v0.10.4
   Compiling crypto-common v0.1.6
   Compiling digest v0.10.7
   Compiling sha2 v0.10.8
   Compiling xattr v1.3.1
   Compiling fd-lock v4.0.2
   Compiling tar v0.4.43
   Compiling toml v0.5.11
   Compiling clap_derive v4.5.18
   Compiling serde_derive v1.0.215
   Compiling bstr v1.10.0
   Compiling globset v0.4.15
   Compiling opener v0.5.2
   Compiling ignore v0.4.23
   Compiling clap v4.5.20
   Compiling clap_complete v4.5.37
   Compiling build_helper v0.1.0 (/build/rustc-1.86.0-src/src/build_helper)
    Finished `dev` profile [unoptimized] target(s) in 24.77s
WARNING: The `change-id` is missing in the `config.toml`. This means that you will not be able to track the major changes made to the bootstrap configurations.
NOTE: to silence this warning, add `change-id = 136941` at the top of `config.toml`
WARNING: Using a potentially old libstd. This may not behave well.
ERROR: Unable to find the stamp file /build/rustc-1.86.0-src/build/x86_64-unknown-linux-gnu/stage0-std/x86_64-unknown-linux-gnu/release/.libstd-stamp, did you try to keep a nonexistent build stage?
Build completed unsuccessfully in 0:00:25
```

```
% nix-build . -A pkgsCross.riscv64.rustc
these 5 derivations will be built:
  /nix/store/z2009jhvqf5mmb8i4w3017dpz732jnxg-riscv64-unknown-linux-gnu-rustc-1.86.0.drv
  /nix/store/w3xc3zkfizc5w3864532bkl2in7yp89c-riscv64-unknown-linux-gnu-rustc-wrapper-1.86.0.drv
  /nix/store/4awikyqz3jb6gqpmpvm84x42z53bmbbr-riscv64-unknown-linux-gnu-cargo-1.86.0.drv
  /nix/store/ah0pk7s7db5d69883s0ns1d9fkbgkqrd-rustc-riscv64-unknown-linux-gnu-1.86.0.drv
  /nix/store/phh06dkg477yggfnhdrs2bivk314xlf7-rustc-wrapper-1.86.0.drv
cannot build on 'ssh://localhost': error: cannot connect to 'localhost': error: unable to execute 'bash': No such file or directory
building '/nix/store/z2009jhvqf5mmb8i4w3017dpz732jnxg-riscv64-unknown-linux-gnu-rustc-1.86.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/7a7vgg8m8nb28mfq2v49alzlnyl50qyk-rustc-1.86.0-src.tar.gz
source root is rustc-1.86.0-src
setting SOURCE_DATE_EPOCH to timestamp 1743457044 of file "rustc-1.86.0-src/x.py"
unpackPhase completed in 56 seconds
Running phase: patchPhase
applying patch /nix/store/wga3bk2y73parj91qg0mp2ij3frc3379-bootstrap-skip-nostd-docs
patching file src/bootstrap/src/core/build_steps/doc.rs
patching script interpreter paths in src/etc
src/etc/cpu-usage-over-time-plot.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/bash"
src/etc/rust-lldb: interpreter directive changed from "#!/bin/sh" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/sh"
src/etc/rust-gdb: interpreter directive changed from "#!/bin/sh" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/sh"
src/etc/generate-deriving-span-tests.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/mb8ppslyqw72l58hbhn97zx2v2zvczhr-python3-3.12.9/bin/python"
src/etc/indenter: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/mb8ppslyqw72l58hbhn97zx2v2zvczhr-python3-3.12.9/bin/python"
src/etc/rust-gdbgui: interpreter directive changed from "#!/bin/sh" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/sh"
src/etc/generate-keyword-tests.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/mb8ppslyqw72l58hbhn97zx2v2zvczhr-python3-3.12.9/bin/python"
src/etc/dec2flt_table.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mb8ppslyqw72l58hbhn97zx2v2zvczhr-python3-3.12.9/bin/python3"
src/etc/htmldocck.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/mb8ppslyqw72l58hbhn97zx2v2zvczhr-python3-3.12.9/bin/python"
src/etc/pre-push.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/bash"
src/etc/installer/pkg/postinstall: interpreter directive changed from "#!/bin/sh" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/sh"
src/etc/cat-and-grep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/sh"
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/5rkx2slmya83anp81xdb12gbscn96k93-bash-5.2p37/bin/sh"
configure flags: --prefix=/nix/store/8mbs6hxqvpnhdbg577r3j46nhj00fan3-riscv64-unknown-linux-gnu-rustc-1.86.0 --sysconfdir=/nix/store/8mbs6hxqvpnhdbg577r3j46nhj00fan3-riscv64-unknown-linux-gnu-rustc-1.86.0/etc --rel
ease-channel=stable --set=build.rustc=/nix/store/s5cgciki0ac83rkcj765pzhgyj33lmi2-rustc-wrapper-1.86.0/bin/rustc --set=build.cargo=/nix/store/csw5qnkigrwd5r7cmyxp2ip7svcgbs83-cargo-1.86.0/bin/cargo --tools=rustc\,r
ustdoc\,rust-analyzer-proc-macro-srv --enable-rpath --enable-vendor --disable-lld --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-gnu --target=riscv64gc-unknown-linux-gnu --set=target.x86_64-unknown-li
nux-gnu.cc=/nix/store/bbs3vxxbwhy2d7kx3xl0qy94dv4x3nbj-gcc-wrapper-14.2.1.20250322/bin/cc --set=target.x86_64-unknown-linux-gnu.cc=/nix/store/bbs3vxxbwhy2d7kx3xl0qy94dv4x3nbj-gcc-wrapper-14.2.1.20250322/bin/cc --se
t=target.riscv64gc-unknown-linux-gnu.cc=/nix/store/n2b0ryyhr83p6xcxsm8025aklkpwh3dw-riscv64-unknown-linux-gnu-gcc-wrapper-14.2.1.20250322/bin/riscv64-unknown-linux-gnu-cc --set=target.x86_64-unknown-linux-gnu.linke
r=/nix/store/bbs3vxxbwhy2d7kx3xl0qy94dv4x3nbj-gcc-wrapper-14.2.1.20250322/bin/cc --set=target.x86_64-unknown-linux-gnu.linker=/nix/store/bbs3vxxbwhy2d7kx3xl0qy94dv4x3nbj-gcc-wrapper-14.2.1.20250322/bin/cc --set=tar
get.riscv64gc-unknown-linux-gnu.linker=/nix/store/n2b0ryyhr83p6xcxsm8025aklkpwh3dw-riscv64-unknown-linux-gnu-gcc-wrapper-14.2.1.20250322/bin/riscv64-unknown-linux-gnu-cc --set=target.x86_64-unknown-linux-gnu.cxx=/n
ix/store/bbs3vxxbwhy2d7kx3xl0qy94dv4x3nbj-gcc-wrapper-14.2.1.20250322/bin/c++ --set=target.x86_64-unknown-linux-gnu.cxx=/nix/store/bbs3vxxbwhy2d7kx3xl0qy94dv4x3nbj-gcc-wrapper-14.2.1.20250322/bin/c++ --set=target.r
iscv64gc-unknown-linux-gnu.cxx=/nix/store/n2b0ryyhr83p6xcxsm8025aklkpwh3dw-riscv64-unknown-linux-gnu-gcc-wrapper-14.2.1.20250322/bin/riscv64-unknown-linux-gnu-c++ --set=target.x86_64-unknown-linux-gnu.crt-static=fa
lse --set=target.x86_64-unknown-linux-gnu.crt-static=false --set=target.riscv64gc-unknown-linux-gnu.crt-static=false --enable-llvm-link-shared --set=target.x86_64-unknown-linux-gnu.llvm-config=/nix/store/yb0618inrd
sxiczd6hjdp3b5a1fvm6yi-llvm-19.1.7-dev/bin/llvm-config --set=target.x86_64-unknown-linux-gnu.llvm-config=/nix/store/yb0618inrdsxiczd6hjdp3b5a1fvm6yi-llvm-19.1.7-dev/bin/llvm-config --set=target.riscv64gc-unknown-li
nux-gnu.llvm-config=/nix/store/yb0618inrdsxiczd6hjdp3b5a1fvm6yi-llvm-19.1.7-dev/bin/llvm-config --disable-llvm-bitcode-linker --enable-profiler
configure: processing command line
configure:                                                                                                                                                                                           13:58:45 [71/128]
configure: build.configure-args := ['--prefix=/nix/store/8mbs6hxqvpnhdbg577r3j46n ...
configure: install.prefix       := /nix/store/8mbs6hxqvpnhdbg577r3j46nhj00fan3-ri ...
configure: install.sysconfdir   := /nix/store/8mbs6hxqvpnhdbg577r3j46nhj00fan3-ri ...
configure: rust.channel         := stable
configure: build.rustc          := /nix/store/s5cgciki0ac83rkcj765pzhgyj33lmi2-ru ...
configure: build.cargo          := /nix/store/csw5qnkigrwd5r7cmyxp2ip7svcgbs83-ca ...
configure: target.x86_64-unknown-linux-gnu.cc := /nix/store/bbs3vxxbwhy2d7kx3xl0q ...
configure: target.x86_64-unknown-linux-gnu.cc := /nix/store/bbs3vxxbwhy2d7kx3xl0q ...
configure: target.riscv64gc-unknown-linux-gnu.cc := /nix/store/n2b0ryyhr83p6xcxsm ...
configure: target.x86_64-unknown-linux-gnu.linker := /nix/store/bbs3vxxbwhy2d7kx3 ...
configure: target.x86_64-unknown-linux-gnu.linker := /nix/store/bbs3vxxbwhy2d7kx3 ...
configure: target.riscv64gc-unknown-linux-gnu.linker := /nix/store/n2b0ryyhr83p6x ...
configure: target.x86_64-unknown-linux-gnu.cxx := /nix/store/bbs3vxxbwhy2d7kx3xl0 ...
configure: target.x86_64-unknown-linux-gnu.cxx := /nix/store/bbs3vxxbwhy2d7kx3xl0 ...
configure: target.riscv64gc-unknown-linux-gnu.cxx := /nix/store/n2b0ryyhr83p6xcxs ...
configure: target.x86_64-unknown-linux-gnu.crt-static := False
configure: target.x86_64-unknown-linux-gnu.crt-static := False
configure: target.riscv64gc-unknown-linux-gnu.crt-static := False
configure: target.x86_64-unknown-linux-gnu.llvm-config := /nix/store/yb0618inrdsx ...
configure: target.x86_64-unknown-linux-gnu.llvm-config := /nix/store/yb0618inrdsx ...
configure: target.riscv64gc-unknown-linux-gnu.llvm-config := /nix/store/yb0618inr ...
configure: build.tools          := ['rustc', 'rustdoc', 'rust-analyzer-proc-macro ...
configure: rust.rpath           := True
configure: build.vendor         := True
configure: rust.lld             := False
configure: build.build          := x86_64-unknown-linux-gnu
configure: build.host           := ['x86_64-unknown-linux-gnu']
configure: build.target         := ['riscv64gc-unknown-linux-gnu']
configure: llvm.link-shared     := True
configure: rust.llvm-bitcode-linker := False
configure: build.profiler       := True
configure: profile              := dist
configure:
configure: writing `config.toml` in current directory
configure:
configure: run `python /build/rustc-1.86.0-src/x.py --help`
Running phase: buildPhase
Building bootstrap
   Compiling proc-macro2 v1.0.89
   Compiling memchr v2.7.4
   Compiling unicode-ident v1.0.13
   Compiling typenum v1.17.0
   Compiling version_check v0.9.5
   Compiling libc v0.2.167
   Compiling shlex v1.3.0
   Compiling rustix v0.38.40
   Compiling crossbeam-utils v0.8.20
   Compiling serde v1.0.215
   Compiling regex-syntax v0.8.5
   Compiling cfg-if v1.0.0
   Compiling pkg-config v0.3.31
   Compiling bitflags v2.6.0
   Compiling linux-raw-sys v0.4.14
   Compiling clap_lex v0.7.2
   Compiling anstyle v1.0.10
   Compiling heck v0.5.0
   Compiling cc v1.1.22
   Compiling clap_builder v4.5.20
   Compiling log v0.4.22
   Compiling semver v1.0.23
   Compiling same-file v1.0.6
   Compiling generic-array v0.14.7
   Compiling serde_json v1.0.132
   Compiling walkdir v2.5.0
   Compiling itoa v1.0.11
   Compiling aho-corasick v1.1.3
   Compiling ryu v1.0.18
   Compiling cpufeatures v0.2.15
   Compiling bootstrap v0.0.0 (/build/rustc-1.86.0-src/src/bootstrap)
   Compiling object v0.36.5
   Compiling home v0.5.9
   Compiling termcolor v1.4.1
   Compiling crossbeam-epoch v0.9.18
   Compiling cmake v0.1.48
   Compiling quote v1.0.37
   Compiling crossbeam-deque v0.8.5
   Compiling lzma-sys v0.1.20
   Compiling syn v2.0.87
   Compiling filetime v0.2.25
   Compiling regex-automata v0.4.9
   Compiling xz2 v0.1.7
   Compiling block-buffer v0.10.4
   Compiling crypto-common v0.1.6
   Compiling digest v0.10.7
   Compiling sha2 v0.10.8
   Compiling xattr v1.3.1
   Compiling fd-lock v4.0.2
   Compiling tar v0.4.43
   Compiling toml v0.5.11
   Compiling clap_derive v4.5.18
   Compiling serde_derive v1.0.215
   Compiling bstr v1.10.0
   Compiling globset v0.4.15
   Compiling opener v0.5.2
   Compiling ignore v0.4.23
   Compiling clap v4.5.20
   Compiling clap_complete v4.5.37
   Compiling build_helper v0.1.0 (/build/rustc-1.86.0-src/src/build_helper)
    Finished `dev` profile [unoptimized] target(s) in 23.97s
WARNING: The `change-id` is missing in the `config.toml`. This means that you will not be able to track the major changes made to the bootstrap configurations.
NOTE: to silence this warning, add `change-id = 136941` at the top of `config.toml`
WARNING: Using a potentially old libstd. This may not behave well.
ERROR: Unable to find the stamp file /build/rustc-1.86.0-src/build/x86_64-unknown-linux-gnu/stage0-std/x86_64-unknown-linux-gnu/release/.libstd-stamp, did you try to keep a nonexistent build stage?
Build completed unsuccessfully in 0:00:24
```

rustc builds fine after reverting f05e28d80d2f7c160d385719f63674c5199890d9
