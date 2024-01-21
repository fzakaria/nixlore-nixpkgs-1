From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfio: init at 20221025
Date: Sun, 21 Jan 2024 18:19:43 +0000
Message-ID: <278343.c1902717913@nixpkgs.nixlore.dev>
In-Reply-To: <278343@nixpkgs.nixlore.dev>
References: <278343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278343#issuecomment-1902717913
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> --replace "/usr/bin/aclocal" "${automake}/bin/aclocal"
> ```

Fixed autogen.sh but at building time I get:
```
this derivation will be built:
  /nix/store/m8b8xcr89wm5xs8lparh2mqzpfb41rj2-libbfio-20221025.drv
building '/nix/store/m8b8xcr89wm5xs8lparh2mqzpfb41rj2-libbfio-20221025.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/ghap8zhvsh5vm1wsibghj3cgq8zssr1k-source
source root is source
Running phase: patchPhase
patching script interpreter paths in autogen.sh
autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/7dpxg7ki7g8ynkdwcqf493p2x8divb4i-bash-5.2-p15/bin/sh"
Copying file ABOUT-NLS
Copying file config.rpath
Copying file m4/gettext.m4
Copying file m4/host-cpu-c-abi.m4
Copying file m4/iconv.m4
Copying file m4/intlmacosx.m4
Copying file m4/lib-ld.m4
Copying file m4/lib-link.m4
Copying file m4/lib-prefix.m4
Copying file m4/nls.m4
Copying file m4/po.m4
Copying file m4/progtest.m4
Copying file po/Makefile.in.in
Copying file po/Makevars.template
Copying file po/Rules-quot
Copying file po/boldquot.sed
Copying file po/en@boldquot.header
Copying file po/en@quot.header
Copying file po/insert-header.sin
Copying file po/quot.sed
Copying file po/remove-potcdate.sin
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
configure.ac:19: installing './compile'
configure.ac:16: installing './config.guess'
configure.ac:16: installing './config.sub'
configure.ac:11: installing './install-sh'
configure.ac:11: installing './missing'
Makefile.am: installing './INSTALL'
configure.ac:126: error: required file 'libcerror/Makefile.in' not found
configure.ac:127: error: required file 'libcthreads/Makefile.in' not found
configure.ac:128: error: required file 'libcdata/Makefile.in' not found
configure.ac:129: error: required file 'libclocale/Makefile.in' not found
configure.ac:130: error: required file 'libcnotify/Makefile.in' not found
configure.ac:131: error: required file 'libcsplit/Makefile.in' not found
configure.ac:132: error: required file 'libuna/Makefile.in' not found
configure.ac:133: error: required file 'libcfile/Makefile.in' not found
configure.ac:134: error: required file 'libcpath/Makefile.in' not found
Makefile.am:3: error: required directory ./libcerror does not exist
Makefile.am:3: error: required directory ./libcthreads does not exist
Makefile.am:3: error: required directory ./libcdata does not exist
Makefile.am:3: error: required directory ./libclocale does not exist
Makefile.am:3: error: required directory ./libcnotify does not exist
Makefile.am:3: error: required directory ./libcsplit does not exist
Makefile.am:3: error: required directory ./libuna does not exist
Makefile.am:3: error: required directory ./libcfile does not exist
Makefile.am:3: error: required directory ./libcpath does not exist
libbfio/Makefile.am: installing './depcomp'
parallel-tests: installing './test-driver'
autoreconf: error: automake failed with exit status: 1
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: running: autopoint --force
autoreconf: running: aclocal --force -I m4
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/6l70ci1c50jrvq0gnln9nn0s9ji5bhl6-autoconf-2.71/bin/autoconf --force
autoreconf: running: /nix/store/6l70ci1c50jrvq0gnln9nn0s9ji5bhl6-autoconf-2.71/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:19: installing './compile'
configure.ac:11: installing './missing'
configure.ac:126: error: required file 'libcerror/Makefile.in' not found
configure.ac:127: error: required file 'libcthreads/Makefile.in' not found
configure.ac:128: error: required file 'libcdata/Makefile.in' not found
configure.ac:129: error: required file 'libclocale/Makefile.in' not found
configure.ac:130: error: required file 'libcnotify/Makefile.in' not found
configure.ac:131: error: required file 'libcsplit/Makefile.in' not found
configure.ac:132: error: required file 'libuna/Makefile.in' not found
configure.ac:133: error: required file 'libcfile/Makefile.in' not found
configure.ac:134: error: required file 'libcpath/Makefile.in' not found
Makefile.am:3: error: required directory ./libcerror does not exist
Makefile.am:3: error: required directory ./libcthreads does not exist
Makefile.am:3: error: required directory ./libcdata does not exist
Makefile.am:3: error: required directory ./libclocale does not exist
Makefile.am:3: error: required directory ./libcnotify does not exist
Makefile.am:3: error: required directory ./libcsplit does not exist
Makefile.am:3: error: required directory ./libuna does not exist
Makefile.am:3: error: required directory ./libcfile does not exist
Makefile.am:3: error: required directory ./libcpath does not exist
libbfio/Makefile.am: installing './depcomp'
autoreconf: error: automake failed with exit status: 1
error: builder for '/nix/store/m8b8xcr89wm5xs8lparh2mqzpfb41rj2-libbfio-20221025.drv' failed with exit code 1;
       last 10 log lines:
       > Makefile.am:3: error: required directory ./libcthreads does not exist
       > Makefile.am:3: error: required directory ./libcdata does not exist
       > Makefile.am:3: error: required directory ./libclocale does not exist
       > Makefile.am:3: error: required directory ./libcnotify does not exist
       > Makefile.am:3: error: required directory ./libcsplit does not exist
       > Makefile.am:3: error: required directory ./libuna does not exist
       > Makefile.am:3: error: required directory ./libcfile does not exist
       > Makefile.am:3: error: required directory ./libcpath does not exist
       > libbfio/Makefile.am: installing './depcomp'
       > autoreconf: error: automake failed with exit status: 1
       For full logs, run 'nix log /nix/store/m8b8xcr89wm5xs8lparh2mqzpfb41rj2-libbfio-20221025.drv'.
```
Not sure if it could be an upstream bug on their GitHub repo src files.
