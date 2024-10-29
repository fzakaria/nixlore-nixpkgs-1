From: "HackerNCoder" <hackerncoder@encryptionin.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] megasync: 4.9.1.0 -> 5.5.0.0
Date: Tue, 29 Oct 2024 18:57:48 +0000
Message-ID: <352162.patch.4b6daa0e158c@nixpkgs.nixlore.dev>
In-Reply-To: <352162@nixpkgs.nixlore.dev>
References: <352162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352162/commits/4b6daa0e158c57d5489070568e28402310a52f13
X-GitHub-Login: hackerncoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...eimage-remove-obsolete-ffmpeg-macros.patch |  26 ++++
 ...sdk-fix-cmake-dependencies-detection.patch |  20 +++
 ...app-fix-cmake-dependencies-detection.patch |  16 ++
 ...40-megasync-fix-cmake-install-bindir.patch |  12 ++
 pkgs/applications/misc/megasync/default.nix   | 138 ++++++++----------
 .../misc/megasync/install-megasync.patch      |  21 ---
 .../megasync/noinstall-distro-version.patch   |  13 --
 7 files changed, 138 insertions(+), 108 deletions(-)
 create mode 100644 pkgs/applications/misc/megasync/010-megasync-freeimage-remove-obsolete-ffmpeg-macros.patch
 create mode 100644 pkgs/applications/misc/megasync/020-megasync-sdk-fix-cmake-dependencies-detection.patch
 create mode 100644 pkgs/applications/misc/megasync/030-megasync-app-fix-cmake-dependencies-detection.patch
 create mode 100644 pkgs/applications/misc/megasync/040-megasync-fix-cmake-install-bindir.patch
 delete mode 100644 pkgs/applications/misc/megasync/install-megasync.patch
 delete mode 100644 pkgs/applications/misc/megasync/noinstall-distro-version.patch

