From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] liblzf: use fedora's bootstrap.sh patch instead of checked in files
Date: Thu, 27 Feb 2025 23:09:41 +0000
Message-ID: <385666.patch.e89c7bd9be02@nixpkgs.nixlore.dev>
In-Reply-To: <385666@nixpkgs.nixlore.dev>
References: <385666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385666/commits/e89c7bd9be02e6b7aefe3f15c86223f152a9030b
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/liblzf/0001-shared_library.patch       | 38 -------------
 pkgs/by-name/li/liblzf/Makefile.am            | 18 ------
 pkgs/by-name/li/liblzf/package.nix            | 57 ++++++++++---------
 3 files changed, 31 insertions(+), 82 deletions(-)
 delete mode 100644 pkgs/by-name/li/liblzf/0001-shared_library.patch
 delete mode 100644 pkgs/by-name/li/liblzf/Makefile.am

diff --git a/pkgs/by-name/li/liblzf/0001-shared_library.patch b/pkgs/by-name/li/liblzf/0001-shared_library.patch
deleted file mode 100644
index 19da95c0a372..000000000000
--- a/pkgs/by-name/li/liblzf/0001-shared_library.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 58316a0..4db359a 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -1,4 +1,5 @@
--AC_INIT
-+# version from postPatch step
-+AC_INIT([liblzf], m4_esyscmd_s([cat VERSION]))
- AC_CONFIG_SRCDIR([lzfP.h])
- 
- AC_CONFIG_HEADER(config.h)
-@@ -6,10 +7,18 @@ AC_CONFIG_HEADER(config.h)
- AC_GNU_SOURCE
- AC_SYS_LARGEFILE
- AC_PROG_CC
--AC_PROG_RANLIB
- AC_PROG_INSTALL
- AC_HEADER_STDC
- 
-+AM_INIT_AUTOMAKE([-Wall -Werror foreign])
-+AM_PROG_AR
-+LT_INIT([])
-+
-+# Set libtool version from postPatch step
-+m4_define([LZF_VERSION_INFO], m4_include([VERSION_INFO]))
-+LZF_LT_VERSION_INFO="LZF_VERSION_INFO"
-+AC_SUBST([LZF_LT_VERSION_INFO])
-+
- AC_C_CONST
- AC_C_INLINE
- AC_CHECK_HEADERS(getopt.h)
-@@ -21,5 +30,5 @@ else
-    AC_MSG_RESULT(no gcc)
- fi
- 
--AC_CONFIG_FILES([Makefile])
-+AC_CONFIG_FILES([Makefile liblzf.pc])
- AC_OUTPUT
diff --git a/pkgs/by-name/li/liblzf/Makefile.am b/pkgs/by-name/li/liblzf/Makefile.am
deleted file mode 100644
index b95fb72a39b3..000000000000
--- a/pkgs/by-name/li/liblzf/Makefile.am
+++ /dev/null
@@ -1,18 +0,0 @@
-lib_LTLIBRARIES = liblzf.la
-liblzf_la_SOURCES = lzf_c.c lzf_d.c
-liblzf_la_LDFLAGS = -no-undefined -version-info @LZF_LT_VERSION_INFO@
-
-include_HEADERS = lzf.h lzfP.h
-
-bin_PROGRAMS = lzf
-lzf_SOURCES = lzf.c
-lzf_LDADD = liblzf.la
-
-# skip lzcat since it conflicts with lzma tool
-install-exec-hook:
-	cd $(DESTDIR)$(bindir) && $(LN_S) -f lzf unlzf
-
-pkgconfigdir = $(libdir)/pkgconfig
-pkgconfig_DATA = liblzf.pc
-
-EXTRA_DIST = README LICENSE Changes
diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
index 3bfd028b6ee3..6b6cee936dbe 100644
--- a/pkgs/by-name/li/liblzf/package.nix
+++ b/pkgs/by-name/li/liblzf/package.nix
@@ -3,11 +3,16 @@
   stdenv,
   autoreconfHook,
   fetchDebianPatch,
+  fetchpatch,
   fetchurl,
   pkg-config,
   testers,
   validatePkgConfig,
   writeText,
+
+  autoconf,
+  automake,
+  libtool,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblzf";
@@ -26,39 +31,38 @@ stdenv.mkDerivation (finalAttrs: {
       patch = "0001-Make-sure-that-the-library-is-linked-with-C-symbols.patch";
       hash = "sha256-Rgfp/TysRcEJaogOo/Xno+G4HZzj9Loa69DL43Bp1Ok=";
     })
-    # we patch configure.ac to enable libtool and add a pkg-config file
-    ./0001-shared_library.patch
+    (
+      let
+        name = "liblzf-3.6-autoconf-20140314.patch";
+      in
+      fetchpatch {
+        inherit name;
+        url = "https://src.fedoraproject.org/rpms/liblzf/raw/53da654eead51a24ac81a28e1b1c531eb1afab28/f/${name}";
+        hash = "sha256-rkhI8w0HV3fGiDfHiXBzrnxqGDE/Yo5ntePrsscMiyg=";
+        # relative = true;
+        # stripLen = 1;
+      }
+    )
   ];
 
   nativeBuildInputs = [
-    autoreconfHook
+    # autoreconfHook
+    autoconf
+    automake
+    libtool
     pkg-config
     validatePkgConfig
   ];
 
-  postPatch =
-    let
-      pkgConfigIn = writeText "liblzf.pc.in" ''
-        prefix=@prefix@
-        exec_prefix=@exec_prefix@
-        libdir=@libdir@
-        includedir=@includedir@
-
-        Name: ${finalAttrs.pname}
-        Description: ${finalAttrs.meta.description}
-        URL: ${finalAttrs.meta.homepage}
-        Version: @VERSION@
-        Libs: -L$${libdir} -llzf
-        Cflags: -I$${includedir}
-      '';
-      shlib_version = "1:0:0";
-    in
-    ''
-      echo "${finalAttrs.version}" > VERSION
-      echo "${shlib_version}" > VERSION_INFO
-      cp ${./Makefile.am} ./Makefile.am
-      cp ${pkgConfigIn} ./liblzf.pc.in
-    '';
+  preConfigure = ''
+    sh ./bootstrap.sh
+  '';
+
+  postInstall = ''
+    pushd $out/bin
+    ln -s lzf unlzf
+    popd
+  '';
 
   outputs = [
     "out"
@@ -68,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = {
     pkgConfigTest = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
+      version = "${finalAttrs.version}.0";
       versionCheck = true;
     };
 
