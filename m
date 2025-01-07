From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tilda
Date: Tue, 07 Jan 2025 00:56:43 +0000
Message-ID: <371623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371623
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tilda` fails to compile with GCC 14.

## Steps To Reproduce
```sh
nix build --no-link --print-out-paths github:NixOS/nixpkgs#tilda
```
Build fails with 0e2d2f87f0f61065ee6ccb979a1213691e74dbac ([hydra job](https://hydra.nixos.org/build/282635900)) or newer. Succeeds with 55d3dc18887e5dd8c1c16a60b9e63e54fe62a21f ([hydra job](https://hydra.nixos.org/build/282456817)) or older.

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/wx5m2w6p4l7nl0x026y3vy6sx0if9pcp-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: running: autopoint --force
Copying file ABOUT-NLS
Creating directory build-aux
Copying file build-aux/config.rpath
Creating directory m4
Copying file m4/codeset.m4
Copying file m4/fcntl-o.m4
Copying file m4/gettext.m4
Copying file m4/glibc2.m4
Copying file m4/glibc21.m4
Copying file m4/iconv.m4
Copying file m4/intdiv0.m4
Copying file m4/intl.m4
Copying file m4/intldir.m4
Copying file m4/intlmacosx.m4
Copying file m4/intmax.m4
Copying file m4/inttypes-pri.m4
Copying file m4/inttypes_h.m4
Copying file m4/lcmessage.m4
Copying file m4/lib-ld.m4
Copying file m4/lib-link.m4
Copying file m4/lib-prefix.m4
Copying file m4/lock.m4
Copying file m4/longlong.m4
Copying file m4/nls.m4
Copying file m4/po.m4
Copying file m4/printf-posix.m4
Copying file m4/progtest.m4
Copying file m4/size_max.m4
Copying file m4/stdint_h.m4
Copying file m4/threadlib.m4
Copying file m4/uintmax_t.m4
Copying file m4/visibility.m4
Copying file m4/wchar_t.m4
Copying file m4/wint_t.m4
Copying file m4/xsize.m4
Copying file po/Makefile.in.in
Copying file po/Makevars.template
Copying file po/Rules-quot
Copying file po/boldquot.sed
Copying file po/en@boldquot.header
Copying file po/en@quot.header
Copying file po/insert-header.sin
Copying file po/quot.sed
Copying file po/remove-potcdate.sin
autoreconf: running: aclocal --force -I m4 ${ACLOCAL_FLAGS}
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/m0knd99ncm7kbpffm10gsdmgv1j6mgy6-autoconf-2.72/bin/autoconf --force
configure.ac:154: warning: AM_PROG_MKDIR_P: this macro is deprecated, and will soon be removed.
configure.ac:154: You should use the Autoconf-provided 'AC_PROG_MKDIR_P' macro instead,
configure.ac:154: and use '$(MKDIR_P)' instead of '$(mkdir_p)'in your Makefile.am files.
./lib/autoconf/general.m4:2434: AC_DIAGNOSE is expanded from...
aclocal.m4:1056: AM_PROG_MKDIR_P is expanded from...
m4/po.m4:23: AM_PO_SUBDIRS is expanded from...
m4/gettext.m4:57: AM_GNU_GETTEXT is expanded from...
configure.ac:154: the top level
configure.ac:154: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:154: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/intlmacosx.m4:18: gt_INTL_MACOSX is expanded from...
m4/gettext.m4:57: AM_GNU_GETTEXT is expanded from...
configure.ac:154: the top level
configure.ac:154: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:154: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/gettext.m4:57: AM_GNU_GETTEXT is expanded from...
configure.ac:154: the top level
configure.ac:154: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:154: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/iconv.m4:20: AM_ICONV_LINK is expanded from...
m4/gettext.m4:57: AM_GNU_GETTEXT is expanded from...
configure.ac:154: the top level
configure.ac:154: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:154: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/iconv.m4:20: AM_ICONV_LINK is expanded from...
m4/gettext.m4:57: AM_GNU_GETTEXT is expanded from...
configure.ac:154: the top level
autoreconf: running: /nix/store/m0knd99ncm7kbpffm10gsdmgv1j6mgy6-autoconf-2.72/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:154: warning: The 'AM_PROG_MKDIR_P' macro is deprecated, and its use is discouraged.
configure.ac:154: You should use the Autoconf-provided 'AC_PROG_MKDIR_P' macro instead,
configure.ac:154: and use '$(MKDIR_P)' instead of '$(mkdir_p)'in your Makefile.am files.
configure.ac:148: installing 'build-aux/compile'
configure.ac:154: installing 'build-aux/config.guess'
configure.ac:154: installing 'build-aux/config.sub'
configure.ac:24: installing 'build-aux/install-sh'
configure.ac:24: installing 'build-aux/missing'
Makefile.am: installing 'build-aux/depcomp'
autoreconf: 'build-aux/install-sh' is updated
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/hb21bwh4w0bppddf5cq2mv4pdvbvwqfv-tilda-2.0.0
checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking whether to enable maintainer-specific portions of Makefiles... yes
checking for glib-mkenums... /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/bin/glib-mkenums
checking for glib-compile-resources... /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/bin/glib-compile-resources
checking for gdbus-codegen... /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/bin/gdbus-codegen
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... unsupported
checking for gcc option to enable C99 features... none needed
checking whether gcc understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of gcc... none
checking whether NLS is requested... yes
checking for msgfmt... /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt
checking for gmsgfmt... /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt
checking for xgettext... /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/xgettext
checking for msgmerge... /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking for ld used by GCC... ld
checking if the linker (ld) is GNU ld... yes
checking for shared library run path origin... done
checking how to run the C preprocessor... gcc -E
checking for egrep -e... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep -E
checking for CFPreferencesCopyAppValue... no
checking for CFLocaleCopyCurrent... no
checking for GNU gettext in libc... yes
checking whether to use NLS... yes
checking where the gettext function comes from... libc
checking pkg-config is at least version 0.9.0... yes
checking for gtk+-3.0 >= 3.10.0... yes
checking for vte-2.91 >= 0.40... yes
checking for libconfuse... yes
checking for x11... yes
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for fcntl.h... yes
checking for malloc.h... yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for strings.h... (cached) yes
checking for sys/ioctl.h... yes
checking for unistd.h... (cached) yes
checking for an ANSI C-conforming const... yes
checking for pid_t... yes
checking for size_t... yes
checking for GNU libc compatible malloc... yes
checking for working strtod... yes
checking for mkdir... yes
checking for strcasecmp... yes
checking for strchr... yes
checking for strncasecmp... yes
checking for strstr... yes
checking for strtol... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating po/Makefile.in
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing po-directories commands
config.status: creating po/POTFILES
config.status: creating po/Makefile

              tilda 2.0.0
              ===========

        prefix:                        /nix/store/hb21bwh4w0bppddf5cq2mv4pdvbvwqfv-tilda-2.0.0
        datarootdir:                   ${prefix}/share
        datadir:                       ${datarootdir}
        pkgdatadir:                    ${datarootdir}/tilda
        source code location:          .
        compiler:                      gcc
        cflags:                        -std=c99 
        Maintainer mode:               yes
        VTE:                           
        Use *_DISABLE_DEPRECATED:      

Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
  GEN      src/glade-resources.h
  GEN      src/glade-resources.c
  GEN      src/tilda-enum-types.c
  GEN      src/tilda-enum-types.h
  GEN      src/tilda-dbus.c
  GEN      src/tilda-dbus.h
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in po
make[2]: Entering directory '/build/source/po'
make tilda.pot-update
make[3]: Entering directory '/build/source/po'
sed -e '/^#/d' remove-potcdate.sin > t-remove-potcdate.sed
mv t-remove-potcdate.sed remove-potcdate.sed
if LC_ALL=C grep 'GNU tilda' ../* 2>/dev/null | grep -v 'libtool:' >/dev/null; then \
  package_gnu='GNU '; \
else \
  package_gnu=''; \
fi; \
if test -n 'sloutri@iit.edu' || test 'tilda_issues' = '@'PACKAGE_BUGREPORT'@'; then \
  msgid_bugs_address='sloutri@iit.edu'; \
else \
  msgid_bugs_address='tilda_issues'; \
fi; \
case `/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/xgettext --version | sed 1q | sed -e 's,^[^0-9]*,,'` in \
  '' | 0.[0-9] | 0.[0-9].* | 0.1[0-5] | 0.1[0-5].* | 0.16 | 0.16.[0-1]*) \
    /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/xgettext --default-domain=tilda --directory=.. \
      --add-comments=TRANSLATORS: --keyword=_ --keyword=N_ --keyword=col  \
      --files-from=./POTFILES.in \
      --copyright-holder='Ira W. Snyder' \
      --msgid-bugs-address="$msgid_bugs_address" \
    ;; \
  *) \
    /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/xgettext --default-domain=tilda --directory=.. \
      --add-comments=TRANSLATORS: --keyword=_ --keyword=N_ --keyword=col  \
      --files-from=./POTFILES.in \
      --copyright-holder='Ira W. Snyder' \
      --package-name="${package_gnu}tilda" \
      --package-version='2.0.0' \
      --msgid-bugs-address="$msgid_bugs_address" \
    ;; \
esac
test ! -f tilda.po || { \
  if test -f ./tilda.pot; then \
    sed -f remove-potcdate.sed < ./tilda.pot > tilda.1po && \
    sed -f remove-potcdate.sed < tilda.po > tilda.2po && \
    if cmp tilda.1po tilda.2po >/dev/null 2>&1; then \
      rm -f tilda.1po tilda.2po tilda.po; \
    else \
      rm -f tilda.1po tilda.2po ./tilda.pot && \
      mv tilda.po ./tilda.pot; \
    fi; \
  else \
    mv tilda.po ./tilda.pot; \
  fi; \
}
make[3]: Leaving directory '/build/source/po'
test ! -f ./tilda.pot || \
  test -z "bg.gmo ca.gmo cs.gmo de.gmo el.gmo en_GB.gmo es.gmo fr.gmo hr.gmo hu.gmo it.gmo lt.gmo nb.gmo pl.gmo pt.gmo pt_BR.gmo ru.gmo sk.gmo sl.gmo sv.gmo tr.gmo uk.gmo zh_CN.gmo zh_TW.gmo" || make bg.gmo ca.gmo cs.gmo de.gmo el.gmo en_GB.gmo es.gmo fr.gmo hr.gmo hu.gmo it.gmo lt.gmo nb.gmo pl.gmo pt.gmo pt_BR.gmo ru.gmo sk.gmo sl.gmo sv.gmo tr.gmo uk.gmo zh_CN.gmo zh_TW.gmo
make[3]: Entering directory '/build/source/po'
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=bg bg.po tilda.pot
................................... done.
rm -f bg.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o bg.gmo bg.po
bg.po: 70 translated messages, 26 fuzzy translations, 107 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=ca ca.po tilda.pot
............................................... done.
rm -f ca.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o ca.gmo ca.po
ca.po: 26 translated messages, 11 fuzzy translations, 166 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=cs cs.po tilda.pot
......................................... done.
rm -f cs.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o cs.gmo cs.po
cs.po: 70 translated messages, 24 fuzzy translations, 109 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=de de.po tilda.pot
...................................... done.
rm -f de.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o de.gmo de.po
de.po: 115 translated messages, 15 fuzzy translations, 73 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=el el.po tilda.pot
........................................ done.
rm -f el.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o el.gmo el.po
el.po: 2 translated messages, 201 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=en_GB en_GB.po tilda.pot
...................................... done.
rm -f en_GB.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o en_GB.gmo en_GB.po
en_GB.po: 62 translated messages, 21 fuzzy translations, 120 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=es es.po tilda.pot
......................................... done.
rm -f es.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o es.gmo es.po
es.po: 181 translated messages, 2 fuzzy translations, 20 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=fr fr.po tilda.pot
...................................... done.
rm -f fr.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o fr.gmo fr.po
fr.po: 70 translated messages, 22 fuzzy translations, 111 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=hr hr.po tilda.pot
..................................... done.
rm -f hr.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o hr.gmo hr.po
hr.po: 181 translated messages, 2 fuzzy translations, 20 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=hu hu.po tilda.pot
.................................... done.
rm -f hu.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o hu.gmo hu.po
hu.po: 71 translated messages, 25 fuzzy translations, 107 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=it it.po tilda.pot
.................................... done.
rm -f it.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o it.gmo it.po
it.po: 83 translated messages, 24 fuzzy translations, 96 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=lt lt.po tilda.pot
...................................... done.
rm -f lt.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o lt.gmo lt.po
lt.po: 120 translated messages, 15 fuzzy translations, 68 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=nb nb.po tilda.pot
......................................... done.
rm -f nb.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o nb.gmo nb.po
nb.po: 179 translated messages, 3 fuzzy translations, 21 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=pl pl.po tilda.pot
...................................... done.
rm -f pl.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o pl.gmo pl.po
pl.po: 201 translated messages, 1 fuzzy translation, 1 untranslated message.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=pt pt.po tilda.pot
.......................................... done.
rm -f pt.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o pt.gmo pt.po
pt.po: 71 translated messages, 25 fuzzy translations, 107 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=pt_BR pt_BR.po tilda.pot
........................................... done.
rm -f pt_BR.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o pt_BR.gmo pt_BR.po
pt_BR.po: 181 translated messages, 2 fuzzy translations, 20 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=ru ru.po tilda.pot
....................................... done.
rm -f ru.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o ru.gmo ru.po
ru.po: 176 translated messages, 6 fuzzy translations, 21 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=sk sk.po tilda.pot
......................................... done.
rm -f sk.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o sk.gmo sk.po
sk.po: 41 translated messages, 12 fuzzy translations, 150 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=sl sl.po tilda.pot
....................................... done.
rm -f sl.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o sl.gmo sl.po
sl.po: 26 translated messages, 11 fuzzy translations, 166 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=sv sv.po tilda.pot
.......................................... done.
rm -f sv.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o sv.gmo sv.po
sv.po: 41 translated messages, 12 fuzzy translations, 150 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=tr tr.po tilda.pot
...................................... done.
rm -f tr.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o tr.gmo tr.po
tr.po: 0 translated messages, 203 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=uk uk.po tilda.pot
...................................... done.
rm -f uk.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o uk.gmo uk.po
uk.po: 176 translated messages, 4 fuzzy translations, 23 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=zh_CN zh_CN.po tilda.pot
.................................... done.
rm -f zh_CN.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o zh_CN.gmo zh_CN.po
zh_CN.po: 184 translated messages, 3 fuzzy translations, 16 untranslated messages.
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge --update  --lang=zh_TW zh_TW.po tilda.pot
.................................... done.
rm -f zh_TW.gmo && /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt -c --statistics --verbose -o zh_TW.gmo zh_TW.po
zh_TW.po: 158 translated messages, 10 fuzzy translations, 35 untranslated messages.
make[3]: Leaving directory '/build/source/po'
touch stamp-po
make[2]: Leaving directory '/build/source/po'
make[2]: Entering directory '/build/source'
  CC       src/tilda-glade-resources.o
  CC       src/tilda-tilda-enum-types.o
  CC       src/tilda-tilda-dbus.o
  CC       src/tilda-configsys.o
  CC       src/tilda-eggaccelerators.o
  CC       src/tilda-key_grabber.o
  CC       src/tilda-screen-size.o
  CC       src/tilda-tilda.o
  CC       src/tilda-tilda-dbus-actions.o
  CC       src/tilda-tilda-keybinding.o
  CC       src/tilda-tilda-lock-files.o
src/tilda-lock-files.c: In function 'getPids':
src/tilda-lock-files.c:223:22: error: implicit declaration of function 'popen'; did you mean 'open'? [-Wimplicit-function-declaration]
  223 |     if ((ps_output = popen (ps_command, "r")) == NULL) {
      |                      ^~~~~
      |                      open
src/tilda-lock-files.c:223:20: error: assignment to 'FILE *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
  223 |     if ((ps_output = popen (ps_command, "r")) == NULL) {
      |                    ^
src/tilda-lock-files.c:233:5: error: implicit declaration of function 'pclose'; did you mean 'close'? [-Wimplicit-function-declaration]
  233 |     pclose (ps_output);
      |     ^~~~~~
      |     close
make[2]: *** [Makefile:943: src/tilda-tilda-lock-files.o] Error 1
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:1203: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:599: all] Error 2
```
## Additional context

Also, see upstream issue lanoxx/tilda#522.

## Notify maintainers

@AndersonTorres

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371623
