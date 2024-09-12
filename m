From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lz4: 1.9.4 -> 1.10.0
Date: Thu, 12 Sep 2024 02:08:20 +0000
Message-ID: <341282.patch.adde4b71d336@nixpkgs.nixlore.dev>
In-Reply-To: <341282@nixpkgs.nixlore.dev>
References: <341282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341282/commits/adde4b71d336d7e3eb7ae64c29030ff27cb3c832
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Create-a-unified-lz4-target.patch    | 34 -------------------
 pkgs/tools/compression/lz4/default.nix        |  8 ++---
 2 files changed, 2 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/tools/compression/lz4/0001-Create-a-unified-lz4-target.patch

diff --git a/pkgs/tools/compression/lz4/0001-Create-a-unified-lz4-target.patch b/pkgs/tools/compression/lz4/0001-Create-a-unified-lz4-target.patch
deleted file mode 100644
index 4092d232a0a3..000000000000
--- a/pkgs/tools/compression/lz4/0001-Create-a-unified-lz4-target.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 14fca2e93bd783c0ad2362af6d69801c2073765d Mon Sep 17 00:00:00 2001
-From: Tobias Mayer <tobim@fastmail.fm>
-Date: Sun, 23 Jun 2024 20:16:00 +0200
-Subject: [PATCH] Create a unified lz4 target
-
-Includes changes from
-* https://github.com/lz4/lz4/pull/1372
-* https://github.com/lz4/lz4/pull/1413
----
- build/cmake/CMakeLists.txt | 8 ++++++++
- 1 file changed, 8 insertions(+)
-
-diff --git a/build/cmake/CMakeLists.txt b/build/cmake/CMakeLists.txt
-index eb7007b..07ddd2b 100644
---- a/build/cmake/CMakeLists.txt
-+++ b/build/cmake/CMakeLists.txt
-@@ -130,6 +130,14 @@ if(BUILD_STATIC_LIBS)
-     POSITION_INDEPENDENT_CODE ${LZ4_POSITION_INDEPENDENT_LIB})
-   list(APPEND LZ4_LIBRARIES_BUILT lz4_static)
- endif()
-+# Add unified target.
-+add_library(lz4 INTERFACE)
-+list(APPEND LZ4_LIBRARIES_BUILT lz4)
-+if(BUILD_SHARED_LIBS)
-+  target_link_libraries(lz4 INTERFACE lz4_shared)
-+else()
-+  target_link_libraries(lz4 INTERFACE lz4_static)
-+endif()
- 
- if(BUILD_STATIC_LIBS)
-   set(LZ4_LINK_LIBRARY lz4_static)
--- 
-2.45.1
-
diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
index 6b2c1a43b2fe..f729e9160427 100644
--- a/pkgs/tools/compression/lz4/default.nix
+++ b/pkgs/tools/compression/lz4/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lz4";
-  version = "1.9.4";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     repo = "lz4";
     owner = "lz4";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YiMCD3vvrG+oxBUghSrCmP2LAfAGZrEaKz0YoaQJhpI=";
+    hash = "sha256-/dG1n59SKBaEBg72pAWltAtVmJ2cXxlFFhP+klrkTos=";
   };
 
   nativeBuildInputs = [
@@ -23,10 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "dev" "lib" "man" "out" ];
 
-  patches = [
-    ./0001-Create-a-unified-lz4-target.patch
-  ];
-
   cmakeDir = "../build/cmake";
   cmakeBuildDir = "build-dist";
 