diff --git a/pkgs/applications/misc/megasync/010-megasync-freeimage-remove-obsolete-ffmpeg-macros.patch b/pkgs/applications/misc/megasync/010-megasync-freeimage-remove-obsolete-ffmpeg-macros.patch
new file mode 100644
index 000000000000..19c96c78dc61
--- /dev/null
+++ b/pkgs/applications/misc/megasync/010-megasync-freeimage-remove-obsolete-ffmpeg-macros.patch
@@ -0,0 +1,26 @@
+--- a/src/MEGASync/mega/src/gfx/freeimage.cpp
++++ b/src/MEGASync/mega/src/gfx/freeimage.cpp
+@@ -200,12 +200,6 @@ bool GfxProviderFreeImage::readbitmapFreeimage(const LocalPath& imagePath, int s
+ 
+ #ifdef HAVE_FFMPEG
+ 
+-#ifdef AV_CODEC_CAP_TRUNCATED
+-#define CAP_TRUNCATED AV_CODEC_CAP_TRUNCATED
+-#else
+-#define CAP_TRUNCATED CODEC_CAP_TRUNCATED
+-#endif
+-
+ const char *GfxProviderFreeImage::supportedformatsFfmpeg()
+ {
+     return  ".264.265.3g2.3gp.3gpa.3gpp.3gpp2.mp3"
+@@ -321,10 +315,6 @@ bool GfxProviderFreeImage::readbitmapFfmpeg(const LocalPath& imagePath, int size
+ 
+     // Force seeking to key frames
+     formatContext->seek2any = false;
+-    if (decoder->capabilities & CAP_TRUNCATED)
+-    {
+-        codecContext->flags |= CAP_TRUNCATED;
+-    }
+ 
+     AVPixelFormat sourcePixelFormat = static_cast<AVPixelFormat>(codecParm->format);
+     AVPixelFormat targetPixelFormat = AV_PIX_FMT_BGR24; //raw data expected by freeimage is in this format
diff --git a/pkgs/applications/misc/megasync/020-megasync-sdk-fix-cmake-dependencies-detection.patch b/pkgs/applications/misc/megasync/020-megasync-sdk-fix-cmake-dependencies-detection.patch
new file mode 100644
index 000000000000..ce0d9d10b56c
--- /dev/null
+++ b/pkgs/applications/misc/megasync/020-megasync-sdk-fix-cmake-dependencies-detection.patch
@@ -0,0 +1,20 @@
+--- a/src/MEGASync/mega/contrib/cmake/modules/sdklib_libraries.cmake
++++ b/src/MEGASync/mega/contrib/cmake/modules/sdklib_libraries.cmake
+@@ -95,7 +95,7 @@ macro(load_sdklib_libraries)
+ 
+         find_package(PkgConfig REQUIRED) # For libraries loaded using pkg-config
+ 
+-        pkg_check_modules(cryptopp REQUIRED IMPORTED_TARGET libcrypto++)
++        pkg_check_modules(cryptopp REQUIRED IMPORTED_TARGET libcryptopp)
+         target_link_libraries(SDKlib PUBLIC PkgConfig::cryptopp) # TODO: Private for SDK core
+ 
+         pkg_check_modules(sodium REQUIRED IMPORTED_TARGET libsodium)
+@@ -139,7 +139,7 @@ macro(load_sdklib_libraries)
+         endif()
+ 
+         if(USE_PDFIUM)
+-            pkg_check_modules(pdfium REQUIRED IMPORTED_TARGET pdfium)
++            pkg_check_modules(pdfium REQUIRED IMPORTED_TARGET libpdfium)
+             target_link_libraries(SDKlib PRIVATE PkgConfig::pdfium)
+             set(HAVE_PDFIUM 1)
+         endif()
diff --git a/pkgs/applications/misc/megasync/030-megasync-app-fix-cmake-dependencies-detection.patch b/pkgs/applications/misc/megasync/030-megasync-app-fix-cmake-dependencies-detection.patch
new file mode 100644
index 000000000000..e8703d1ce0e0
--- /dev/null
+++ b/pkgs/applications/misc/megasync/030-megasync-app-fix-cmake-dependencies-detection.patch
@@ -0,0 +1,16 @@
+--- a/src/MEGAUpdateGenerator/CMakeLists.txt
++++ b/src/MEGAUpdateGenerator/CMakeLists.txt
+@@ -15,10 +15,11 @@ target_sources(MEGAUpdateGenerator
+ )
+ 
+ # Load and link needed libraries for the CHATlib target
+-find_package(cryptopp CONFIG REQUIRED)
++find_package(PkgConfig REQUIRED)
++pkg_check_modules(cryptopp REQUIRED IMPORTED_TARGET libcryptopp)
+ target_link_libraries(MEGAUpdateGenerator
+     PRIVATE
+-    cryptopp::cryptopp
++    PkgConfig::cryptopp
+     MEGA::SDKlib
+ )
+ 
diff --git a/pkgs/applications/misc/megasync/040-megasync-fix-cmake-install-bindir.patch b/pkgs/applications/misc/megasync/040-megasync-fix-cmake-install-bindir.patch
new file mode 100644
index 000000000000..8e15acf60e8f
--- /dev/null
+++ b/pkgs/applications/misc/megasync/040-megasync-fix-cmake-install-bindir.patch
@@ -0,0 +1,12 @@
+diff --git a/contrib/cmake/modules/desktopapp_configuration.cmake b/contrib/cmake/modules/desktopapp_configuration.cmake
+index 8e9f35cb2..b62f5a9b5 100644
+--- a/contrib/cmake/modules/desktopapp_configuration.cmake
++++ b/contrib/cmake/modules/desktopapp_configuration.cmake
+@@ -30,7 +30,6 @@ if(UNIX AND NOT APPLE)
+     #       Used for building packages: in which install dir is a path construction folder that will not be there in packages
+ 
+     set(CMAKE_INSTALL_LIBDIR "opt/megasync/lib") # override default "lib" from GNUInstallDirs
+-    set(CMAKE_INSTALL_BINDIR "usr/bin") # override default "bin" from GNUInstallDirs
+ 
+     # Override CMAKE_INSTALL_PREFIX
+     if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT) # In consecutive runs it will always be undef/false
diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index ef35db703087..b76650b4f2d7 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -1,51 +1,57 @@
-{ lib
-, stdenv
-, autoconf
-, automake
-, c-ares
-, cryptopp
-, curl
-, doxygen
-, fetchFromGitHub
-, ffmpeg
-, libmediainfo
-, libraw
-, libsodium
-, libtool
-, libuv
-, libzen
-, lsb-release
-, mkDerivation
-, pkg-config
-, qtbase
-, qttools
-, qtx11extras
-, sqlite
-, swig
-, unzip
-, wget
+
+{
+  lib,
+  stdenv,
+  c-ares,
+  cmake,
+  cryptopp,
+  curl,
+  fetchFromGitHub,
+  ffmpeg,
+  freeimage,
+  hicolor-icon-theme,
+  icu,
+  libmediainfo,
+  libsodium,
+  libtool,
+  libuv,
+  libxcb,
+  libzen,
+  mkDerivation,
+  openssl,
+  pkg-config,
+  qtbase,
+  qtdeclarative,
+  qtgraphicaleffects,
+  qttools,
+  qtquickcontrols,
+  qtquickcontrols2,
+  qtsvg,
+  qtx11extras,
+  readline,
+  sqlite,
+  unzip,
+  wget,
+  zlib,
+  qt5,
 }:
 mkDerivation rec {
   pname = "megasync";
-  version = "4.9.1.0";
+  version = "5.5.0.0";
 
   src = fetchFromGitHub {
     owner = "meganz";
     repo = "MEGAsync";
     rev = "v${version}_Linux";
-    hash = "sha256-Y1nfY5iP64iSCYwzqxbjZAQNHyj4yVbSudSInm+yJzY=";
+    hash = "sha256-f+FZdMMdGZvYvJZ0xTUuO9zk0/VHFAISvM2cW0zwfaE=";
     fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
-    autoconf
-    automake
-    doxygen
+    cmake
     libtool
-    lsb-release
     pkg-config
     qttools
-    swig
     unzip
   ];
   buildInputs = [
@@ -53,23 +59,33 @@ mkDerivation rec {
     cryptopp
     curl
     ffmpeg
+    freeimage
+    hicolor-icon-theme
+    icu
     libmediainfo
-    libraw
     libsodium
     libuv
+    libxcb
     libzen
+    openssl
     qtbase
+    qtdeclarative
+    qtgraphicaleffects
+    qtquickcontrols
+    qtquickcontrols2
+    qtsvg
     qtx11extras
+    readline
     sqlite
     wget
+    zlib
   ];
 
   patches = [
-    # Distro and version targets attempt to use lsb_release which is broken
-    # (see issue: https://github.com/NixOS/nixpkgs/issues/22729)
-    ./noinstall-distro-version.patch
-    # megasync target is not part of the install rule thanks to a commented block
-    ./install-megasync.patch
+    ./010-megasync-freeimage-remove-obsolete-ffmpeg-macros.patch
+    ./020-megasync-sdk-fix-cmake-dependencies-detection.patch
+    ./030-megasync-app-fix-cmake-dependencies-detection.patch #Thanks Arch Linux
+    ./040-megasync-fix-cmake-install-bindir.patch
   ];
 
   postPatch = ''
@@ -81,46 +97,20 @@ mkDerivation rec {
   dontUseQmakeConfigure = true;
   enableParallelBuilding = true;
 
-  preConfigure = ''
-    cd src/MEGASync/mega
-    ./autogen.sh
-  '';
-
-  configureFlags = [
-    "--disable-examples"
-    "--disable-java"
-    "--disable-php"
-    "--enable-chat"
-    "--with-cares"
-    "--with-cryptopp"
-    "--with-curl"
-    "--with-ffmpeg"
-    "--without-freeimage"
-    "--without-readline"
-    "--without-termcap"
-    "--with-sodium"
-    "--with-sqlite"
-    "--with-zlib"
+  cmakeFlags = [
+    "-DCMAKE_MODULE_PATH:PATH=${src}/src/MEGASync/mega/contrib/cmake/modules/packages"
+    "-Wno-dev"
+    "-DUSE_PDFIUM=FALSE" # PDFIUM is not in nixpkgs
   ];
 
-  postConfigure = ''
-    cd ../..
-  '';
-
-  preBuild = ''
-    qmake CONFIG+="nofreeimage release" MEGA.pro
-    pushd MEGASync
-      lrelease MEGASync.pro
-      DESKTOP_DESTDIR="$out" qmake PREFIX="$out" -o Makefile MEGASync.pro CONFIG+="nofreeimage release"
-    popd
-  '';
-
   meta = with lib; {
-    description =
-      "Easy automated syncing between your computers and your MEGA Cloud Drive";
+    description = "Easy automated syncing between your computers and your MEGA Cloud Drive";
     homepage = "https://mega.nz/";
     license = licenses.unfree;
-    platforms = [ "i686-linux" "x86_64-linux" ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
     maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/misc/megasync/install-megasync.patch b/pkgs/applications/misc/megasync/install-megasync.patch
deleted file mode 100644
index 7d8748528e7f..000000000000
--- a/pkgs/applications/misc/megasync/install-megasync.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-Index: source/src/MEGASync/MEGASync.pro
-===================================================================
---- source.orig/src/MEGASync/MEGASync.pro
-+++ source/src/MEGASync/MEGASync.pro
-@@ -28,11 +28,11 @@ unix:!macx {
-     TARGET = megasync
- 
- #    Uncomment the following if "make install" doesn't copy megasync in /usr/bin directory
--#    isEmpty(PREFIX) {
--#        PREFIX = /usr
--#    }
--#    target.path = $$PREFIX/bin
--#    INSTALLS += target
-+    isEmpty(PREFIX) {
-+        PREFIX = /usr
-+    }
-+    target.path = $$PREFIX/bin
-+    INSTALLS += target
- }
- else {
-     TARGET = MEGAsync
diff --git a/pkgs/applications/misc/megasync/noinstall-distro-version.patch b/pkgs/applications/misc/megasync/noinstall-distro-version.patch
deleted file mode 100644
index bbf100737bc4..000000000000
--- a/pkgs/applications/misc/megasync/noinstall-distro-version.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-Index: source/src/MEGASync/platform/platform.pri
-===================================================================
---- source.orig/src/MEGASync/platform/platform.pri
-+++ source/src/MEGASync/platform/platform.pri
-@@ -37,7 +37,7 @@ unix:!macx {
-     system(command -v lsb_release): version.commands = lsb_release -rs > $$version.target
- 	version.files = $$version.target
- 
--	INSTALLS += distro version
-+	# INSTALLS += distro version
- 
-     QT += dbus
-     SOURCES += $$PWD/linux/LinuxPlatform.cpp \
