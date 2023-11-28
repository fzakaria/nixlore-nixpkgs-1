From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libsForQt5.libopenshot: migrate to libraries
Date: Tue, 28 Nov 2023 20:02:33 +0000
Message-ID: <270726.patch.047d0f2c4cf6@nixpkgs.nixlore.dev>
In-Reply-To: <270726@nixpkgs.nixlore.dev>
References: <270726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270726/commits/047d0f2c4cf6e36efa4757ddb626a0f0fea4176b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libopenshot/0001-link-magickcore.diff     | 12 ---
 .../video/openshot-qt/libopenshot/default.nix | 87 -------------------
 .../libopenshot/0001-link-magickcore.diff     | 12 +++
 .../libraries/libopenshot/default.nix         | 87 +++++++++++++++++++
 pkgs/top-level/qt5-packages.nix               |  2 +-
 5 files changed, 100 insertions(+), 100 deletions(-)
 delete mode 100644 pkgs/applications/video/openshot-qt/libopenshot/0001-link-magickcore.diff
 delete mode 100644 pkgs/applications/video/openshot-qt/libopenshot/default.nix
 create mode 100644 pkgs/development/libraries/libopenshot/0001-link-magickcore.diff
 create mode 100644 pkgs/development/libraries/libopenshot/default.nix

