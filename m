From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gettext: remove dead patch causing failures on BSDs
Date: Fri, 29 Nov 2024 04:31:44 +0000
Message-ID: <360044.patch.3f2884a2867e@nixpkgs.nixlore.dev>
In-Reply-To: <360044@nixpkgs.nixlore.dev>
References: <360044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360044/commits/3f2884a2867e13c317648d14781f979065cfbabd
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/gettext/default.nix | 11 +---
 .../libraries/gettext/fix-getcwd-clang.patch  | 63 -------------------
 2 files changed, 1 insertion(+), 73 deletions(-)
 delete mode 100644 pkgs/development/libraries/gettext/fix-getcwd-clang.patch

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index 2a69b5702172..0518a40c2930 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -19,16 +19,7 @@ stdenv.mkDerivation rec {
     # fix reproducibile output, in particular in the grub2 build
     # https://savannah.gnu.org/bugs/index.php?59658
     ./0001-msginit-Do-not-use-POT-Creation-Date.patch
-  ]
-    # An accidental inclusion in https://marc.info/?l=glibc-alpha&m=150511271003225&w=2
-    # resulted in a getcwd prototype to be added in when it isn't needed.
-    # Clang does not like this unless the "overridable" attribute was appied.
-    # Since we don't need to redeclare getcwd, we can just remove it.
-    #
-    # Issue: https://github.com/NixOS/nixpkgs/issues/348658
-    # Fixed in https://github.com/autotools-mirror/gettext/commit/cb2c1486336462c8180f487221181ee798b0e73e
-    # Remove in 0.22.5 upgrade.
-    ++ lib.optional (stdenv.cc.isClang && !stdenv.targetPlatform.isDarwin) ./fix-getcwd-clang.patch;
+  ];
 
   outputs = [ "out" "man" "doc" "info" ];
 
diff --git a/pkgs/development/libraries/gettext/fix-getcwd-clang.patch b/pkgs/development/libraries/gettext/fix-getcwd-clang.patch
deleted file mode 100644
index ae253b3cd0ec..000000000000
--- a/pkgs/development/libraries/gettext/fix-getcwd-clang.patch
+++ /dev/null
@@ -1,63 +0,0 @@
-From cb2c1486336462c8180f487221181ee798b0e73e Mon Sep 17 00:00:00 2001
-From: Bruno Haible <bruno@clisp.org>
-Date: Thu, 9 Feb 2023 16:58:20 +0100
-Subject: [PATCH] Fix compilation errors with ISO C 23 compilers.
-
-* gettext-runtime/intl/dcigettext.c (getwd, getcwd): Assume a declaration in the
-system header files.
-* gettext-runtime/intl/gettextP.h (SWAP): Drop K&C compatibility.
----
- gettext-runtime/intl/dcigettext.c | 5 +----
- gettext-runtime/intl/gettextP.h   | 7 +------
- 2 files changed, 2 insertions(+), 10 deletions(-)
-
-diff --git a/gettext-runtime/intl/dcigettext.c b/gettext-runtime/intl/dcigettext.c
-index e7cb9b962..666a624b0 100644
---- a/gettext-runtime/intl/dcigettext.c
-+++ b/gettext-runtime/intl/dcigettext.c
-@@ -1,5 +1,5 @@
- /* Implementation of the internal dcigettext function.
--   Copyright (C) 1995-2020 Free Software Foundation, Inc.
-+   Copyright (C) 1995-2023 Free Software Foundation, Inc.
- 
-    This program is free software: you can redistribute it and/or modify
-    it under the terms of the GNU Lesser General Public License as published by
-@@ -139,13 +139,10 @@ extern int errno;
- # define tfind __tfind
- #else
- # if !defined HAVE_GETCWD
--char *getwd ();
- #  define getcwd(buf, max) getwd (buf)
- # else
- #  if VMS
- #   define getcwd(buf, max) (getcwd) (buf, max, 0)
--#  else
--char *getcwd ();
- #  endif
- # endif
- # ifndef HAVE_STPCPY
-diff --git a/gettext-runtime/intl/gettextP.h b/gettext-runtime/intl/gettextP.h
-index bb00555ee..536e8bd43 100644
---- a/gettext-runtime/intl/gettextP.h
-+++ b/gettext-runtime/intl/gettextP.h
-@@ -1,5 +1,5 @@
- /* Header describing internals of libintl library.
--   Copyright (C) 1995-2020 Free Software Foundation, Inc.
-+   Copyright (C) 1995-2023 Free Software Foundation, Inc.
-    Written by Ulrich Drepper <drepper@cygnus.com>, 1995.
- 
-    This program is free software: you can redistribute it and/or modify
-@@ -113,12 +113,7 @@ extern char *libintl_dcigettext (const char *__domainname,
- # define SWAP(i) bswap_32 (i)
- #else
- static inline nls_uint32
--# ifdef __cplusplus
- SWAP (nls_uint32 i)
--# else
--SWAP (i)
--     nls_uint32 i;
--# endif
- {
-   return (i << 24) | ((i & 0xff00) << 8) | ((i >> 8) & 0xff00) | (i >> 24);
- }
-
