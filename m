From: "zionts" <zionts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs: cross-compiling from Mac ARM to Mac ARM fails
Date: Wed, 25 Jun 2025 20:31:21 +0000
Message-ID: <420029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420029
X-GitHub-Login: zionts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Compiling the native toolchain toolchain fails.

### Steps to reproduce

Repro flake at https://github.com/zionts/nixrepro
Trying to load the dev shell, eg through `direnv`, fails with:

```
error: builder for '/nix/store/s9fc851jnq1rvh0j5fbgx30iqbjjg0nx-atf-aarch64-apple-darwin-0.23.drv' failed with exit code 1;
       last 25 log lines:
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wall... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wcast-qual... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wextra... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wpointer-arith... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wredundant-decls... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wreturn-type... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wshadow... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wsign-compare... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wswitch... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wwrite-strings... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -DNDEBUG... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wabi... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wctor-dtor-privacy... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wno-deprecated... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wno-non-template-friend... no
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wno-pmf-conversions... no
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wnon-virtual-dtor... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Woverloaded-virtual... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wreorder... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wsign-promo... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wsynth... yes
       > checking whether vsnprintf is in std... no
       > checking whether getopt allows a + sign for POSIX behavior... configure: error: in '/private/tmp/nix-build-atf-aarch64-apple-darwin-0.23.drv-1/source':
       > configure: error: cannot run test program while cross compiling
       > See 'config.log' for more details
       For full logs, run:
         nix log /nix/store/s9fc851jnq1rvh0j5fbgx30iqbjjg0nx-atf-aarch64-apple-darwin-0.23.drv
error: 1 dependencies of derivation '/nix/store/i3x3i97b8ly1cfhjiz38hc4xsdw0418m-libiconv-aarch64-apple-darwin-109.drv' failed to build
```

### Expected behaviour

A dev shell opens with git available.

### Screenshots

_No response_

### Relevant log output

