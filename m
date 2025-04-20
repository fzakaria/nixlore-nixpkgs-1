From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gperf_3_0: remove, no users in `nixpkgs`
Date: Sun, 20 Apr 2025 05:27:20 +0000
Message-ID: <400261.patch.cff15fae198f@nixpkgs.nixlore.dev>
In-Reply-To: <400261@nixpkgs.nixlore.dev>
References: <400261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400261/commits/cff15fae198f031986cb7456f62d73c654618e75
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gperf/3.0.x.nix   | 53 -------------------
 .../tools/misc/gperf/gperf-ar-fix.patch       | 46 ----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 101 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/gperf/3.0.x.nix
 delete mode 100644 pkgs/development/tools/misc/gperf/gperf-ar-fix.patch

diff --git a/pkgs/development/tools/misc/gperf/3.0.x.nix b/pkgs/development/tools/misc/gperf/3.0.x.nix
deleted file mode 100644
index 9fb2caa7b845..000000000000
--- a/pkgs/development/tools/misc/gperf/3.0.x.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gperf";
-  version = "3.0.4";
-
-  src = fetchurl {
-    url = "mirror://gnu/gperf/gperf-${version}.tar.gz";
-    sha256 = "0gnnm8iqcl52m8iha3sxrzrl9mcyhg7lfrhhqgdn4zj00ji14wbn";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-  patches = [
-    ./gperf-ar-fix.patch
-    # Clang 16 defaults to C++17, which does not allow `register` as a storage class specifier.
-    ./gperf-c++17-register-fix.patch
-  ];
-
-  # Replace the conditional inclusion of `string.h` on VMS with unconditional inclusion on all
-  # platforms. Otherwise, clang 16 fails to build gperf due to use of undeclared library functions.
-  postPatch = ''
-    sed '/#ifdef VMS/{N;N;N;N;N;s/.*/#include <string.h>/}' -i lib/getopt.c
-  '';
-
-  meta = {
-    description = "Perfect hash function generator";
-    mainProgram = "gperf";
-
-    longDescription = ''
-      GNU gperf is a perfect hash function generator.  For a given
-      list of strings, it produces a hash function and hash table, in
-      form of C or C++ code, for looking up a value depending on the
-      input string.  The hash function is perfect, which means that
-      the hash table has no collisions, and the hash table lookup
-      needs a single string comparison only.
-
-      GNU gperf is highly customizable.  There are options for
-      generating C or C++ code, for emitting switch statements or
-      nested ifs instead of a hash table, and for tuning the algorithm
-      employed by gperf.
-    '';
-
-    license = lib.licenses.gpl3Plus;
-
-    homepage = "https://www.gnu.org/software/gperf/";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/misc/gperf/gperf-ar-fix.patch b/pkgs/development/tools/misc/gperf/gperf-ar-fix.patch
deleted file mode 100644
index 942d726d76ea..000000000000
--- a/pkgs/development/tools/misc/gperf/gperf-ar-fix.patch
+++ /dev/null
@@ -1,46 +0,0 @@
---- gperf-3.0.4/lib/configure.ac	2009-01-15 02:24:31.000000000 +0200
-+++ gperf-3.0.4.patched/lib/configure.ac	2018-11-29 06:37:20.968627533 +0300
-@@ -21,10 +21,12 @@
- 
- AC_PREREQ([2.60])
- AC_INIT([hash.cc])
-+m4_include([../aclocal.m4])
- AC_PROG_MAKE_SET
- dnl
- dnl           checks for programs
- dnl
-+AC_SUBST([AR])
- AC_PROG_CC
-                       dnl sets variable CC
- AC_PROG_CPP
---- gperf-3.0.4/lib/Makefile.in	2008-08-23 21:52:48.000000000 +0300
-+++ gperf-3.0.4.patched/lib/Makefile.in	2018-11-29 06:36:43.161998888 +0300
-@@ -41,7 +41,7 @@
- # Both C and C++ compiler
- OBJEXT = @OBJEXT@
- # Other
--AR = ar
-+AR = @AR@
- AR_FLAGS = rc
- RANLIB = @RANLIB@
- MV = mv
---- gperf-3.0.4/doc/configure.ac	2009-01-15 02:24:31.000000000 +0200
-+++ gperf-3.0.4.patched/doc/configure.ac	2018-11-29 06:36:00.961288421 +0300
-@@ -21,6 +21,7 @@
- 
- AC_PREREQ([2.60])
- AC_INIT([gperf.1])
-+m4_include([../aclocal.m4])
- PACKAGE=gperf
- AC_SUBST([PACKAGE])
- AC_PROG_MAKE_SET
---- gperf-3.0.4/src/configure.ac	2009-01-15 02:24:30.000000000 +0200
-+++ gperf-3.0.4.patched/src/configure.ac	2018-11-29 06:34:21.718576658 +0300
-@@ -21,6 +21,7 @@
- 
- AC_PREREQ([2.60])
- AC_INIT([main.cc])
-+m4_include([../aclocal.m4])
- AC_CONFIG_HEADER([config.h])
- AC_PROG_MAKE_SET
- dnl
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83f48cfe8b1f..6361e3d67038 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8399,8 +8399,6 @@ with pkgs;
   gradle = wrapGradle gradle-unwrapped "gradle-unwrapped";
 
   gperf = callPackage ../development/tools/misc/gperf { };
-  # 3.1 changed some parameters from int to size_t, leading to mismatches.
-  gperf_3_0 = callPackage ../development/tools/misc/gperf/3.0.x.nix { };
 
   griffe = with python3Packages; toPythonApplication griffe;
 
