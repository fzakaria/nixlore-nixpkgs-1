From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtiff: fix static (properly)
Date: Tue, 04 Feb 2025 09:58:21 +0000
Message-ID: <379305.patch.83ccb8686115@nixpkgs.nixlore.dev>
In-Reply-To: <379305@nixpkgs.nixlore.dev>
References: <379305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379305/commits/83ccb86861153e02d6301f2f6093488c8409c234
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing this was a very confusing time, and the wrong version of the
patch ended up getting applied, which did not actually fix static.
Swap it out for the accepted upstream patch.
---
 pkgs/by-name/li/libtiff/package.nix  |  8 ++++++-
 pkgs/by-name/li/libtiff/static.patch | 36 ----------------------------
 2 files changed, 7 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/li/libtiff/static.patch

diff --git a/pkgs/by-name/li/libtiff/package.nix b/pkgs/by-name/li/libtiff/package.nix
index 03564fced802..49d39705ef79 100644
--- a/pkgs/by-name/li/libtiff/package.nix
+++ b/pkgs/by-name/li/libtiff/package.nix
@@ -43,7 +43,13 @@ stdenv.mkDerivation (finalAttrs: {
     # libc++abi 11 has an `#include <version>`, this picks up files name
     # `version` in the project's include paths
     ./rename-version.patch
-    ./static.patch
+
+    # https://gitlab.com/libtiff/libtiff/-/merge_requests/685
+    (fetchpatch {
+      name = "static.patch";
+      url = "https://gitlab.com/libtiff/libtiff/-/commit/e6f3d60187a699507d6c85c5c63a8f258d8b8ebc.patch";
+      hash = "sha256-TZE7nyOPojxnR9/jiZbv2LgKS2Yz+Db9lbLgeefrQsc=";
+    })
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/li/libtiff/static.patch b/pkgs/by-name/li/libtiff/static.patch
deleted file mode 100644
index 0eecc5d149b8..000000000000
--- a/pkgs/by-name/li/libtiff/static.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From ed5fcc718075021fe670daee6dd426a5e12d6842 Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Thu, 19 Dec 2024 16:51:51 +0100
-Subject: [PATCH] Fix name of Lerc package
-
-Lerc calls its CMake package "Lerc", not "LERC".  This meant that,
-even if building libtiff with -DCMAKE_FIND_PACKAGE_PREFER_CONFIG=ON,
-Lerc's CMake files wouldn't be used as intended.
-
-Link: https://gitlab.com/libtiff/libtiff/-/merge_requests/686
----
- cmake/{FindLERC.cmake => FindLerc.cmake} | 0
- cmake/LERCCodec.cmake                    | 2 +-
- 2 files changed, 1 insertion(+), 1 deletion(-)
- rename cmake/{FindLERC.cmake => FindLerc.cmake} (100%)
-
-diff --git a/cmake/FindLERC.cmake b/cmake/FindLerc.cmake
-similarity index 100%
-rename from cmake/FindLERC.cmake
-rename to cmake/FindLerc.cmake
-diff --git a/cmake/LERCCodec.cmake b/cmake/LERCCodec.cmake
-index 54504ca1..237f8d7e 100644
---- a/cmake/LERCCodec.cmake
-+++ b/cmake/LERCCodec.cmake
-@@ -25,7 +25,7 @@
- 
- # libLerc
- set(LERC_SUPPORT FALSE)
--find_package(LERC)
-+find_package(Lerc)
- option(lerc "use libLerc (required for LERC compression)" ${LERC_FOUND})
- if (lerc AND LERC_FOUND AND ZIP_SUPPORT)
-     set(LERC_SUPPORT TRUE)
--- 
-2.47.0
-
