From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs-kernel-2.3.0: not possible to build using kernel 6.13
Date: Sun, 02 Feb 2025 11:39:58 +0000
Message-ID: <378790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378790
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug
```
checking kernel source version... 6.13.0
configure: error: 
        *** Cannot build against kernel version 6.13.0.
        *** The maximum supported kernel version is 6.12.
                        
error: builder for '/nix/store/7lx3pnnwn53qqybyvki0imncy28mq844-zfs-kernel-2.3.0-6.13.drv' failed with exit code 1;
       last 25 log lines:
       > checking whether host toolchain supports AVX512VBMI... yes
       > checking whether host toolchain supports AVX512PF... yes
       > checking whether host toolchain supports AVX512ER... yes
       > checking whether host toolchain supports AVX512VL... yes
       > checking whether host toolchain supports AES... yes
       > checking whether host toolchain supports PCLMULQDQ... yes
       > checking whether host toolchain supports MOVBE... yes
       > checking whether host toolchain supports XSAVE... yes
       > checking whether host toolchain supports XSAVEOPT... yes
       > checking whether host toolchain supports XSAVES... yes
       > checking for system type (linux-gnu)... Linux
       > checking whether to enable pyzfs: ... no
       > checking for sed --in-place... --in-place
       > checking for cppcheck... no
       > checking for shellcheck... no
       > checking for checkbashisms... no
       > checking for parallel... no
       > checking kernel source and build directories... done
       > checking kernel source directory... /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source
       > checking kernel build directory... /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build
       > checking kernel source version... 6.13.0
       > configure: error:
       >    *** Cannot build against kernel version 6.13.0.
       >        *** The maximum supported kernel version is 6.12.
       >
       For full logs, run 'nix log /nix/store/7lx3pnnwn53qqybyvki0imncy28mq844-zfs-kernel-2.3.0-6.13.drv'.
error: 1 dependencies of derivation '/nix/store/n49wkjc5airzzmwg3c0bcfz95iq0gjxz-linux-6.13-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/izjpn5b0byk1vm0kzvzvrp4072sx0f29-linux-6.13-modules-shrunk.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zpnaddvsxr85yy7bx6w4wgmvylqnsjpd-nixos-system-nixos-25.05beta745286.9d3ae807ebd2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hhycvy2pjmisqc86ncv4np2cnb40sljs-closure-info.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k1x9nskgzjbzndpfa1hsl3kvcryppr9k-efi-directory.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jy6v17zhra41jw5i3s2l6hmh6fp9fnzw-initrd-linux-6.13.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d733v4fckcjh3vyi9ahcmjbh2yqizfi4-isolinux.cfg-in.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jd44dg1kx0b033glw0yy5w680fafklsb-nixos-minimal-25.05beta745286.9d3ae807ebd2-x86_64-linux.iso.drv' failed to build
```
### Steps to reproduce
```
cat iso.nix       
{ config, pkgs, ... }:
{
  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix>

    <nixpkgs/nixos/modules/installer/cd-dvd/channel.nix>
  ];

  environment.systemPackages = [ pkgs.neovim ];
  boot.kernelPackages = pkgs.linuxPackages_latest;
}
```
nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=iso.nix

### Expected behaviour

minimal iso is generated correctly with kernel 6.13

### Screenshots

_No response_