diff --git a/pkgs/applications/video/openshot-qt/libopenshot/0001-link-magickcore.diff b/pkgs/applications/video/openshot-qt/libopenshot/0001-link-magickcore.diff
deleted file mode 100644
index e5055d3f3089..000000000000
--- a/pkgs/applications/video/openshot-qt/libopenshot/0001-link-magickcore.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -Naur source/src/CMakeLists.txt source-new/src/CMakeLists.txt
---- source/src/CMakeLists.txt	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/src/CMakeLists.txt	2023-11-30 09:39:45.442332463 -0300
-@@ -231,7 +231,7 @@
-     target_compile_definitions(openshot PUBLIC USE_IMAGEMAGICK=1)
- 
-     # Link with ImageMagick library
--    target_link_libraries(openshot PUBLIC ImageMagick::Magick++)
-+    target_link_libraries(openshot PUBLIC ImageMagick::Magick++ ImageMagick::MagickCore)
- 
-     set(HAVE_IMAGEMAGICK TRUE CACHE BOOL "Building with ImageMagick support" FORCE)
-     mark_as_advanced(HAVE_IMAGEMAGICK)
diff --git a/pkgs/applications/video/openshot-qt/libopenshot/default.nix b/pkgs/applications/video/openshot-qt/libopenshot/default.nix
deleted file mode 100644
index 4622dabb2983..000000000000
--- a/pkgs/applications/video/openshot-qt/libopenshot/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, alsa-lib
-, cmake
-, cppzmq
-, doxygen
-, ffmpeg
-, imagemagick
-, jsoncpp
-, libopenshot-audio
-, llvmPackages
-, pkg-config
-, python3
-, qtbase
-, qtmultimedia
-, swig
-, zeromq
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libopenshot";
-  version = "0.3.2";
-
-  src = fetchFromGitHub {
-    owner = "OpenShot";
-    repo = "libopenshot";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-axFGNq+Kg8atlaSlG8EKvxj/FwLfpDR8/e4otmnyosM=";
-  };
-
-  patches = lib.optionals stdenv.isDarwin [
-    # Darwin requires both Magick++ and MagickCore for a successful linkage
-    ./0001-link-magickcore.diff
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    pkg-config
-    swig
-  ];
-
-  buildInputs = [
-    cppzmq
-    ffmpeg
-    imagemagick
-    jsoncpp
-    libopenshot-audio
-    python3
-    qtbase
-    qtmultimedia
-    zeromq
-  ] ++ lib.optionals stdenv.isLinux [
-    alsa-lib
-  ] ++ lib.optionals stdenv.isDarwin [
-    llvmPackages.openmp
-  ];
-
-  strictDeps = true;
-
-  dontWrapQtApps = true;
-
-  doCheck = true;
-
-  cmakeFlags = [
-    (lib.cmakeBool "ENABLE_RUBY" false)
-    (lib.cmakeOptionType "filepath" "PYTHON_MODULE_PATH" python3.sitePackages)
-  ];
-
-  passthru = {
-    inherit libopenshot-audio;
-  };
-
-  meta = {
-    homepage = "http://openshot.org/";
-    description = "Free, open-source video editor library";
-    longDescription = ''
-      OpenShot Library (libopenshot) is an open-source project dedicated to
-      delivering high quality video editing, animation, and playback solutions
-      to the world. API currently supports C++, Python, and Ruby.
-    '';
-    license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/development/libraries/libopenshot/0001-link-magickcore.diff b/pkgs/development/libraries/libopenshot/0001-link-magickcore.diff
new file mode 100644
index 000000000000..e5055d3f3089
--- /dev/null
+++ b/pkgs/development/libraries/libopenshot/0001-link-magickcore.diff
@@ -0,0 +1,12 @@
+diff -Naur source/src/CMakeLists.txt source-new/src/CMakeLists.txt
+--- source/src/CMakeLists.txt	1969-12-31 21:00:01.000000000 -0300
++++ source-new/src/CMakeLists.txt	2023-11-30 09:39:45.442332463 -0300
+@@ -231,7 +231,7 @@
+     target_compile_definitions(openshot PUBLIC USE_IMAGEMAGICK=1)
+ 
+     # Link with ImageMagick library
+-    target_link_libraries(openshot PUBLIC ImageMagick::Magick++)
++    target_link_libraries(openshot PUBLIC ImageMagick::Magick++ ImageMagick::MagickCore)
+ 
+     set(HAVE_IMAGEMAGICK TRUE CACHE BOOL "Building with ImageMagick support" FORCE)
+     mark_as_advanced(HAVE_IMAGEMAGICK)
diff --git a/pkgs/development/libraries/libopenshot/default.nix b/pkgs/development/libraries/libopenshot/default.nix
new file mode 100644
index 000000000000..4622dabb2983
--- /dev/null
+++ b/pkgs/development/libraries/libopenshot/default.nix
@@ -0,0 +1,87 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, alsa-lib
+, cmake
+, cppzmq
+, doxygen
+, ffmpeg
+, imagemagick
+, jsoncpp
+, libopenshot-audio
+, llvmPackages
+, pkg-config
+, python3
+, qtbase
+, qtmultimedia
+, swig
+, zeromq
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libopenshot";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "OpenShot";
+    repo = "libopenshot";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-axFGNq+Kg8atlaSlG8EKvxj/FwLfpDR8/e4otmnyosM=";
+  };
+
+  patches = lib.optionals stdenv.isDarwin [
+    # Darwin requires both Magick++ and MagickCore for a successful linkage
+    ./0001-link-magickcore.diff
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    pkg-config
+    swig
+  ];
+
+  buildInputs = [
+    cppzmq
+    ffmpeg
+    imagemagick
+    jsoncpp
+    libopenshot-audio
+    python3
+    qtbase
+    qtmultimedia
+    zeromq
+  ] ++ lib.optionals stdenv.isLinux [
+    alsa-lib
+  ] ++ lib.optionals stdenv.isDarwin [
+    llvmPackages.openmp
+  ];
+
+  strictDeps = true;
+
+  dontWrapQtApps = true;
+
+  doCheck = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_RUBY" false)
+    (lib.cmakeOptionType "filepath" "PYTHON_MODULE_PATH" python3.sitePackages)
+  ];
+
+  passthru = {
+    inherit libopenshot-audio;
+  };
+
+  meta = {
+    homepage = "http://openshot.org/";
+    description = "Free, open-source video editor library";
+    longDescription = ''
+      OpenShot Library (libopenshot) is an open-source project dedicated to
+      delivering high quality video editing, animation, and playback solutions
+      to the world. API currently supports C++, Python, and Ruby.
+    '';
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 74ea82e91dee..76d1695cdb20 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -140,7 +140,7 @@ in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdP
 
   liblastfm = callPackage ../development/libraries/liblastfm { };
 
-  libopenshot = callPackage ../applications/video/openshot-qt/libopenshot {
+  libopenshot = callPackage ../development/libraries/libopenshot {
     stdenv = if pkgs.stdenv.isDarwin then pkgs.overrideSDK pkgs.stdenv "11.0" else pkgs.stdenv;
   };
 
