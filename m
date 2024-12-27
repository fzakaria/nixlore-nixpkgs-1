From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wol: fix build with GCC 14
Date: Fri, 27 Dec 2024 02:17:07 +0000
Message-ID: <368069.c2563241492@nixpkgs.nixlore.dev>
In-Reply-To: <368069@nixpkgs.nixlore.dev>
References: <368069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368069#issuecomment-2563241492
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu I hadn't originally considered that out of laziness, but I just tried and the Alpine patch is insufficient because it doesn't take care of the problem where configure finds `ether_hostton` but then sets `#define HAVE_ETHER_HOSTTON 0`. I'm not sure why that isn't a problem for Alpine.

What I tried and the resulting log
```diff
diff --git a/pkgs/by-name/wo/wol/package.nix b/pkgs/by-name/wo/wol/package.nix
index ffc0ff554326..a3d2e59526bc 100644
--- a/pkgs/by-name/wo/wol/package.nix
+++ b/pkgs/by-name/wo/wol/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   autoreconfHook,
   perl,
 }:
@@ -15,7 +16,13 @@ stdenv.mkDerivation rec {
     sha256 = "08i6l5lr14mh4n3qbmx6kyx7vjqvzdnh3j9yfvgjppqik2dnq270";
   };
 
-  patches = [ ./gcc-14.patch ];
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/master/testing/wol/0002-gcc14-configure-c99.patch?inline=false";
+      hash = "sha256-EVmqIwyLEmmR+0SSwwX2B3CuGRwbmpm1gdGnQkyv12s=";
+      excludes = [ "configure" ];
+    })
+  ];
 
   nativeBuildInputs = [
     perl # for pod2man in order to get a manpage
```
```plain
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/f4s2id7ghmh37kbacmmyas346anc8w65-wol-0.7.1.tar.gz
source root is wol-0.7.1
setting SOURCE_DATE_EPOCH to timestamp 1083207755 of file wol-0.7.1/po/sv.po
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/fk3m54yb2zbqp4l0d9a5jnpddmi0q6rd-0002-gcc14-configure-c99.patch?inline=false
patching file m4/getline.m4
patching file m4/malloc.m4
patching file m4/realloc.m4
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
autoreconf: configure.ac: tracing
configure.ac: warning: AM_GNU_GETTEXT is used, but not AM_GNU_GETTEXT_VERSION or AM_GNU_GETTEXT_REQUIRE_VERSION
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/m0knd99ncm7kbpffm10gsdmgv1j6mgy6-autoconf-2.72/bin/autoconf --force
configure.ac:7: warning: 'AM_CONFIG_HEADER': this macro is obsolete.
configure.ac:7: You should use the 'AC_CONFIG_HEADERS' macro instead.
./lib/autoconf/general.m4:2434: AC_DIAGNOSE is expanded from...
aclocal.m4:745: AM_CONFIG_HEADER is expanded from...
configure.ac:7: the top level
configure.ac:22: warning: AM_INIT_AUTOMAKE: two- and three-arguments forms are deprecated.
./lib/autoconf/general.m4:2434: AC_DIAGNOSE is expanded from...
aclocal.m4:429: AM_INIT_AUTOMAKE is expanded from...
configure.ac:22: the top level
configure.ac:27: warning: The macro 'AC_GNU_SOURCE' is obsolete.
configure.ac:27: You should run autoupdate.
./lib/autoconf/specific.m4:489: AC_GNU_SOURCE is expanded from...
m4/extensions.m4:15: gl_USE_SYSTEM_EXTENSIONS is expanded from...
configure.ac:27: the top level
configure.ac:27: warning: The macro 'AC_AIX' is obsolete.
configure.ac:27: You should run autoupdate.
./lib/autoconf/specific.m4:722: AC_AIX is expanded from...
m4/extensions.m4:15: gl_USE_SYSTEM_EXTENSIONS is expanded from...
configure.ac:27: the top level
configure.ac:27: warning: The macro 'AC_MINIX' is obsolete.
configure.ac:27: You should run autoupdate.
./lib/autoconf/specific.m4:727: AC_MINIX is expanded from...
m4/extensions.m4:15: gl_USE_SYSTEM_EXTENSIONS is expanded from...
configure.ac:27: the top level
configure.ac:76: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:76: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
configure.ac:76: the top level
configure.ac:118: warning: The macro 'AC_OUTPUT_COMMANDS' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/status.m4:1025: AC_OUTPUT_COMMANDS is expanded from...
m4/po.m4:23: AM_PO_SUBDIRS is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_HEADER_STDC' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/headers.m4:663: AC_HEADER_STDC is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/signed.m4:11: bh_C_SIGNED is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/longlong.m4:13: jm_AC_TYPE_LONG_LONG is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/longdouble.m4:13: gt_TYPE_LONGDOUBLE is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/wchar_t.m4:13: gt_TYPE_WCHAR_T is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/wint_t.m4:13: gt_TYPE_WINT_T is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/inttypes_h.m4:14: jm_AC_HEADER_INTTYPES_H is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/stdint_h.m4:14: jm_AC_HEADER_STDINT_H is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/intmax.m4:13: gt_TYPE_INTMAX_T is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/printf-posix.m4:13: gt_PRINTF_POSIX is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_FOREACH' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:191: AC_FOREACH is expanded from...
m4/onceonly.m4:29: AC_CHECK_HEADERS_ONCE is expanded from...
./lib/autoconf/functions.m4:1284: AC_FUNC_MMAP is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_FOREACH' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:191: AC_FOREACH is expanded from...
m4/onceonly.m4:43: AC_CHECK_FUNCS_ONCE is expanded from...
./lib/autoconf/functions.m4:1284: AC_FUNC_MMAP is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/intdiv0.m4:11: gt_INTDIV0 is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/ulonglong.m4:13: jm_AC_TYPE_UNSIGNED_LONG_LONG is expanded from...
m4/uintmax_t.m4:16: jm_AC_TYPE_UINTMAX_T is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/inttypes.m4:14: gt_HEADER_INTTYPES_H is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/inttypes-pri.m4:14: gt_INTTYPES_PRI is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro '_AC_COMPUTE_INT' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:3374: _AC_COMPUTE_INT is expanded from...
m4/size_max.m4:11: gl_SIZE_MAX is expanded from...
m4/xsize.m4:9: gl_XSIZE is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
m4/size_max.m4:11: gl_SIZE_MAX is expanded from...
m4/xsize.m4:9: gl_XSIZE is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/gettext.m4:468: gt_CHECK_DECL is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/iconv.m4:22: AM_ICONV_LINK is expanded from...
m4/iconv.m4:77: AM_ICONV is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
m4/iconv.m4:77: AM_ICONV is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/codeset.m4:11: AM_LANGINFO_CODESET is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/lcmessage.m4:23: AM_LC_MESSAGES is expanded from...
m4/gettext.m4:347: AM_INTL_SUBDIR is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:118: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:118: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/gettext.m4:59: AM_GNU_GETTEXT is expanded from...
configure.ac:118: the top level
configure.ac:125: warning: The macro 'AC_HEADER_STDC' is obsolete.
configure.ac:125: You should run autoupdate.
./lib/autoconf/headers.m4:663: AC_HEADER_STDC is expanded from...
configure.ac:125: the top level
configure.ac:126: warning: The macro 'AC_HEADER_TIME' is obsolete.
configure.ac:126: You should run autoupdate.
./lib/autoconf/headers.m4:702: AC_HEADER_TIME is expanded from...
configure.ac:126: the top level
configure.ac:126: warning: The macro 'AC_FOREACH' is obsolete.
configure.ac:126: You should run autoupdate.
./lib/autoconf/general.m4:191: AC_FOREACH is expanded from...
m4/onceonly.m4:29: AC_CHECK_HEADERS_ONCE is expanded from...
./lib/autoconf/headers.m4:702: AC_HEADER_TIME is expanded from...
configure.ac:126: the top level
configure.ac:187: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:187: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/malloc.m4:8: jm_FUNC_MALLOC is expanded from...
configure.ac:187: the top level
configure.ac:188: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:188: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/realloc.m4:8: jm_FUNC_REALLOC is expanded from...
configure.ac:188: the top level
configure.ac:189: warning: The macro 'AC_FOREACH' is obsolete.
configure.ac:189: You should run autoupdate.
./lib/autoconf/general.m4:191: AC_FOREACH is expanded from...
m4/onceonly.m4:55: AC_CHECK_DECLS_ONCE is expanded from...
m4/unlocked-io.m4:11: jm_FUNC_GLIBC_UNLOCKED_IO is expanded from...
configure.ac:189: the top level
configure.ac:193: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:193: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/getline.m4:7: AM_FUNC_GETLINE is expanded from...
configure.ac:193: the top level
configure.ac:256: warning: AC_OUTPUT should be used without arguments.
configure.ac:256: You should run autoupdate.
autoreconf: running: /nix/store/m0knd99ncm7kbpffm10gsdmgv1j6mgy6-autoconf-2.72/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:22: warning: AM_INIT_AUTOMAKE: two- and three-arguments forms are deprecated.  For more info, see:
configure.ac:22: https://www.gnu.org/software/automake/manual/automake.html#Modernize-AM_005fINIT_005fAUTOMAKE-invocation
configure.ac:27: installing './compile'
lib/Makefile.am:16: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAGS')
src/Makefile.am:2: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAGS')
autoreconf: './install-sh' is updated
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/xh7vnwb4m1i9g25n304w0gsqi672y7n9-wol-0.7.1
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports the include directive... yes (GNU style)
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether gcc understands -c and -o together... yes
checking dependency style of gcc... none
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
checking for gcc... (cached) gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to enable C11 features... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking dependency style of gcc... (cached) none
checking whether ln -s works... yes
checking whether make sets $(MAKE)... (cached) yes
checking for ranlib... ranlib
checking for gawk... (cached) gawk
checking for sed... /nix/store/abm77lnrkrkb58z6xp1qwjcr1xgkcfwm-gnused-4.9/bin/sed
checking for perl... /nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/bin/perl
checking for pod2man... /nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/bin/pod2man
checking for an ANSI C-conforming const... yes
checking whether byte ordering is bigendian... no
checking size of unsigned char... 1
checking for struct ether_addr... yes
checking for struct ether_addr.octet... no
checking for struct ether_addr.ether_addr_octet... yes
checking whether NLS is requested... yes
checking for msgfmt... /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt
checking for gmsgfmt... /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt
checking for xgettext... /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/xgettext
checking for msgmerge... /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge
checking for strerror in -lcposix... no
checking for grep that handles long lines and -e... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep -E
checking for signed... yes
checking for inline... inline
checking for off_t... yes
checking for size_t... yes
checking for long long... yes
checking for long double... yes
checking for wchar_t... yes
checking for wint_t... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for intmax_t... yes
checking how to run the C preprocessor... gcc -E
checking for egrep -e... (cached) /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep -E
checking whether printf() supports POSIX/XSI format strings... yes
checking for working alloca.h... yes
checking for alloca... yes
checking for unistd.h... (cached) yes
checking for sys/param.h... yes
checking for getpagesize... yes
checking for working mmap... yes
checking whether we are using the GNU C Library 2.1 or newer... yes
checking whether integer division by zero raises SIGFPE... yes
checking for unsigned long long... yes
checking for inttypes.h... yes
checking whether the inttypes.h PRIxNN macros are broken... no
checking for stdint.h... (cached) yes
checking for SIZE_MAX... yes
checking for stdint.h... (cached) yes
checking for ld used by GCC... ld
checking if the linker (ld) is GNU ld... yes
checking for shared library run path origin... done
checking for ptrdiff_t... yes
checking for argz.h... yes
checking for limits.h... yes
checking for locale.h... yes
checking for nl_types.h... yes
checking for malloc.h... yes
checking for stddef.h... yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for unistd.h... (cached) yes
checking for sys/param.h... (cached) yes
checking for asprintf... yes
checking for fwprintf... yes
checking for getcwd... yes
checking for getegid... yes
checking for geteuid... yes
checking for getgid... yes
checking for getuid... yes
checking for mempcpy... yes
checking for munmap... yes
checking for putenv... yes
checking for setenv... yes
checking for setlocale... yes
checking for snprintf... yes
checking for stpcpy... yes
checking for strcasecmp... yes
checking for strdup... yes
checking for strtoul... yes
checking for tsearch... yes
checking for wcslen... yes
checking for __argz_count... yes
checking for __argz_stringify... yes
checking for __argz_next... yes
checking for __fsetlocking... yes
checking whether _snprintf is declared... no
checking whether _snwprintf is declared... no
checking whether feof_unlocked is declared... yes
checking whether fgets_unlocked is declared... yes
checking whether getc_unlocked is declared... yes
checking for iconv... yes
checking for iconv declaration... 
         extern size_t iconv (iconv_t cd, char * *inbuf, size_t *inbytesleft, char * *outbuf, size_t *outbytesleft);
checking for nl_langinfo and CODESET... yes
checking for LC_MESSAGES... yes
checking for bison... no
checking whether NLS is requested... yes
checking whether included gettext is requested... no
checking for GNU gettext in libc... yes
checking whether to use NLS... yes
checking where the gettext function comes from... libc
checking for egrep... (cached) /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep -E
checking for sys/time.h... yes
checking for stdio.h... (cached) yes
checking for unistd.h... (cached) yes
checking for getopt.h... yes
checking for locale.h... (cached) yes
checking for libintl.h... yes
checking for netinet/ether.h... yes
checking for net/ethernet.h... yes
checking for netinet/in.h... yes
checking for sys/socket.h... yes
checking for net/if.h... yes
checking for sys/socket.h... (cached) yes
checking for netinet/if_ether.h... yes
checking for gcc options needed to detect all undeclared functions... none needed
checking whether strerror_r is declared... yes
checking for strerror_r... yes
checking whether strerror_r returns char *... yes
checking for working malloc... yes
checking for working realloc... yes
checking whether clearerr_unlocked is declared... yes
checking whether feof_unlocked is declared... (cached) yes
checking whether ferror_unlocked is declared... yes
checking whether fflush_unlocked is declared... yes
checking whether fgets_unlocked is declared... (cached) yes
checking whether fputc_unlocked is declared... yes
checking whether fputs_unlocked is declared... yes
checking whether fread_unlocked is declared... yes
checking whether fwrite_unlocked is declared... yes
checking whether getc_unlocked is declared... (cached) yes
checking whether getchar_unlocked is declared... yes
checking whether putc_unlocked is declared... yes
checking whether putchar_unlocked is declared... yes
checking for error_at_line... yes
checking for getline... yes
checking for working getline function... yes
checking for usleep... yes
checking for getopt_long... yes
checking for getdelim... yes
checking for inet_aton... yes
checking for socket... yes
checking for gethostbyname... yes
checking for ether_hostton... yes
checking wheter you want ANSI emulation... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating intl/Makefile
config.status: WARNING:  'intl/Makefile.in' seems to ignore the --datarootdir setting
config.status: creating po/Makefile.in
config.status: WARNING:  'po/Makefile.in.in' seems to ignore the --datarootdir setting
config.status: creating Makefile
config.status: creating demo/Makefile
config.status: creating doc/Makefile
config.status: creating include/Makefile
config.status: creating lib/Makefile
config.status: creating m4/Makefile
config.status: creating src/Makefile
config.status: creating src/wol-dhcpdconf
config.status: creating src/wol-bootptab
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing default-1 commands
config.status: creating po/POTFILES
config.status: creating po/Makefile
config.status: executing default commands

wol 0.7.1 configuration:

prefix: /nix/store/xh7vnwb4m1i9g25n304w0gsqi672y7n9-wol-0.7.1
exec_prefix: ${prefix}

bindir: ${exec_prefix}/bin
libdir: ${exec_prefix}/lib
datadir: ${datarootdir}
mandir: ${datarootdir}/man
infodir: ${datarootdir}/info

ether_hostton support: yes
generate wol manpage: yes

EXTRA_LIBS: 
ANSI emulation: no

Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
make  all-recursive
make[1]: Entering directory '/build/wol-0.7.1'
Making all in intl
make[2]: Entering directory '/build/wol-0.7.1/intl'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/wol-0.7.1/intl'
Making all in demo
make[2]: Entering directory '/build/wol-0.7.1/demo'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/wol-0.7.1/demo'
Making all in doc
make[2]: Entering directory '/build/wol-0.7.1/doc'
/nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/bin/perl -w ./texi2pod.pl wol.texi wol.pod
pod2man --section=1 --center="wol" --release="wol 0.7.1" wol.pod > wol.1
make[2]: Leaving directory '/build/wol-0.7.1/doc'
Making all in include
make[2]: Entering directory '/build/wol-0.7.1/include'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/wol-0.7.1/include'
Making all in lib
make[2]: Entering directory '/build/wol-0.7.1/lib'
gcc -DHAVE_CONFIG_H -I. -I.. -I../intl -I../include    -g -O2 -W -Wall -Wpointer-arith -Wimplicit-function-declaration -c -o getopt1.o getopt1.c
gcc -DHAVE_CONFIG_H -I. -I.. -I../intl -I../include    -g -O2 -W -Wall -Wpointer-arith -Wimplicit-function-declaration -c -o getopt.o getopt.c
gcc -DHAVE_CONFIG_H -I. -I.. -I../intl -I../include    -g -O2 -W -Wall -Wpointer-arith -Wimplicit-function-declaration -c -o usleep.o usleep.c
gcc -DHAVE_CONFIG_H -I. -I.. -I../intl -I../include    -g -O2 -W -Wall -Wpointer-arith -Wimplicit-function-declaration -c -o xmalloc.o xmalloc.c
gcc -DHAVE_CONFIG_H -I. -I.. -I../intl -I../include    -g -O2 -W -Wall -Wpointer-arith -Wimplicit-function-declaration -c -o getstr.o getstr.c
gcc -DHAVE_CONFIG_H -I. -I.. -I../intl -I../include    -g -O2 -W -Wall -Wpointer-arith -Wimplicit-function-declaration -c -o getline.o getline.c
gcc -DHAVE_CONFIG_H -I. -I.. -I../intl -I../include    -g -O2 -W -Wall -Wpointer-arith -Wimplicit-function-declaration -c -o error.o error.c
gcc -DHAVE_CONFIG_H -I. -I.. -I../intl -I../include    -g -O2 -W -Wall -Wpointer-arith -Wimplicit-function-declaration -c -o realloc.o realloc.c
gcc -DHAVE_CONFIG_H -I. -I.. -I../intl -I../include    -g -O2 -W -Wall -Wpointer-arith -Wimplicit-function-declaration -c -o getpass4.o getpass4.c
gcc -DHAVE_CONFIG_H -I. -I.. -I../intl -I../include    -g -O2 -W -Wall -Wpointer-arith -Wimplicit-function-declaration -c -o ether_hostton.o ether_hostton.c
gcc -DHAVE_CONFIG_H -I. -I.. -I../intl -I../include    -g -O2 -W -Wall -Wpointer-arith -Wimplicit-function-declaration -c -o md5.o md5.c
In file included from ether_hostton.c:7:
ether.h:41:1: error: redefinition of 'struct ether_addr'
   41 | ether_addr
      | ^~~~~~~~~~
In file included from /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/netinet/if_ether.h:60,
                 from /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/netinet/ether.h:25,
                 from ether.h:17:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/net/ethernet.h:33:8: note: originally defined here
   33 | struct ether_addr
      |        ^~~~~~~~~~
ether_hostton.c:10:1: error: conflicting types for 'ether_hostton'; have 'int(const char *, struct ether_addr *)'
   10 | ether_hostton (const char *str, struct ether_addr *ea)
      | ^~~~~~~~~~~~~
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/netinet/ether.h:45:12: note: previous declaration of 'ether_hostton' with type 'int(const char *, struct ether_addr *)'
   45 | extern int ether_hostton (const char *__hostname, struct ether_addr *__addr)
      |            ^~~~~~~~~~~~~
ether_hostton.c: In function 'ether_hostton':
ether_hostton.c:10:28: warning: unused parameter 'str' [-Wunused-parameter]
   10 | ether_hostton (const char *str, struct ether_addr *ea)
      |                ~~~~~~~~~~~~^~~
ether_hostton.c:10:52: warning: unused parameter 'ea' [-Wunused-parameter]
   10 | ether_hostton (const char *str, struct ether_addr *ea)
      |                                 ~~~~~~~~~~~~~~~~~~~^~
make[2]: *** [Makefile:414: ether_hostton.o] Error 1
make[2]: *** Waiting for unfinished jobs....
realloc.c:27:7: warning: conflicting types for built-in function 'malloc'; expected 'void *(long unsigned int)' [-Wbuiltin-declaration-mismatch]
   27 | char *malloc ();
      |       ^~~~~~
realloc.c:26:1: note: 'malloc' is declared in header '<stdlib.h>'
   25 | #include <sys/types.h>
  +++ |+#include <stdlib.h>
   26 | 
realloc.c:28:7: warning: conflicting types for built-in function 'realloc'; expected 'void *(void *, long unsigned int)' [-Wbuiltin-declaration-mismatch]
   28 | char *realloc ();
      |       ^~~~~~~
realloc.c:28:7: note: 'realloc' is declared in header '<stdlib.h>'
In file included from getstr.c:28:
getstr.c: In function 'getstr':
getstr.c:76:32: warning: comparison of integer expressions of different signedness: 'size_t' {aka 'long unsigned int'} and 'long int' [-Wsign-compare]
   76 |       assert(*n - nchars_avail == read_pos - *lineptr);
      |                                ^~
getstr.c:89:36: warning: comparison of integer expressions of different signedness: 'size_t' {aka 'long unsigned int'} and 'long int' [-Wsign-compare]
   89 |           assert(*n - nchars_avail == read_pos - *lineptr);
      |                                    ^~
make[2]: Leaving directory '/build/wol-0.7.1/lib'
make[1]: *** [Makefile:429: all-recursive] Error 1
make[1]: Leaving directory '/build/wol-0.7.1'
make: *** [Makefile:368: all] Error 2
```
(See that vexing `checking for ether_hostton... yes`?)