### Relevant log output
```console
building '/nix/store/7lx3pnnwn53qqybyvki0imncy28mq844-zfs-kernel-2.3.0-6.13.drv'...
building '/nix/store/mjy4vgdldlg00hm1kx683gz2wvpxvmyx-user-units.drv'...
building '/nix/store/afjrfci0h121gshpcm19g2s3jy2x04cb-zpool-sync-shutdown.drv'...
building '/nix/store/6lb7czj3a9kn3pakjcx98kpkxdsc47wp-X-Restart-Triggers-reload-systemd-vconsole-setup.drv'...
building '/nix/store/1b1hbwphyjm6jxm7k5r06qxk2sq56kp4-unit-script-wpa_supplicant-start.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/pqw6zir8vb27cfbgq06plpjg1qfqal4r-source
source root is source
Running phase: patchPhase
patching script interpreter paths in scripts
scripts/commitcheck.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
scripts/cstyle.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/lnbi98k11qgx5niss9yswkjk5czrkyiw-perl-5.40.0/bin/perl"
scripts/dkms.mkconf: interpreter directive changed from "#!/bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
scripts/dkms.postbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
scripts/kmodtool: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash"
scripts/make_gitrev.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
scripts/man-dates.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
scripts/mancheck.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
scripts/paxcheck.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
scripts/update_authors.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/lnbi98k11qgx5niss9yswkjk5czrkyiw-perl-5.40.0/bin/perl"
scripts/zfs-helpers.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
scripts/zfs-tests-color.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
scripts/zfs-tests.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash"
scripts/zfs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
scripts/zfs2zol-patch.sed: interpreter directive changed from "#!/bin/sed -f" to "/nix/store/v93bdqf52x2r2lqijv0f7x3yhylwy957-gnused-4.9/bin/sed -f"
scripts/zfs_prepare_disk: interpreter directive changed from "#!/bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
scripts/zimport.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash"
scripts/zloop.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash"
scripts/zol2zfs-patch.sed: interpreter directive changed from "#!/bin/sed -f" to "/nix/store/v93bdqf52x2r2lqijv0f7x3yhylwy957-gnused-4.9/bin/sed -f"
Running phase: autoreconfPhase
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
building '/nix/store/415pb6cqm570p2sc9f0n8a0g05di83f6-shutdown-ramfs-contents.json.drv'...
building '/nix/store/4h7bz1rws4h0cfirbjkph7ca0321ydml-unit-reload-systemd-vconsole-setup.service.drv'...
autoreconf: running: aclocal --force -I config
building '/nix/store/yna7dsgw571a6gw5qy25p00yl0m2sk6j-unit-generate-shutdown-ramfs.service.drv'...
building '/nix/store/qdskyiabv05j4b15vkcdkfhrqpih0b0v-unit-wpa_supplicant.service.drv'...
building '/nix/store/vr45909iz38lqqr0jv0678cvgqh1xl9g-system-units.drv'...
building '/nix/store/m0np9ab59cgc5rkfx9xf9rpf7qxra1vy-etc.drv'...
autoreconf: configure.ac: tracing
autoreconf: configure.ac: AM_GNU_GETTEXT is used, but not AM_GNU_GETTEXT_VERSION
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'config'.
libtoolize: copying file 'config/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'config'.
libtoolize: copying file 'config/libtool.m4'
libtoolize: copying file 'config/ltoptions.m4'
libtoolize: copying file 'config/ltsugar.m4'
libtoolize: copying file 'config/ltversion.m4'
libtoolize: copying file 'config/lt~obsolete.m4'
autoreconf: running: /nix/store/bgggwfnhq7dj7f8hkq6xs7zjsdsva365-autoconf-2.69/bin/autoconf --force
autoreconf: running: /nix/store/bgggwfnhq7dj7f8hkq6xs7zjsdsva365-autoconf-2.69/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:49: installing 'config/compile'
configure.ac:40: installing 'config/config.guess'
configure.ac:40: installing 'config/config.sub'
configure.ac:43: installing 'config/install-sh'
configure.ac:43: installing 'config/missing'
Makefile.am: installing 'config/depcomp'
autoreconf: Leaving directory `.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
Running phase: configurePhase
fixing libtool script ./config/ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/yhzpvaxxskkmadms2pazsjn23xgv54r7-zfs-kernel-2.3.0-6.13 --with-config=kernel --with-tirpc=1 --without-python --with-linux=/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source --with-linux-obj=/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build
checking for gawk... gawk
checking metadata... META file
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether make supports nested variables... yes
checking for a BSD-compatible install... /nix/store/pw26z7msfmv291jq1qpp8bbaprs5hkfk-coreutils-9.5/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/pw26z7msfmv291jq1qpp8bbaprs5hkfk-coreutils-9.5/bin/mkdir -p
checking whether make sets $(MAKE)... yes
checking how to print strings... printf
checking whether make supports the include directive... yes (GNU style)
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
checking for a sed that does not truncate output... /nix/store/v93bdqf52x2r2lqijv0f7x3yhylwy957-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/01dri6m7g4bx0kkd39pkgfpzpj3i7y86-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/01dri6m7g4bx0kkd39pkgfpzpj3i7y86-gnugrep-3.11/bin/grep -E
checking for fgrep... /nix/store/01dri6m7g4bx0kkd39pkgfpzpj3i7y86-gnugrep-3.11/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for file... file
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ranlib... ranlib
checking for archiver @FILE support... @
checking for strip... strip
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/pw26z7msfmv291jq1qpp8bbaprs5hkfk-coreutils-9.5/bin/dd
checking how to truncate binary pipes... /nix/store/pw26z7msfmv291jq1qpp8bbaprs5hkfk-coreutils-9.5/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking how to run the C preprocessor... gcc -E
checking for ANSI C header files... yes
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
checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for gcc... (cached) gcc
checking whether we are using the GNU C compiler... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to accept ISO C89... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking dependency style of gcc... (cached) none
checking whether ln -s works... yes
checking for pkg-config... no
checking dependency style of gcc... none
checking whether to build with code coverage support... no
checking how to create a pax tar archive... gnutar
checking zfs author... OpenZFS
checking zfs license... CDDL
checking whether NLS is requested... yes
checking for msgfmt... /nix/store/m4454h58k2jyrpz9r96zby1aid2fv9qd-gettext-0.22.5/bin/msgfmt
checking for gmsgfmt... /nix/store/m4454h58k2jyrpz9r96zby1aid2fv9qd-gettext-0.22.5/bin/msgfmt
checking for xgettext... /nix/store/m4454h58k2jyrpz9r96zby1aid2fv9qd-gettext-0.22.5/bin/xgettext
checking for msgmerge... /nix/store/m4454h58k2jyrpz9r96zby1aid2fv9qd-gettext-0.22.5/bin/msgmerge
checking for ld... ld -m elf_x86_64
checking if the linker (ld -m elf_x86_64) is GNU ld... yes
checking for shared library run path origin... done
checking 32-bit host C ABI... no
checking for the common suffixes of directories in the library search path... lib64,lib64
checking zfs config... kernel
checking the number of available CPUs... 16
checking whether gcc supports -Wno-clobbered... yes
checking whether gcc supports -Winfinite-recursion... yes
checking whether  supports -Winfinite-recursion... yes
checking whether gcc supports -Wimplicit-fallthrough... yes
checking whether gcc supports -Wframe-larger-than=<size>... yes
checking whether gcc supports -Wno-format-truncation... yes
checking whether gcc supports -Wno-format-zero-length... yes
checking whether gcc supports -Wformat-overflow... yes
checking whether gcc supports -fno-omit-frame-pointer... yes
checking whether gcc supports -fno-ipa-sra... yes
checking whether  supports -fno-ipa-sra... yes
checking whether to build with -fsanitize=address support... no
checking whether to build with -fsanitize=undefined support... no
checking whether host toolchain supports SSE... yes
checking whether host toolchain supports SSE2... yes
checking whether host toolchain supports SSE3... yes
checking whether host toolchain supports SSSE3... yes
checking whether host toolchain supports SSE4.1... yes
checking whether host toolchain supports SSE4.2... yes
checking whether host toolchain supports AVX... yes
checking whether host toolchain supports AVX2... yes
checking whether host toolchain supports AVX512F... yes
checking whether host toolchain supports AVX512CD... yes
checking whether host toolchain supports AVX512DQ... yes
checking whether host toolchain supports AVX512BW... yes
checking whether host toolchain supports AVX512IFMA... yes
checking whether host toolchain supports AVX512VBMI... yes
checking whether host toolchain supports AVX512PF... yes
checking whether host toolchain supports AVX512ER... yes
checking whether host toolchain supports AVX512VL... yes
checking whether host toolchain supports AES... yes
checking whether host toolchain supports PCLMULQDQ... yes
checking whether host toolchain supports MOVBE... yes
checking whether host toolchain supports XSAVE... yes
checking whether host toolchain supports XSAVEOPT... yes
checking whether host toolchain supports XSAVES... yes
checking for system type (linux-gnu)... Linux
checking whether to enable pyzfs: ... no
checking for sed --in-place... --in-place
checking for cppcheck... no
checking for shellcheck... no
checking for checkbashisms... no
checking for parallel... no
checking kernel source and build directories... done
checking kernel source directory... /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source
checking kernel build directory... /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build
checking kernel source version... 6.13.0
configure: error: 
        *** Cannot build against kernel version 6.13.0.
        *** The maximum supported kernel version is 6.12.
                        
