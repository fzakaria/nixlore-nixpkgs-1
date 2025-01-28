From: "mrfluffy-dev" <mrfluffy-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libdbusmenu-gtk2: Build error Pango.PC appears to be empty
Date: Tue, 28 Jan 2025 19:23:00 +0000
Message-ID: <377615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377615
X-GitHub-Login: mrfluffy-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When Updating the system on anything before a1ce6759c2563bd7372a9d3d52fd713748f08f2d It seems to build fine.

but anything after that when it builds libdbusmenu-gtk2 (I have no idea what that is a dependency of
error: builder for '/nix/store/812vv7pb781jgm0453qnrbkpaqfi22m0-libdbusmenu-gtk2-16.04.0.drv' failed with exit code 1;
       last 25 log lines:
       > checking for gtk-doc... no
       > configure: WARNING:
       >   You will not be able to create source packages with 'make dist'
       >   because gtk-doc >= 1.14 is not found.
       > checking for gtkdoc-check... no
       > checking for gtkdoc-check... no
       > checking for gtkdoc-rebase... no
       > checking for gtkdoc-mkpdf... no
       > checking whether to build gtk-doc documentation... no
       > checking for GTKDOC_DEPS... yes
       > checking for DBUSMENUGLIB... yes
       > checking for DBUSMENUGTK... no
       > configure: error: Package requirements (gtk+-2.0 >= 2.16
       >                                          atk
       >                                          glib-2.0 >= 2.35.4) were not met:
       >
       > Package file '/nix/store/jjy8ayg5g5jcfxr7h2s74pbyh58v8f2b-pango-1.55.5-dev/lib/pkgconfig/pango.pc' appears to be empty
       > Package 'pango' has no Name: field
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables DBUSMENUGTK_CFLAGS
       > and DBUSMENUGTK_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/812vv7pb781jgm0453qnrbkpaqfi22m0-libdbusmenu-gtk2-16.04.0.drv'.



I decided to say the problem is libdbusmenu-gtk2 seeing as its the one not building but it can also be pango for all I know.

### Steps to reproduce

1. nix flake update (or however you update your nixpkgs)
2. `sudo nixos-rebuild boot --flake .`
3. wait an unholy long time for download 
4. get compile error

Little bonus (how to not have it give you a build error)
1. `nix flake lock --override-input nixpkgs github:NixOS/nixpkgs/d6d1d5d88b6e06b6fee9763fe3fe719c81ae0ed5` (any hash before a1ce6759c2563bd7372a9d3d52fd713748f08f2d is fine )
2. `sudo nixos-rebuild boot --flake .`
3. wait an unholy long time for download
4. no compile error 

### Expected behaviour

system update and not have libdbusmenu-gtk2 not compile.

### Screenshots

_No response_

### Relevant log output

console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/5qjbnkg43asnlyv6wbpbh6q5wrwz0613-libdbusmenu-16.04.0.tar.gz
source root is libdbusmenu-16.04.0
setting SOURCE_DATE_EPOCH to timestamp 1456599637 of file "libdbusmenu-16.04.0/ChangeLog"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/75ws6zwrvdn8l3a3cnf7rqp22vigmdkw-requires-glib.patch
patching file libdbusmenu-glib/dbusmenu-glib-0.4.pc.in
substituteStream() in derivation libdbusmenu-gtk2-16.04.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'configure')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/y4hapcmnh95ipr7y2whv4gzxq2gfpkm4-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/77wndsblhzj6k2a32jv0zz5gc7mab7jw-libdbusmenu-gtk2-16.04.0 CFLAGS=-Wno-error --sysconfdir=/etc --localstatedir=/var --with-gtk=2 --disable-scrollkeeper
configure: WARNING: unrecognized options: --disable-scrollkeeper
checking for a BSD-compatible install... /nix/store/l7s14r7vymnx8pw2gyqch1k2bpgx04p2-coreutils-9.5/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/l7s14r7vymnx8pw2gyqch1k2bpgx04p2-coreutils-9.5/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether NLS is requested... yes
checking for intltool >= 0.35.0... 0.51.0 found
checking for intltool-update... /nix/store/98x5nws50lhg2l7dhid9ragdwd4ixq6a-intltool-0.51.0/bin/intltool-update
checking for intltool-merge... /nix/store/98x5nws50lhg2l7dhid9ragdwd4ixq6a-intltool-0.51.0/bin/intltool-merge
checking for intltool-extract... /nix/store/98x5nws50lhg2l7dhid9ragdwd4ixq6a-intltool-0.51.0/bin/intltool-extract
checking for xgettext... /nix/store/hqzam5kxqwmnkmz7g4r4ab7g6qm9ara8-gettext-0.22.5/bin/xgettext
checking for msgmerge... /nix/store/hqzam5kxqwmnkmz7g4r4ab7g6qm9ara8-gettext-0.22.5/bin/msgmerge
checking for msgfmt... /nix/store/hqzam5kxqwmnkmz7g4r4ab7g6qm9ara8-gettext-0.22.5/bin/msgfmt
checking for gmsgfmt... /nix/store/hqzam5kxqwmnkmz7g4r4ab7g6qm9ara8-gettext-0.22.5/bin/msgfmt
checking for perl... /nix/store/qjcvnh75vcjdxssiswdygy9p50vvp8si-perl-5.40.0/bin/perl
checking for perl >= 5.8.1... 5.40.0
checking for XML::Parser... ok
checking for style of include used by make... GNU
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking whether gcc understands -c and -o together... yes
checking dependency style of gcc... none
checking for library containing strerror... none required
checking for gcc... (cached) gcc
checking whether we are using the GNU C compiler... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to accept ISO C89... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking dependency style of gcc... (cached) none
checking how to run the C preprocessor... gcc -E
checking for grep that handles long lines and -e... /nix/store/006d09hgssl7w35iwdhfxar6wamz4f9g-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/006d09hgssl7w35iwdhfxar6wamz4f9g-gnugrep-3.11/bin/grep -E
checking for ANSI C header files... yes
checking build system type... i686-pc-linux-gnu
checking host system type... i686-pc-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/a61nlq7cy5g86hxgl273f71kri3064x1-gnused-4.9/bin/sed
checking for fgrep... /nix/store/006d09hgssl7w35iwdhfxar6wamz4f9g-gnugrep-3.11/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert i686-pc-linux-gnu file names to i686-pc-linux-gnu format... func_convert_file_noop
checking how to convert i686-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/l7s14r7vymnx8pw2gyqch1k2bpgx04p2-coreutils-9.5/bin/dd
checking how to truncate binary pipes... /nix/store/l7s14r7vymnx8pw2gyqch1k2bpgx04p2-coreutils-9.5/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether make supports nested variables... (cached) yes
checking for glib-mkenums... /nix/store/dmnxnab47k1853d9jq2k6zwavr9kavy5-glib-2.82.4-dev/bin/glib-mkenums
checking pkg-config is at least version 0.9.0... yes
checking for gtk-doc... no
configure: WARNING:
  You will not be able to create source packages with 'make dist'
  because gtk-doc >= 1.14 is not found.