```console
> nix log /nix/store/s9fc851jnq1rvh0j5fbgx30iqbjjg0nx-atf-aarch64-apple-darwin-0.23.drv
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dq35kf4dcz0mywlgx2cw4df76bh62d8x-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'admin'.
libtoolize: copying file 'admin/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/ya954fbyialirl4dbxqwmyl4sf9k6rzb-autoconf-2.72/bin/autoconf --force
autoreconf: running: /nix/store/ya954fbyialirl4dbxqwmyl4sf9k6rzb-autoconf-2.72/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:49: installing 'admin/ar-lib'
configure.ac:45: installing 'admin/compile'
configure.ac:44: installing 'admin/config.guess'
configure.ac:44: installing 'admin/config.sub'
configure.ac:47: installing 'admin/install-sh'
configure.ac:47: installing 'admin/missing'
Makefile.am: installing 'admin/depcomp'
autoreconf: 'admin/install-sh' is updated
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./admin/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./admin/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./admin/ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/wa6vcc2q3rxq9g6rwggishfk4mzbc0hw-atf-aarch64-apple-darwin-0.23 --build=arm64-apple-darwin --host=aarch64-apple-darwin
checking build system type... aarch64-apple-darwin
checking host system type... aarch64-apple-darwin
checking target system type... aarch64-apple-darwin
checking for aarch64-apple-darwin-gcc... aarch64-apple-darwin-clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether aarch64-apple-darwin-clang accepts -g... yes
checking for aarch64-apple-darwin-clang option to enable C11 features... none needed
checking whether aarch64-apple-darwin-clang understands -c and -o together... yes
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for wchar.h... yes
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking whether _XOPEN_SOURCE should be defined... no
checking for a BSD-compatible install... /nix/store/fdir3wv0dvnlb9sps0yyn9w1nk3fxwq6-coreutils-9.7/bin/install -c
checking whether build environment is sane... yes
checking for aarch64-apple-darwin-strip... aarch64-apple-darwin-strip
checking for a race-free mkdir -p... /nix/store/fdir3wv0dvnlb9sps0yyn9w1nk3fxwq6-coreutils-9.7/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports the include directive... yes (GNU style)
checking whether make supports nested variables... yes
checking dependency style of aarch64-apple-darwin-clang... none
checking for aarch64-apple-darwin-ar... aarch64-apple-darwin-ar
checking the archiver (aarch64-apple-darwin-ar) interface... ar
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/3p81h24g11jfcdd7ifql71lr5mjag102-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/6rdq4hg48bmqy7d8da38niai5ngg1x1s-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/6rdq4hg48bmqy7d8da38niai5ngg1x1s-gnugrep-3.11/bin/grep -E
checking for fgrep... /nix/store/6rdq4hg48bmqy7d8da38niai5ngg1x1s-gnugrep-3.11/bin/grep -F
checking for ld used by aarch64-apple-darwin-clang... aarch64-apple-darwin-ld
checking if the linker (aarch64-apple-darwin-ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... aarch64-apple-darwin-nm
checking the name lister (aarch64-apple-darwin-nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 786432
checking how to convert aarch64-apple-darwin file names to aarch64-apple-darwin format... func_convert_file_noop
checking how to convert aarch64-apple-darwin file names to toolchain format... func_convert_file_noop
checking for aarch64-apple-darwin-ld option to reload object files... -r
checking for file... file
checking for aarch64-apple-darwin-objdump... aarch64-apple-darwin-objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for aarch64-apple-darwin-dlltool... no
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for aarch64-apple-darwin-ranlib... aarch64-apple-darwin-ranlib
checking for aarch64-apple-darwin-ar... (cached) aarch64-apple-darwin-ar
checking for archiver @FILE support... @
checking for aarch64-apple-darwin-strip... (cached) aarch64-apple-darwin-strip
checking command to parse aarch64-apple-darwin-nm output from aarch64-apple-darwin-clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/fdir3wv0dvnlb9sps0yyn9w1nk3fxwq6-coreutils-9.7/bin/dd
checking how to truncate binary pipes... /nix/store/fdir3wv0dvnlb9sps0yyn9w1nk3fxwq6-coreutils-9.7/bin/dd bs=4096 count=1
checking for aarch64-apple-darwin-mt... no
checking for mt... no
checking if : is a manifest tool... no
checking for aarch64-apple-darwin-dsymutil... aarch64-apple-darwin-dsymutil
checking for aarch64-apple-darwin-nmedit... no
checking for nmedit... no
checking for aarch64-apple-darwin-lipo... aarch64-apple-darwin-lipo
checking for aarch64-apple-darwin-otool... aarch64-apple-darwin-otool
checking for aarch64-apple-darwin-otool64... no
checking for otool64... no
checking for -single_module linker flag... yes
checking for -no_fixup_chains linker flag... yes
checking for -exported_symbols_list linker flag... yes
checking for -force_load linker flag... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if aarch64-apple-darwin-clang supports -fno-rtti -fno-exceptions... yes
checking for aarch64-apple-darwin-clang option to produce PIC... -fno-common -DPIC
checking if aarch64-apple-darwin-clang PIC flag -fno-common -DPIC works... yes
checking if aarch64-apple-darwin-clang static flag -static works... no
checking if aarch64-apple-darwin-clang supports -c -o file.o... yes
checking if aarch64-apple-darwin-clang supports -c -o file.o... (cached) yes
checking whether the aarch64-apple-darwin-clang linker (aarch64-apple-darwin-ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for aarch64-apple-darwin-gcc... (cached) aarch64-apple-darwin-clang
checking whether the compiler supports GNU C... (cached) yes
checking whether aarch64-apple-darwin-clang accepts -g... (cached) yes
checking for aarch64-apple-darwin-clang option to enable C11 features... (cached) none needed
checking whether aarch64-apple-darwin-clang understands -c and -o together... (cached) yes
checking how to run the C preprocessor... aarch64-apple-darwin-clang -E
checking whether the compiler supports GNU C++... yes
checking whether aarch64-apple-darwin-clang++ accepts -g... yes
checking for aarch64-apple-darwin-clang++ option to enable C++11 features... none needed
checking dependency style of aarch64-apple-darwin-clang++... none
checking how to run the C++ preprocessor... aarch64-apple-darwin-clang++ -E
checking for ld used by aarch64-apple-darwin-clang++... aarch64-apple-darwin-ld
checking if the linker (aarch64-apple-darwin-ld) is GNU ld... no
checking whether the aarch64-apple-darwin-clang++ linker (aarch64-apple-darwin-ld) supports shared libraries... yes
checking for aarch64-apple-darwin-clang++ option to produce PIC... -fno-common -DPIC
checking if aarch64-apple-darwin-clang++ PIC flag -fno-common -DPIC works... yes
checking if aarch64-apple-darwin-clang++ static flag -static works... no
checking if aarch64-apple-darwin-clang++ supports -c -o file.o... yes
checking if aarch64-apple-darwin-clang++ supports -c -o file.o... (cached) yes
checking whether the aarch64-apple-darwin-clang++ linker (aarch64-apple-darwin-ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin dyld
checking how to hardcode library paths into programs... immediate
checking how to run the C preprocessor... aarch64-apple-darwin-clang -E
checking whether aarch64-apple-darwin-clang++ supports C++14 features with -std=c++14... yes
checking whether aarch64-apple-darwin-clang supports -Werror... yes
checking whether aarch64-apple-darwin-clang supports -D_FORTIFY_SOURCE=2... yes
checking whether aarch64-apple-darwin-clang supports -Wall... yes
checking whether aarch64-apple-darwin-clang supports -Wcast-qual... yes
checking whether aarch64-apple-darwin-clang supports -Wextra... yes
checking whether aarch64-apple-darwin-clang supports -Wpointer-arith... yes
checking whether aarch64-apple-darwin-clang supports -Wredundant-decls... yes
checking whether aarch64-apple-darwin-clang supports -Wreturn-type... yes
checking whether aarch64-apple-darwin-clang supports -Wshadow... yes
checking whether aarch64-apple-darwin-clang supports -Wsign-compare... yes
checking whether aarch64-apple-darwin-clang supports -Wswitch... yes
checking whether aarch64-apple-darwin-clang supports -Wwrite-strings... yes
checking whether aarch64-apple-darwin-clang supports -DNDEBUG... yes
checking whether aarch64-apple-darwin-clang supports -Wmissing-prototypes... yes
checking whether aarch64-apple-darwin-clang supports -Wno-traditional... no
checking whether aarch64-apple-darwin-clang supports -Wstrict-prototypes... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Werror... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -D_FORTIFY_SOURCE=2... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wall... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wcast-qual... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wextra... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wpointer-arith... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wredundant-decls... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wreturn-type... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wshadow... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wsign-compare... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wswitch... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wwrite-strings... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -DNDEBUG... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wabi... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wctor-dtor-privacy... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wno-deprecated... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wno-non-template-friend... no
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wno-pmf-conversions... no
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wnon-virtual-dtor... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Woverloaded-virtual... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wreorder... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wsign-promo... yes
checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wsynth... yes
checking whether vsnprintf is in std... no
checking whether getopt allows a + sign for POSIX behavior... configure: error: in '/private/tmp/nix-build-atf-aarch64-apple-darwin-0.23.drv-1/source':
configure: error: cannot run test program while cross compiling
See 'config.log' for more details
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.3.1) 2.28.1`
 - nixpkgs: `/nix/store/k6987jxyszl0ii13inj67pim1j4rbcaz-source`


### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420029
