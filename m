From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_saga:_9.7.2_=E2=86=92_9.8.1?=
Date: Sat, 28 Jun 2025 20:33:18 +0000
Message-ID: <420838.patch.08ad72526a75@nixpkgs.nixlore.dev>
In-Reply-To: <420838@nixpkgs.nixlore.dev>
References: <420838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420838/commits/08ad72526a75bab8020a59df7d34e06a82a07191
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saga/darwin-patch-1.patch | 30 -----------------------
 pkgs/by-name/sa/saga/darwin-patch-2.patch | 24 ------------------
 pkgs/by-name/sa/saga/package.nix          | 12 ++-------
 3 files changed, 2 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/sa/saga/darwin-patch-1.patch
 delete mode 100644 pkgs/by-name/sa/saga/darwin-patch-2.patch

diff --git a/pkgs/by-name/sa/saga/darwin-patch-1.patch b/pkgs/by-name/sa/saga/darwin-patch-1.patch
deleted file mode 100644
index 224a66204aca..000000000000
--- a/pkgs/by-name/sa/saga/darwin-patch-1.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-commit 3bbd15676dfc077d7836e9d51810c1d6731f5789
-Author: Palmer Cox <p@lmercox.com>
-Date:   Sun Feb 23 16:41:18 2025 -0500
-
-    Fix copy/paste error in FindPostgres.cmake
-    
-    In f51c6b1513e312002c108fe87d26e33c48671406, EXEC_PROGRAM was changed to
-    execute_process. As part of that, it looks like the second and third
-    invocations were accidentally changed.
-
-diff --git a/saga-gis/cmake/modules/FindPostgres.cmake b/saga-gis/cmake/modules/FindPostgres.cmake
-index f22806fd9..a4b6ec9ac 100644
---- a/cmake/modules/FindPostgres.cmake
-+++ b/cmake/modules/FindPostgres.cmake
-@@ -77,13 +77,13 @@ ELSE(WIN32)
-       SET(POSTGRES_INCLUDE_DIR ${PG_TMP} CACHE STRING INTERNAL)
- 
-       # set LIBRARY_DIR
--      execute_process(COMMAND ${POSTGRES_CONFIG} --includedir
-+      execute_process(COMMAND ${POSTGRES_CONFIG} --libdir
-         OUTPUT_VARIABLE PG_TMP
-         OUTPUT_STRIP_TRAILING_WHITESPACE)
-       IF (APPLE)
-         SET(POSTGRES_LIBRARY ${PG_TMP}/libpq.dylib CACHE STRING INTERNAL)
-       ELSEIF (CYGWIN)
--        execute_process(COMMAND ${POSTGRES_CONFIG} --includedir
-+        execute_process(COMMAND ${POSTGRES_CONFIG} --libs
-           OUTPUT_VARIABLE PG_TMP
-           OUTPUT_STRIP_TRAILING_WHITESPACE)
- 
diff --git a/pkgs/by-name/sa/saga/darwin-patch-2.patch b/pkgs/by-name/sa/saga/darwin-patch-2.patch
deleted file mode 100644
index af601923d6ef..000000000000
--- a/pkgs/by-name/sa/saga/darwin-patch-2.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-commit eb69f594ec439309432e87834bead5276b7dbc9b
-Author: Palmer Cox <p@lmercox.com>
-Date:   Sun Feb 23 16:45:34 2025 -0500
-
-    On Apple, use FIND_LIBRARY to locate libpq
-    
-    I think FIND_LIBRARY() is better than just relying on what pg_config
-    said its libdir was, since, depending on how libpq was installed, it may
-    or may not be in that directory. If its not, FIND_LIBRARY() is able to
-    find it in other locations.
-
-diff --git a/saga-gis/cmake/modules/FindPostgres.cmake b/saga-gis/cmake/modules/FindPostgres.cmake
-index a4b6ec9ac..65e7ac69b 100644
---- a/cmake/modules/FindPostgres.cmake
-+++ b/cmake/modules/FindPostgres.cmake
-@@ -81,7 +81,7 @@ ELSE(WIN32)
-         OUTPUT_VARIABLE PG_TMP
-         OUTPUT_STRIP_TRAILING_WHITESPACE)
-       IF (APPLE)
--        SET(POSTGRES_LIBRARY ${PG_TMP}/libpq.dylib CACHE STRING INTERNAL)
-+        FIND_LIBRARY(POSTGRES_LIBRARY NAMES pq libpq PATHS ${PG_TMP})
-       ELSEIF (CYGWIN)
-         execute_process(COMMAND ${POSTGRES_CONFIG} --libs
-           OUTPUT_VARIABLE PG_TMP
diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index 4dec9b726133..5dcfabab65dd 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -33,23 +33,15 @@
 
 stdenv.mkDerivation rec {
   pname = "saga";
-  version = "9.7.2";
+  version = "9.8.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/saga-gis/saga-${version}.tar.gz";
-    hash = "sha256-1nWpFGRBS49uzKl7m/4YWFI+3lvm2zKByYpR9llxsgY=";
+    hash = "sha256-NCNeTxR4eWMJ3OHcBEQ2MZky9XiEExPscGhriDvXYf8=";
   };
 
   sourceRoot = "saga-${version}/saga-gis";
 
-  patches = [
-    # Patches from https://sourceforge.net/p/saga-gis/code/merge-requests/38/.
-    # These are needed to fix building on Darwin (technically the first is not
-    # required, but the second doesn't apply without it).
-    ./darwin-patch-1.patch
-    ./darwin-patch-2.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     wrapGAppsHook3
