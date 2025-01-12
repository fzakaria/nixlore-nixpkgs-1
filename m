From: "jjanzenn" <jjanzenn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: asymptote on Darwin
Date: Sun, 12 Jan 2025 03:39:11 +0000
Message-ID: <373106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373106
X-GitHub-Login: jjanzenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps to reproduce

Steps to reproduce the behavior:

1. build *asymptote*

## Build log

Build Log
```
building the system configuration...
error: builder for '/nix/store/1z0jaqa4brw5s01mjqdwq2jq3v7v39c4-asymptote-2.92.drv' failed with exit code 1;
       last 25 log lines:
       > checking for inline... inline
       > checking for vfork.h... no
       > checking for fork... yes
       > checking for vfork... yes
       > checking for working fork... yes
       > checking for working vfork... (cached) yes
       > checking for dup2... yes
       > checking for floor... yes
       > checking for memset... yes
       > checking for strchr... yes
       > checking for tgamma... yes
       > checking for lgamma... yes
       > checking for memrchr... no
       > checking for popcount... no
       > checking for strftime... yes
       > checking for error_at_line... no
       > checking for declarations of fseeko and ftello... yes
       > checking for strptime... yes
       > checking for strnlen... yes
       > configure: creating ./config.status
       > config.status: creating Makefile
       > config.status: creating doc/Makefile
       > config.status: creating doc/png/Makefile
       > config.status: creating config.h
       > substituteStream() in derivation asymptote-2.92: ERROR: pattern glew.o\ -lGLX doesn't match anything in file 'Makefile'
       For full logs, run 'nix log /nix/store/1z0jaqa4brw5s01mjqdwq2jq3v7v39c4-asymptote-2.92.drv'.
error: 1 dependencies of derivation '/nix/store/gzj7ifkgzrv9wfrphgjdipylws2raybc-asymptote-2.92.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b9m3pbsamfp73ahjff3mzqfrqswqk6q1-texlive-2024-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q4dixssvjapmlygm44byh46niq25wrdl-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fnw9phd804jzyi5b0qpvz4a9d07s2si4-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j9s71zpiwx07bmmfwgl3b9j05xvrymjv-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4v0829snfr576iprgrr0n08k3pm2wmr0-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9j0d014nhl1nj18yhw5rxf8dxz9bsjxi-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/05j3krh8qw44pmhfh27bpg11msrfrssp-activation-jjanzen.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dpv6nlsmq10gb7jzp69pbwxwjvwcvlxp-darwin-system-25.05.20250109.32af361+darwin5.6ace2f2.drv' failed to build
```
Output of `nix log /nix/store/1z0jaqa4brw5s01mjqdwq2jq3v7v39c4-asymptote-2.92.drv`
```
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/jrizryrxgvdhjcr9q948zgb9c9asnpi3-asymptote-2.92.src.tgz
source root is asymptote-2.92
setting SOURCE_DATE_EPOCH to timestamp 1728325656 of file asymptote-2.92/asy.list
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/7iq63vpgry5kwrsnid9wvm2bdpcdi72k-autoconf-2.72/bin/autoconf --force
autoreconf: running: /nix/store/7iq63vpgry5kwrsnid9wvm2bdpcdi72k-autoconf-2.72/bin/autoheader --force
autoreconf: configure.ac: not using Automake
autoreconf: './config.sub' is updated
autoreconf: './config.guess' is updated
autoreconf: './install-sh' is updated
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/sh"
configure flags: --disable-static --prefix=/nix/store/m286z437dv2cvmrghd2fbwrqplav3r7f-asymptote-2.92 --bindir=/nix/store/m286z437dv2cvmrghd2fbwrqplav3r7f-asymptote-2.92/bin --sbindir=/nix/store/m286z437dv2cvmrghd2fbwrqplav3r7f-asymptote-2.92/sbin --includedir=/nix/store/m286z437dv2cvmrghd2fbwrqplav3r7f-asymptote-2.92/include --oldincludedir=/nix/store/m286z437dv2cvmrghd2fbwrqplav3r7f-asymptote-2.92/include --mandir=/nix/store/d78bawwq9nxdkaxd2qkfa2x76867cqw3-asymptote-2.92-man/share/man --infodir=/nix/store/2sd81pix0d3fh332yvxdpp82fj4jkqav-asymptote-2.92-info/share/info --docdir=/nix/store/b1kqnh4xr1crk7m66i1wii797sd369hk-asymptote-2.92-doc/share/doc/asymptote --libdir=/nix/store/m286z437dv2cvmrghd2fbwrqplav3r7f-asymptote-2.92/lib --libexecdir=/nix/store/m286z437dv2cvmrghd2fbwrqplav3r7f-asymptote-2.92/libexec --localedir=/nix/store/m286z437dv2cvmrghd2fbwrqplav3r7f-asymptote-2.92/share/locale --enable-gc=system --enable-xdr=no
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C11 features... none needed
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking whether byte ordering is bigendian... no
checking build system type... aarch64-apple-darwin24.2.0
checking host system type... aarch64-apple-darwin24.2.0
Compiling with -std=c++14
checking for kpsewhich... no
checking for /nix/store/m286z437dv2cvmrghd2fbwrqplav3r7f-asymptote-2.92/share/texmf/tex/latex/base/latex.ltx... no
checking for /usr/share/texmf/tex/latex/base/latex.ltx... no
checking for kpsewhich... no
checking for texi2dvi... texi2dvi
configure: Using /usr/share/texmf/tex/latex/asymptote for LaTeX style file
configure: Using /nix/store/m286z437dv2cvmrghd2fbwrqplav3r7f-asymptote-2.92/share/texmf/tex/context/third/asymptote for ConTeXT style file
checking whether the compiler supports GNU C++... yes
checking whether clang++ accepts -g... yes
checking for clang++ option to enable C++11 features... none needed
checking for flex... flex
checking for lex output file root... lex.yy
checking for lex library... none needed
checking whether yytext is a pointer... yes
checking whether the compiler supports GNU C++... (cached) yes
checking whether clang++ accepts -g... (cached) yes
checking for clang++ option to enable C++11 features... (cached) none needed
checking for a BSD-compatible install... /nix/store/p9m0bsw49c5m6wnm3m4fs97yx5rxcmfj-coreutils-9.5/bin/install -c
checking for gcc... (cached) clang
checking whether the compiler supports GNU C... (cached) yes
checking whether clang accepts -g... (cached) yes
checking for clang option to enable C11 features... (cached) none needed
checking whether make sets $(MAKE)... yes
checking for bison... yes
checking for flex... yes
checking for tr1/unordered_map... no
checking for unordered_map... yes
checking for gc-8.2.4.tar.gz... yes
checking for gc.h... yes
checking for GC_malloc in -lgc... yes
configure: enabling system Boehm Garbage Collector
checking for getopt_long_only... yes
checking for deflate in -lz... yes
checking whether pthreads work with -pthread... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking if more special flags are required for pthreads... -D_THREAD_SAFE
checking for PTHREAD_PRIO_INHERIT... yes
checking for stackoverflow_install_handler in -lsigsegv... yes
checking for sched_yield in -lrt... no
checking for opendir in -lboost_filesystem... yes
checking for pthread_attr_getdetachstate in -lboost_thread... yes
checking for history_list in -lreadline... yes
checking for tgetent in -ltinfo... yes
checking for ncurses/curses.h... yes
checking for setupterm in -lncurses... yes
checking for curl/curl.h... yes
checking for curl_easy_init in -lcurl... yes
checking for fftw3.h... yes
checking for fftw_execute in -lfftw3... yes
checking for Eigen/Dense... yes
checking for sys/wait.h that is POSIX.1 compatible... yes
checking for fenv.h... yes
checking for stddef.h... yes
checking for libintl.h... yes
checking for fpu_control.h... no
checking for feenableexcept... no
checking for gsl/gsl_sf.h... yes
checking for gsl_sf_debye_6 in -lgsl... yes
checking for glm/glm.hpp... yes
checking for ncurses/curses.h... (cached) yes
checking for GC_throw_bad_alloc in -lgccpp... no
checking for OpenGL/gl.h... yes
checking for GLUT/glut.h... yes
checking for pid_t... yes
checking for size_t... yes
checking for ptrdiff_t... yes
checking for long long... yes
checking for long... yes
checking for an ANSI C-conforming const... yes
checking for inline... inline
checking for vfork.h... no
checking for fork... yes
checking for vfork... yes
checking for working fork... yes
checking for working vfork... (cached) yes
checking for dup2... yes
checking for floor... yes
checking for memset... yes
checking for strchr... yes
checking for tgamma... yes
checking for lgamma... yes
checking for memrchr... no
checking for popcount... no
checking for strftime... yes
checking for error_at_line... no
checking for declarations of fseeko and ftello... yes
checking for strptime... yes
checking for strnlen... yes
configure: creating ./config.status
config.status: creating Makefile
config.status: creating doc/Makefile
config.status: creating doc/png/Makefile
config.status: creating config.h
substituteStream() in derivation asymptote-2.92: ERROR: pattern glew.o\ -lGLX doesn't match anything in file 'Makefile'
```
## Additional context

This issue occurred on a macOS system using home manager.

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/4f89j4iigh91vkl9bf4pzd6kd305544q-source`

## Notify maintainers

[@7c6f434c](https://github.com/7c6f434c)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373106