checking for gtkdoc-check... no
checking for gtkdoc-check... no
checking for gtkdoc-rebase... no
checking for gtkdoc-mkpdf... no
checking whether to build gtk-doc documentation... no
checking for GTKDOC_DEPS... yes
checking for DBUSMENUGLIB... yes
checking for DBUSMENUGTK... no
configure: error: Package requirements (gtk+-2.0 >= 2.16
                                         atk
                                         glib-2.0 >= 2.35.4) were not met:

Package file '/nix/store/jjy8ayg5g5jcfxr7h2s74pbyh58v8f2b-pango-1.55.5-dev/lib/pkgconfig/pango.pc' appears to be empty
Package 'pango' has no Name: field

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables DBUSMENUGTK_CFLAGS
and DBUSMENUGTK_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.


### Additional context

Well as I said I think pango changed and now libdbusmenu-gtk2 won't build. last libdbusmenu-gtk2 was updated was before pango so during that time pango changed something and now libdbusmenu-gtk2 is broken.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.6, NixOS, 24.11 (Vicuna), 24.11.20241105.4aa3656`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos, stable-23.11-23.11"`
 - nixpkgs: `/nix/store/sh0v21n9zc03b94qjj4jkkg5mbsjkpzr-source`

### Notify maintainers

Pando maintainers 
@7c6f434c 
@bobby285271 
@hedning 
@jtojnar 
@dasj19 

libdbusmenu-gtk2 maintainer
@msteen 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377615
