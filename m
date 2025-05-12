From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autoconfCache: new hook
Date: Mon, 12 May 2025 17:28:35 +0000
Message-ID: <406509.patch.f8e2fc7c7efe@nixpkgs.nixlore.dev>
In-Reply-To: <406509@nixpkgs.nixlore.dev>
References: <406509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406509/commits/f8e2fc7c7efec1bd23bfaa8fe96e68c9ce928063
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hook provides environment variables containing results of autoconf checks
in current system, making other ./configure scripts to skip these checks,
reducing amount of time wasted on checking same facts about same compiler/libc
again and again.

See https://github.com/NixOS/nixpkgs/issues/172133
---
 pkgs/build-support/autoconf-cache/default.nix |  20 +++
 .../autoconf-cache/setup-hook.in              |   8 ++
 .../autoconf-cache/src/Makefile.am            |   3 +
 .../autoconf-cache/src/configure.ac           | 135 ++++++++++++++++++
 pkgs/build-support/autoconf-cache/src/empty.c |   0
 pkgs/top-level/all-packages.nix               |   2 +
 6 files changed, 168 insertions(+)
 create mode 100644 pkgs/build-support/autoconf-cache/default.nix
 create mode 100644 pkgs/build-support/autoconf-cache/setup-hook.in
 create mode 100644 pkgs/build-support/autoconf-cache/src/Makefile.am
 create mode 100644 pkgs/build-support/autoconf-cache/src/configure.ac
 create mode 100644 pkgs/build-support/autoconf-cache/src/empty.c

