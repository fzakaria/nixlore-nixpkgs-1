From: "Walter Huf" <hufman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-studio: use fetchpatch to fix arm64 cmake
Date: Mon, 18 Dec 2023 16:21:11 +0000
Message-ID: <275221.patch.d838162cfbe8@nixpkgs.nixlore.dev>
In-Reply-To: <275221@nixpkgs.nixlore.dev>
References: <275221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275221/commits/d838162cfbe8934cea730c165e2e47eda1849175
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/default.nix  |  7 ++++++-
 .../video/obs-studio/fix-arm64-cmake.patch      | 17 -----------------
 2 files changed, 6 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/fix-arm64-cmake.patch

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 0fd2f11900fd..29bb90a9dd8d 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -96,7 +96,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
 
     # Fix libobs.pc for plugins on non-x86 systems
-    ./fix-arm64-cmake.patch
+    (fetchpatch {
+      name = "fix-arm64-cmake.patch";
+      url = "https://git.alpinelinux.org/aports/plain/community/obs-studio/broken-config.patch?id=a92887564dcc65e07b6be8a6224fda730259ae2b";
+      hash = "sha256-yRSw4VWDwMwysDB3Hw/tsmTjEQUhipvrVRQcZkbtuoI=";
+      includes = [ "*/CompilerConfig.cmake" ];
+    })
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/video/obs-studio/fix-arm64-cmake.patch b/pkgs/applications/video/obs-studio/fix-arm64-cmake.patch
deleted file mode 100644
index 5f5a0553a0e1..000000000000
--- a/pkgs/applications/video/obs-studio/fix-arm64-cmake.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-Workaround for https://github.com/obsproject/obs-studio/issues/7972
-Based on https://git.alpinelinux.org/aports/tree/community/obs-studio/broken-config.patch?id=a92887564dcc65e07b6be8a6224fda730259ae2b
-
-diff --git a/cmake/Modules/CompilerConfig.cmake b/cmake/Modules/CompilerConfig.cmake
-index 41c56da..0535724 100644
---- a/cmake/Modules/CompilerConfig.cmake
-+++ b/cmake/Modules/CompilerConfig.cmake
-@@ -163,8 +163,7 @@ else()
-     check_c_compiler_flag("-fopenmp-simd" C_COMPILER_SUPPORTS_OPENMP_SIMD)
-     check_cxx_compiler_flag("-fopenmp-simd" CXX_COMPILER_SUPPORTS_OPENMP_SIMD)
-     set(ARCH_SIMD_FLAGS
--        -DSIMDE_ENABLE_OPENMP "$<$<AND:$<COMPILE_LANGUAGE:C>,$<BOOL:C_COMPILER_SUPPORTS_OPENMP_SIMD>>:-fopenmp-simd>"
--        "$<$<AND:$<COMPILE_LANGUAGE:CXX>,$<BOOL:CXX_COMPILER_SUPPORTS_OPENMP_SIMD>>:-fopenmp-simd>")
-+        -DSIMDE_ENABLE_OPENMP -fopenmp-simd)
-   endif()
- endif()
-
