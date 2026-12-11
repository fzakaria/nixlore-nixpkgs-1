From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neural-amp-modeler-lv2: fix build with CMake 4.5
Date: Fri, 11 Dec 2026 13:31:34 +0000
Message-ID: <600801.patch.55d69f105bc3@nixpkgs.nixlore.dev>
In-Reply-To: <600801@nixpkgs.nixlore.dev>
References: <600801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600801/commits/55d69f105bc32a4be81ac8f4b2fdaa3f88cef170
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit c3c3d5893ef67c178a81e1626734b8b8af37c369)
---
 ...uralaudio-fix-cmake-4.5-source-group.patch | 39 +++++++++++++++++++
 .../ne/neural-amp-modeler-lv2/package.nix     | 12 ++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ne/neural-amp-modeler-lv2/neuralaudio-fix-cmake-4.5-source-group.patch

diff --git a/pkgs/by-name/ne/neural-amp-modeler-lv2/neuralaudio-fix-cmake-4.5-source-group.patch b/pkgs/by-name/ne/neural-amp-modeler-lv2/neuralaudio-fix-cmake-4.5-source-group.patch
new file mode 100644
index 000000000000..a2f8f7eb6a16
--- /dev/null
+++ b/pkgs/by-name/ne/neural-amp-modeler-lv2/neuralaudio-fix-cmake-4.5-source-group.patch
@@ -0,0 +1,39 @@
+From 333492e46e16603a04bf6045beb82c6703a78972 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Tue, 24 Nov 2026 04:28:01 -0300
+Subject: [PATCH] Fix source_group() calls for CMake 4.5
+
+source_group() has no positional directory argument when FILES is used.
+Older CMake versions ignored it, CMake 4.5 rejects it.
+---
+ NeuralAudio/CMakeLists.txt     | 6 +++---
+ NeuralAudioCAPI/CMakeLists.txt | 2 +-
+ 2 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/deps/NeuralAudio/NeuralAudio/CMakeLists.txt b/deps/NeuralAudio/NeuralAudio/CMakeLists.txt
+index 4626e7a..8487797 100644
+--- a/deps/NeuralAudio/NeuralAudio/CMakeLists.txt
++++ b/deps/NeuralAudio/NeuralAudio/CMakeLists.txt
+@@ -187,6 +187,6 @@ add_subdirectory(../deps/RTNeural RTNeural)
+ add_subdirectory(../deps/math_approx math_approx)
+ target_link_libraries(NeuralAudio LINK_PUBLIC RTNeural math_approx)
+ 
+-source_group(NeuralAudio ${CMAKE_CURRENT_SOURCE_DIR} FILES ${SOURCES})
+-source_group(NAM ${CMAKE_CURRENT_SOURCE_DIR} FILES ${NAM_SOURCES})
+-source_group(RTNeural-NAM ${CMAKE_CURRENT_SOURCE_DIR} FILES ${RTNEURAL_WN_SOURCES})
++source_group(NeuralAudio FILES ${SOURCES})
++source_group(NAM FILES ${NAM_SOURCES})
++source_group(RTNeural-NAM FILES ${RTNEURAL_WN_SOURCES})
+diff --git a/deps/NeuralAudio/NeuralAudioCAPI/CMakeLists.txt b/deps/NeuralAudio/NeuralAudioCAPI/CMakeLists.txt
+index c21731d..2152b1f 100644
+--- a/deps/NeuralAudio/NeuralAudioCAPI/CMakeLists.txt
++++ b/deps/NeuralAudio/NeuralAudioCAPI/CMakeLists.txt
+@@ -8,4 +8,4 @@ include_directories(NeuralAudioCAPI ../NeuralAudio)
+ 
+ target_link_libraries(NeuralAudioCAPI PRIVATE NeuralAudio)
+ 
+-source_group(NeuralAudioCAPI ${CMAKE_CURRENT_SOURCE_DIR} FILES ${SOURCES})
++source_group(NeuralAudioCAPI FILES ${SOURCES})
+-- 
+2.56.0
+
diff --git a/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix b/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
index 3d9ad185c065..c1aea9393288 100644
--- a/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
+++ b/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -16,6 +17,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TkynGmhwnkTqieJNuC+H2rDgxYZ9IFvqukfmtbSj790=";
   };
 
+  patches = [
+    # CMake 4.5 rejects the extra argument to source_group()
+    (fetchpatch {
+      url = "https://github.com/mikeoliphant/neural-amp-modeler-lv2/commit/20824db7c52f1d366bebd5c37b2d67b0efa96474.patch";
+      hash = "sha256-t1WEAR9rCVAqS1skrPk848a33KRoq+xa/8umvVNds0o=";
+    })
+    # Same fix for the NeuralAudio submodule, backported to the pinned revision:
+    # https://github.com/mikeoliphant/NeuralAudio/commit/ca7abf790d6b07e33768dae38252c4234e5cb9e5
+    ./neuralaudio-fix-cmake-4.5-source-group.patch
+  ];
+
   nativeBuildInputs = [
     cmake
   ];