error: builder for '/nix/store/7lx3pnnwn53qqybyvki0imncy28mq844-zfs-kernel-2.3.0-6.13.drv' failed with exit code 1;
       last 25 log lines:
       > checking whether host toolchain supports AVX512VBMI... yes
       > checking whether host toolchain supports AVX512PF... yes
       > checking whether host toolchain supports AVX512ER... yes
       > checking whether host toolchain supports AVX512VL... yes
       > checking whether host toolchain supports AES... yes
       > checking whether host toolchain supports PCLMULQDQ... yes
       > checking whether host toolchain supports MOVBE... yes
       > checking whether host toolchain supports XSAVE... yes
       > checking whether host toolchain supports XSAVEOPT... yes
       > checking whether host toolchain supports XSAVES... yes
       > checking for system type (linux-gnu)... Linux
       > checking whether to enable pyzfs: ... no
       > checking for sed --in-place... --in-place
       > checking for cppcheck... no
       > checking for shellcheck... no
       > checking for checkbashisms... no
       > checking for parallel... no
       > checking kernel source and build directories... done
       > checking kernel source directory... /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source
       > checking kernel build directory... /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build
       > checking kernel source version... 6.13.0
       > configure: error:
       >    *** Cannot build against kernel version 6.13.0.
       >        *** The maximum supported kernel version is 6.12.
       >
       For full logs, run 'nix log /nix/store/7lx3pnnwn53qqybyvki0imncy28mq844-zfs-kernel-2.3.0-6.13.drv'.
error: 1 dependencies of derivation '/nix/store/n49wkjc5airzzmwg3c0bcfz95iq0gjxz-linux-6.13-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/izjpn5b0byk1vm0kzvzvrp4072sx0f29-linux-6.13-modules-shrunk.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zpnaddvsxr85yy7bx6w4wgmvylqnsjpd-nixos-system-nixos-25.05beta745286.9d3ae807ebd2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hhycvy2pjmisqc86ncv4np2cnb40sljs-closure-info.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k1x9nskgzjbzndpfa1hsl3kvcryppr9k-efi-directory.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jy6v17zhra41jw5i3s2l6hmh6fp9fnzw-initrd-linux-6.13.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d733v4fckcjh3vyi9ahcmjbh2yqizfi4-isolinux.cfg-in.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jd44dg1kx0b033glw0yy5w680fafklsb-nixos-minimal-25.05beta745286.9d3ae807ebd2-x86_64-linux.iso.drv' failed to build
```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05beta745286.9d3ae807ebd2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/378790
