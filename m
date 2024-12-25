From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wol: fix build with GCC 14
Date: Wed, 25 Dec 2024 06:09:45 +0000
Message-ID: <368069.patch.d0ac072de9dc@nixpkgs.nixlore.dev>
In-Reply-To: <368069@nixpkgs.nixlore.dev>
References: <368069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368069/commits/d0ac072de9dc4856c5f2208282a9c9c55b1bb6c2
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wol/gcc-14.patch | 68 ++++++++++++++++++++++++++++++++
 pkgs/by-name/wo/wol/package.nix  |  9 ++++-
 2 files changed, 75 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/wo/wol/gcc-14.patch

diff --git a/pkgs/by-name/wo/wol/gcc-14.patch b/pkgs/by-name/wo/wol/gcc-14.patch
new file mode 100644
index 000000000000..4c5ec895b304
--- /dev/null
+++ b/pkgs/by-name/wo/wol/gcc-14.patch
@@ -0,0 +1,68 @@
+diff -Naur wol-0.7.1-orig/configure.ac wol-0.7.1/configure.ac
+--- wol-0.7.1-orig/configure.ac	2024-12-25 13:52:38.209314369 +0900
++++ wol-0.7.1/configure.ac	2024-12-25 14:49:28.351829162 +0900
+@@ -60,6 +60,14 @@
+ dnl check data types
+ AC_CHECK_SIZEOF(unsigned char, 1)
+ 
++
++dnl config.h.in defines defaults
++AC_DEFINE([HAVE_STRUCT_ETHER_ADDR], 0, [struct ether_addr])
++AC_DEFINE([HAVE_STRUCT_ETHER_ADDR_ETHER_ADDR_OCTET], 0, [struct ether_addr.ether_addr_octet])
++AC_DEFINE([HAVE_STRUCT_ETHER_ADDR_OCTET], 0, [struct ether_addr.octet])
++AC_DEFINE([HAVE_ETHER_HOSTTON], 0, [ether_hostton])
++
++
+ ether_includes=""
+ AC_CHECK_TYPE([struct ether_addr], , , [#include <netinet/ether.h>]) dnl Linux
+ if test "$ac_cv_type_struct_ether_addr" = "yes"; then
+@@ -241,13 +249,6 @@
+ dnl fi
+ 
+ 
+-dnl config.h.in defines
+-AC_DEFINE([HAVE_STRUCT_ETHER_ADDR], 0, [struct ether_addr])
+-AC_DEFINE([HAVE_STRUCT_ETHER_ADDR_ETHER_ADDR_OCTET], 0, [struct ether_addr.ether_addr_octet])
+-AC_DEFINE([HAVE_STRUCT_ETHER_ADDR_OCTET], 0, [struct ether_addr.octet])
+-AC_DEFINE([HAVE_ETHER_HOSTTON], 0, [ether_hostton])
+-
+-
+ dnl full featured warnings
+ CFLAGS="$CFLAGS -W -Wall -Wpointer-arith -Wimplicit-function-declaration"
+ 
+diff -Naur wol-0.7.1-orig/m4/getline.m4 wol-0.7.1/m4/getline.m4
+--- wol-0.7.1-orig/m4/getline.m4	2024-12-25 17:22:11.442627544 +0900
++++ wol-0.7.1/m4/getline.m4	2024-12-25 19:50:39.282552640 +0900
+@@ -27,7 +27,7 @@
+       if (!in)
+ 	return 1;
+       len = getline (&line, &siz, in);
+-      exit ((len == 4 && line && strcmp (line, "foo\n") == 0) ? 0 : 1);
++      return (len == 4 && line && strcmp (line, "foo\n") == 0) ? 0 : 1;
+     }
+     ], am_cv_func_working_getline=yes dnl The library version works.
+     , am_cv_func_working_getline=no dnl The library version does NOT work.
+diff -Naur wol-0.7.1-orig/m4/malloc.m4 wol-0.7.1/m4/malloc.m4
+--- wol-0.7.1-orig/m4/malloc.m4	2024-12-25 13:52:38.182314099 +0900
++++ wol-0.7.1/m4/malloc.m4	2024-12-25 14:31:34.627556193 +0900
+@@ -14,7 +14,7 @@
+ 
+  AC_CACHE_CHECK([for working malloc], jm_cv_func_working_malloc,
+   [AC_TRY_RUN([
+-    char *malloc ();
++    #include <stdlib.h>
+     int
+     main ()
+     {
+diff -Naur wol-0.7.1-orig/m4/realloc.m4 wol-0.7.1/m4/realloc.m4
+--- wol-0.7.1-orig/m4/realloc.m4	2024-12-25 13:52:38.185314129 +0900
++++ wol-0.7.1/m4/realloc.m4	2024-12-25 14:36:55.421560103 +0900
+@@ -14,7 +14,7 @@
+ 
+  AC_CACHE_CHECK([for working realloc], jm_cv_func_working_realloc,
+   [AC_TRY_RUN([
+-    char *realloc ();
++    #include <stdlib.h>
+     int
+     main ()
+     {
diff --git a/pkgs/by-name/wo/wol/package.nix b/pkgs/by-name/wo/wol/package.nix
index 31d64c88f06b..ffc0ff554326 100644
--- a/pkgs/by-name/wo/wol/package.nix
+++ b/pkgs/by-name/wo/wol/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  autoreconfHook,
   perl,
 }:
 
@@ -14,8 +15,12 @@ stdenv.mkDerivation rec {
     sha256 = "08i6l5lr14mh4n3qbmx6kyx7vjqvzdnh3j9yfvgjppqik2dnq270";
   };
 
-  # for pod2man in order to get a manpage
-  nativeBuildInputs = [ perl ];
+  patches = [ ./gcc-14.patch ];
+
+  nativeBuildInputs = [
+    perl # for pod2man in order to get a manpage
+    autoreconfHook # for the patch
+  ];
 
   enableParallelBuilding = true;
 