diff --git a/pkgs/build-support/autoconf-cache/default.nix b/pkgs/build-support/autoconf-cache/default.nix
new file mode 100644
index 000000000000..60e2cd2b22e7
--- /dev/null
+++ b/pkgs/build-support/autoconf-cache/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, gnulib, gettext, autoconf, automake, makeSetupHook }:
+let
+  cache = stdenv.mkDerivation {
+    name = "config.cache";
+    src = ./src;
+
+    nativeBuildInputs = [ gnulib gettext autoconf automake ];
+    buildPhase = ''
+      gnulib-tool --list | xargs gnulib-tool --import
+      autoreconf --install --force
+      ./configure --config-cache
+    '';
+    installPhase = ''
+      cp config.cache $out
+    '';
+  };
+in makeSetupHook {
+  name = "autoconf-cache";
+  substitutions = { inherit cache; };
+} ./setup-hook.in
diff --git a/pkgs/build-support/autoconf-cache/setup-hook.in b/pkgs/build-support/autoconf-cache/setup-hook.in
new file mode 100644
index 000000000000..fb850e0a5122
--- /dev/null
+++ b/pkgs/build-support/autoconf-cache/setup-hook.in
@@ -0,0 +1,8 @@
+autoconfCacheFiles+=(@cache@)
+preConfigureHooks+=(_autoconfCache)
+
+_autoconfCache() {
+	local cache=$(mktemp)
+	cat ${autoconfCacheFiles[@]} > "$cache"
+	configureFlagsArray+=("--cache-file=$cache")
+}
diff --git a/pkgs/build-support/autoconf-cache/src/Makefile.am b/pkgs/build-support/autoconf-cache/src/Makefile.am
new file mode 100644
index 000000000000..1970df5bf2e1
--- /dev/null
+++ b/pkgs/build-support/autoconf-cache/src/Makefile.am
@@ -0,0 +1,3 @@
+ACLOCAL_AMFLAGS = -I m4
+EXTRA_DIST = m4/gnulib-cache.m4
+SUBDIRS = lib po
diff --git a/pkgs/build-support/autoconf-cache/src/configure.ac b/pkgs/build-support/autoconf-cache/src/configure.ac
new file mode 100644
index 000000000000..f96b52c0204c
--- /dev/null
+++ b/pkgs/build-support/autoconf-cache/src/configure.ac
@@ -0,0 +1,135 @@
+dnl This is check-all script, based on one found in GNU Hello distribution.
+dnl Idea is that check as much as possible during build of this derivation
+dnl and reuse
+
+dnl Copyright (C) 2004-2019 Free Software Foundation, Inc.
+
+dnl This file is free software; as a special exception the author gives
+dnl unlimited permission to copy and/or distribute it, with or without
+dnl modifications, as long as this notice is preserved.
+dnl
+dnl This program is distributed in the hope that it will be useful, but
+dnl WITHOUT ANY WARRANTY, to the extent permitted by law; without even the
+dnl implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
+
+AC_INIT([Autoconf Cache], [current])
+
+dnl Must come before AM_INIT_AUTOMAKE.
+AC_CONFIG_AUX_DIR([build-aux])
+AM_INIT_AUTOMAKE([1.11.1 readme-alpha subdir-objects foreign])
+AC_CONFIG_HEADERS([config.h:config.in])dnl Keep filename to 8.3 for MS-DOS.
+AC_CONFIG_SRCDIR([empty.c])
+
+dnl Here comes all built-in check I found in Autoconf manual.
+
+AC_PROG_CC
+AC_PROG_AWK
+AC_PROG_GREP
+AC_PROG_EGREP
+AC_PROG_FGREP
+AC_PROG_INSTALL
+AC_PROG_MKDIR_P
+AC_PROG_LN_S
+AC_PROG_RANLIB
+AC_PROG_SED
+AC_PROG_CC_C_O
+AC_PROG_CPP
+
+gl_EARLY
+
+AC_C_BACKSLASH_A
+AC_C_CONST
+AC_C__GENERIC
+AC_C_RESTRICT
+AC_C_VOLATILE
+AC_C_INLINE
+AC_C_CHAR_UNSIGNED
+AC_C_STRINGIZE
+AC_C_FLEXIBLE_ARRAY_MEMBER
+AC_C_VARARRAYS
+AC_C_TYPEOF
+AC_C_PROTOTYPES
+
+AC_FUNC_ALLOCA
+AC_FUNC_CHOWN
+AC_FUNC_CLOSEDIR_VOID
+AC_FUNC_ERROR_AT_LINE
+AC_FUNC_FNMATCH
+AC_FUNC_FORK
+AC_FUNC_FSEEKO
+AC_FUNC_GETGROUPS
+AC_FUNC_GETMNTENT
+AC_FUNC_GETPGRP
+AC_FUNC_LSTAT_FOLLOWS_SLASHED_SYMLINK
+AC_FUNC_MALLOC
+AC_FUNC_MBRTOWC
+AC_FUNC_MEMCMP
+AC_FUNC_MKTIME
+AC_FUNC_MMAP
+AC_FUNC_OBSTACK
+AC_FUNC_REALLOC
+AC_FUNC_SELECT_ARGTYPES
+AC_FUNC_SETPGRP
+AC_FUNC_STAT
+AC_FUNC_LSTAT
+AC_FUNC_STRCOLL
+AC_FUNC_STRERROR_R
+AC_FUNC_STRFTIME
+AC_FUNC_STRTOD
+AC_FUNC_STRTOLD
+AC_FUNC_STRNLEN
+AC_FUNC_UTIME_NULL
+AC_FUNC_VPRINTF
+
+AC_CHECK_HEADER_STDBOOL
+AC_HEADER_ASSERT
+AC_HEADER_DIRENT
+AC_HEADER_MAJOR
+AC_HEADER_RESOLV
+AC_HEADER_STAT
+AC_HEADER_STDBOOL
+AC_HEADER_SYS_WAIT
+AC_HEADER_TIOCGWINSZ
+
+AC_STRUCT_DIRENT_D_INO
+AC_STRUCT_DIRENT_D_TYPE
+AC_STRUCT_ST_BLOCKS
+AC_STRUCT_TM
+AC_STRUCT_TIMEZONE
+
+AC_TYPE_GETGROUPS
+AC_TYPE_INT8_T
+AC_TYPE_INT16_T
+AC_TYPE_INT32_T
+AC_TYPE_INT64_T
+AC_TYPE_INTMAX_T
+AC_TYPE_INTPTR_T
+AC_TYPE_LONG_DOUBLE
+AC_TYPE_LONG_DOUBLE_WIDER
+AC_TYPE_LONG_LONG_INT
+AC_TYPE_MBSTATE_T
+AC_TYPE_MODE_T
+AC_TYPE_OFF_T
+AC_TYPE_PID_T
+AC_TYPE_SIZE_T
+AC_TYPE_SSIZE_T
+AC_TYPE_UID_T
+AC_TYPE_UINT8_T
+AC_TYPE_UINT16_T
+AC_TYPE_UINT32_T
+AC_TYPE_UINT64_T
+AC_TYPE_UINTMAX_T
+AC_TYPE_UINTPTR_T
+AC_TYPE_UNSIGNED_LONG_LONG_INT
+
+AC_OPENMP
+
+
+AM_CONDITIONAL([GL_GENERATE_TEXTSTYLE_H], [false])
+AM_GNU_GETTEXT_VERSION([0.18.1])
+AM_GNU_GETTEXT([external])
+
+gl_INIT
+
+AC_CONFIG_FILES([Makefile lib/Makefile])
+AC_OUTPUT
diff --git a/pkgs/build-support/autoconf-cache/src/empty.c b/pkgs/build-support/autoconf-cache/src/empty.c
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d3cfc1383c6..1dcf15cb828e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -225,6 +225,8 @@ with pkgs;
     } ../build-support/setup-hooks/autoreconf.sh
   ) { };
 
+  autoconfCache = callPackage ../build-support/autoconf-cache { };
+
   autoreconfHook264 = autoreconfHook.override {
     autoconf = autoconf264;
     automake = automake111x;
