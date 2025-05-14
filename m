From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tbb_2021_11_0: fix static builds
Date: Wed, 14 May 2025 01:16:43 +0000
Message-ID: <406905.patch.b900e0e0026e@nixpkgs.nixlore.dev>
In-Reply-To: <406905@nixpkgs.nixlore.dev>
References: <406905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406905/commits/b900e0e0026e12ca56827653301224df8ff7aa51
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nix/issues/13160

This is a backport of https://github.com/uxlfoundation/oneTBB/pull/1248

(cherry picked from commit 34187977a179e88344d15e86455d8885c91f4b09)
---
 pkgs/development/libraries/tbb/default.nix    |  3 ++
 ...ke-threads-threads-target-for-static.patch | 34 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/tbb/patches/fix-cmake-threads-threads-target-for-static.patch

diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
index 12d70364bd54..5e3b35293e9c 100644
--- a/pkgs/development/libraries/tbb/default.nix
+++ b/pkgs/development/libraries/tbb/default.nix
@@ -50,6 +50,9 @@ stdenv.mkDerivation rec {
       url = "https://patch-diff.githubusercontent.com/raw/uxlfoundation/oneTBB/pull/1696.patch";
       hash = "sha256-yjX2FkOK8bz29a/XSA7qXgQw9lxzx8VIgEBREW32NN4=";
     })
+    # Fix Threads::Threads target for static from https://github.com/oneapi-src/oneTBB/pull/1248
+    # This is a conflict-resolved cherry-pick of the above PR to due to formatting differences.
+    ./patches/fix-cmake-threads-threads-target-for-static.patch
   ];
 
   # Fix build with modern gcc
diff --git a/pkgs/development/libraries/tbb/patches/fix-cmake-threads-threads-target-for-static.patch b/pkgs/development/libraries/tbb/patches/fix-cmake-threads-threads-target-for-static.patch
new file mode 100644
index 000000000000..5fdf4434abd2
--- /dev/null
+++ b/pkgs/development/libraries/tbb/patches/fix-cmake-threads-threads-target-for-static.patch
@@ -0,0 +1,34 @@
+From b42f074a724a41d2369a94283a2e94190d0cbb44 Mon Sep 17 00:00:00 2001
+From: Liam Keegan <liam@keegan.ch>
+Date: Fri, 10 Nov 2023 09:08:42 +0100
+Subject: [PATCH] Fix CMake "Threads::Threads target not found" issue for
+ static builds (#1248)
+
+- add `Threads` dependency to installed CMake config for static builds only
+- based on #912 by @p12tic including reviewer comments from @ilya-lavrenov and @isaevil
+- resolves #1145
+
+Signed-off-by: Liam Keegan <liam@keegan.ch>
+(cherry picked from commit 12ceae12138af08845b3e8c369b24527346fe99e)
+---
+ CMakeLists.txt | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 16ee29ed..0bc39a52 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -265,6 +265,10 @@ else()
+             COMPONENT devel)
+     file(WRITE ${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake
+                "include(\${CMAKE_CURRENT_LIST_DIR}/${PROJECT_NAME}Targets.cmake)\n")
++        if (NOT BUILD_SHARED_LIBS)
++            file(APPEND ${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake
++                       "include(CMakeFindDependencyMacro)\nfind_dependency(Threads)\n")
++        endif()
+ 
+     write_basic_package_version_file("${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
+                                      COMPATIBILITY AnyNewerVersion)
+-- 
+2.49.0
+
