From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: 120.0 -> 121.3
Date: Wed, 14 Feb 2024 17:28:29 +0000
Message-ID: <287726.r1880871713@nixpkgs.nixlore.dev>
In-Reply-To: <287726@nixpkgs.nixlore.dev>
References: <287726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287726#pullrequestreview-1880871713
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have problems building the *wayland* dependency:
```
building '/nix/store/vz2l9s6i01afyk34ya916bj3a95xs6fg-wayland-1.22.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/iwg7f4kv2pfalirkp2aa74jzbhqg3fim-wayland-1.22.0.tar.xz
source root is wayland-1.22.0
setting SOURCE_DATE_EPOCH to timestamp 1680595111 of file wayland-1.22.0/wayland-scanner.mk
Running phase: patchPhase
applying patch /nix/store/3hzvdj9v9j4m82lx9l8wc5vbd7241b5w-darwin.patch
patching file meson.build
patching file src/event-loop.c
patching file src/wayland-os.c
patching script interpreter paths in doc/doxygen/gen-doxygen.py
doc/doxygen/gen-doxygen.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/y027d3bvlaizbri04c1bzh28hqd6lj01-python3-3.11.7/bin/python3"
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/rha07ngxhyrnx9jpw587jdd09vjsn7rd-wayland-1.22.0 --libdir=/nix/store/rha07ngxhyrnx9jpw587jdd09vjsn7rd-wayland-1.22.0/lib --libexecdir=/nix/store/rha07ngxhyrnx9jpw587jdd09vjsn7rd-wayland-1.22.0/libexec --bindir=/nix/store/hlq28h994asflflwsscijvxr471e
The Meson build system
Version: 1.3.1
Source dir: /build/wayland-1.22.0
Build dir: /build/wayland-1.22.0/build
Build type: native build
Project name: wayland
Project version: 1.22.0
C compiler for the host machine: gcc (gcc 13.2.0 "gcc (GCC) 13.2.0")
C linker for the host machine: gcc ld.bfd 2.40
Host machine cpu family: x86_64
Host machine cpu: x86_64
Compiler for C supports arguments -Wno-unused-parameter: YES
Compiler for C supports arguments -Wstrict-prototypes: YES
Compiler for C supports arguments -Wmissing-prototypes: YES
Compiler for C supports arguments -fvisibility=hidden: YES
Has header "sys/prctl.h" : YES
Has header "sys/procctl.h" : NO
Has header "sys/ucred.h" : NO
Checking for function "accept4" : YES
Checking for function "mkostemp" : YES
Checking for function "posix_fallocate" : YES
Checking for function "prctl" : YES
Checking for function "memfd_create" : YES
Checking for function "mremap" : YES
Checking for function "strndup" : YES
Checking whether type "struct xucred" has member "cr_pid" : NO
Found pkg-config: YES (/nix/store/knxv5h4hsh86c649rabd6dqfd97kwp5d-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libffi found: YES 3.4.4
Header "sys/signalfd.h" has symbol "SFD_CLOEXEC" : YES
Header "sys/timerfd.h" has symbol "TFD_CLOEXEC" : YES
Header "time.h" has symbol "CLOCK_MONOTONIC" : YES
Checking for function "clock_gettime" : NO
Library rt found: YES
Checking for function "clock_gettime" with dependency -lrt: YES
Configuring config.h using configuration
Configuring wayland-version.h using configuration
Run-time dependency expat found: YES 2.5.0
Run-time dependency libxml-2.0 found: YES 2.12.4
Program embed.py found: YES (/nix/store/y027d3bvlaizbri04c1bzh28hqd6lj01-python3-3.11.7/bin/python3.11 /build/wayland-1.22.0/src/embed.py)
Library m found: YES
Run-time dependency threads found: YES
Program nm found: YES
Program wayland-egl-symbols-check found: YES (/build/wayland-1.22.0/egl/wayland-egl-symbols-check)
Library dl found: YES
Dependency threads found: YES unknown (cached)
Dependency threads found: YES unknown (cached)
Library dl found: YES
C++ compiler for the host machine: g++ (gcc 13.2.0 "g++ (GCC) 13.2.0")
C++ linker for the host machine: g++ ld.bfd 2.40
Program sed found: YES (/nix/store/vd92lhcxs39hbdnzj8ycak5wvj466s3l-gnused-4.9/bin/sed)
Program scanner-test.sh found: YES (/build/wayland-1.22.0/tests/scanner-test.sh)
Program dot found: YES (/nix/store/zxmd4b0cc7h2j1n2cspx131c52l13r61-graphviz-9.0.0/bin/dot)
Program doxygen found: YES (/nix/store/1d2j9h71pazcsgydm4dgcmhr7r4ppp5v-doxygen-1.10.0/bin/doxygen)
Program xsltproc found: YES (/nix/store/06zarai2x83333jxbf1jlfhmzqnd1bym-libxslt-1.1.39-bin/bin/xsltproc)
Program xmlto found: YES (/nix/store/9l55p07y9hnfw3jx1hc4y7hw91s42k2h-xmlto-0.0.28/bin/xmlto)
Message: doxygen: 1.10.0 (GIT-NOTFOUND)
Message: dot: dot - graphviz version 9.0.0 (0)
Configuring wayland.doxygen using configuration
Program gen-doxygen.py found: YES (/build/wayland-1.22.0/doc/doxygen/gen-doxygen.py)
Build targets in project: 60
NOTICE: Future-deprecated features used:
 * 0.62.0: {'pkgconfig.generate variable for builtin directories'}
 * 0.64.0: {'copy arg in configure_file'}

wayland 1.22.0

  User defined options
    auto_features: enabled
    bindir       : /nix/store/hlq28h994asflflwsscijvxr4718g7dy-wayland-1.22.0-bin/bin
    buildtype    : plain
    includedir   : /nix/store/mkkfv68ny7b8vcsi1ln8jr1havsgibm5-wayland-1.22.0-dev/include
    infodir      : /nix/store/hlq28h994asflflwsscijvxr4718g7dy-wayland-1.22.0-bin/share/info
    libdir       : /nix/store/rha07ngxhyrnx9jpw587jdd09vjsn7rd-wayland-1.22.0/lib
    libexecdir   : /nix/store/rha07ngxhyrnx9jpw587jdd09vjsn7rd-wayland-1.22.0/libexec
    localedir    : /nix/store/rha07ngxhyrnx9jpw587jdd09vjsn7rd-wayland-1.22.0/share/locale
    mandir       : /nix/store/4h8gg50nm765497zq8jl9c8a1k33xjr0-wayland-1.22.0-man/share/man
    prefix       : /nix/store/rha07ngxhyrnx9jpw587jdd09vjsn7rd-wayland-1.22.0
    sbindir      : /nix/store/hlq28h994asflflwsscijvxr4718g7dy-wayland-1.22.0-bin/sbin
    wrap_mode    : nodownload
    documentation: true
    libraries    : true
    tests        : true

Found ninja-1.11.1 at /nix/store/0xns1gyza3sm938pc7klvzrjk5iqam9l-ninja-1.11.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j16
[1/107] Generating doc/doxygen/xml/wayland-architecture.map with a custom command
FAILED: doc/doxygen/xml/wayland-architecture.map
/nix/store/zxmd4b0cc7h2j1n2cspx131c52l13r61-graphviz-9.0.0/bin/dot -Tcmapx_np -odoc/doxygen/xml/wayland-architecture.map ../doc/doxygen/dot/wayland-architecture.gv
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Warning: no value for width of non-ASCII character 226. Falling back to width of space character
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
[2/107] Generating doc/doxygen/xml/x-architecture.map with a custom command
FAILED: doc/doxygen/xml/x-architecture.map
/nix/store/zxmd4b0cc7h2j1n2cspx131c52l13r61-graphviz-9.0.0/bin/dot -Tcmapx_np -odoc/doxygen/xml/x-architecture.map ../doc/doxygen/dot/x-architecture.gv
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Warning: no value for width of non-ASCII character 226. Falling back to width of space character
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
[3/107] Generating doc/doxygen/xml/wayland-architecture.png with a custom command
FAILED: doc/doxygen/xml/wayland-architecture.png
/nix/store/zxmd4b0cc7h2j1n2cspx131c52l13r61-graphviz-9.0.0/bin/dot -Tpng -odoc/doxygen/xml/wayland-architecture.png ../doc/doxygen/dot/wayland-architecture.gv
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Warning: no value for width of non-ASCII character 226. Falling back to width of space character
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
[4/107] Generating doc/doxygen/xml/x-architecture.png with a custom command
FAILED: doc/doxygen/xml/x-architecture.png
/nix/store/zxmd4b0cc7h2j1n2cspx131c52l13r61-graphviz-9.0.0/bin/dot -Tpng -odoc/doxygen/xml/x-architecture.png ../doc/doxygen/dot/x-architecture.gv
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Warning: no value for width of non-ASCII character 226. Falling back to width of space character
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
Error: Could not find/open font
[5/107] Compiling C object egl/wayland-egl-abi-check.p/wayland-egl-abi-check.c.o
[6/107] Compiling C object tests/exec-fd-leak-checker.p/exec-fd-leak-checker.c.o
[7/107] Compiling C object tests/fixed-benchmark.p/fixed-benchmark.c.o
[8/107] Compiling C object tests/fixed-test.p/fixed-test.c.o
[9/107] Compiling C object tests/array-test.p/array-test.c.o
[10/107] Generating src/wayland.dtd.h with a custom command (wrapped by meson to capture output)
[11/107] Compiling C object src/libwayland-private.a.p/wayland-os.c.o
[12/107] Compiling C object tests/map-test.p/map-test.c.o
[13/107] Compiling C object tests/list-test.p/list-test.c.o
[14/107] Compiling C object src/libwayland-util.a.p/wayland-util.c.o
[15/107] Compiling C object tests/os-wrappers-test.p/os-wrappers-test.c.o
[16/107] Compiling C object src/libwayland-private.a.p/connection.c.o
ninja: build stopped: subcommand failed.
```
