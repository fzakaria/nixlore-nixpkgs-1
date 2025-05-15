From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] android-file-transfer: move to by-name
Date: Thu, 15 May 2025 04:20:30 +0000
Message-ID: <407241.patch.231eb1df8fd3@nixpkgs.nixlore.dev>
In-Reply-To: <407241@nixpkgs.nixlore.dev>
References: <407241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407241/commits/231eb1df8fd3d2abcb60dcd1c8026c6c1dacfd52
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin-dont-vendor-dependencies.patch     | 21 ++++++++
 .../an/android-file-transfer/package.nix      | 49 +++++++++++++++++++
 .../darwin-dont-vendor-dependencies.patch     | 21 --------
 .../android-file-transfer/default.nix         | 49 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 70 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/an/android-file-transfer/darwin-dont-vendor-dependencies.patch
 create mode 100644 pkgs/by-name/an/android-file-transfer/package.nix
 delete mode 100644 pkgs/tools/filesystems/android-file-transfer/darwin-dont-vendor-dependencies.patch
 delete mode 100644 pkgs/tools/filesystems/android-file-transfer/default.nix

diff --git a/pkgs/by-name/an/android-file-transfer/darwin-dont-vendor-dependencies.patch b/pkgs/by-name/an/android-file-transfer/darwin-dont-vendor-dependencies.patch
new file mode 100644
index 000000000000..4d1afac81a50
--- /dev/null
+++ b/pkgs/by-name/an/android-file-transfer/darwin-dont-vendor-dependencies.patch
@@ -0,0 +1,21 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 574b354..1a62874 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -254,16 +254,6 @@ endif()
+ 
+ if (${CMAKE_SYSTEM_NAME} MATCHES "Darwin")
+ 	set(MACOSX_BUNDLE_LIBS)
+-	if (OPENSSL_FOUND)
+-		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/opt/openssl@1.1/lib/libcrypto.1.1.dylib)
+-	endif()
+-	if (TAGLIB_FOUND)
+-		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/opt/taglib/lib/libtag.2.dylib)
+-	endif()
+-	if (FUSE_FOUND)
+-		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/lib/libosxfuse.2.dylib)
+-	endif()
+-
+ 	set(MACOSX_BUNDLE_LIBS_INSTALL)
+ 	set(MACOSX_BUNDLE_ROOT_DIR "${CMAKE_INSTALL_PREFIX}/${CMAKE_PROJECT_NAME}.app")
+ 	message(STATUS "bundle root dir: ${MACOSX_BUNDLE_ROOT_DIR}")
diff --git a/pkgs/by-name/an/android-file-transfer/package.nix b/pkgs/by-name/an/android-file-transfer/package.nix
new file mode 100644
index 000000000000..75c7db22608e
--- /dev/null
+++ b/pkgs/by-name/an/android-file-transfer/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  fuse3,
+  readline,
+  pkg-config,
+  qt6,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "android-file-transfer";
+  version = "4.5";
+
+  src = fetchFromGitHub {
+    owner = "whoozle";
+    repo = "android-file-transfer-linux";
+    rev = "v${version}";
+    sha256 = "sha256-G+ErwZ/F8Cl8WLSzC+5LrEWWqNZL3xDMBvx/gjkgAXk=";
+  };
+
+  patches = [ ./darwin-dont-vendor-dependencies.patch ];
+
+  nativeBuildInputs = [
+    cmake
+    readline
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+  buildInputs = [
+    fuse3
+    qt6.qtbase
+    qt6.qttools
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir $out/Applications
+    mv $out/*.app $out/Applications
+  '';
+
+  meta = with lib; {
+    description = "Reliable MTP client with minimalistic UI";
+    homepage = "https://whoozle.github.io/android-file-transfer-linux/";
+    license = licenses.lgpl21Plus;
+    maintainers = [ maintainers.xaverdh ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/filesystems/android-file-transfer/darwin-dont-vendor-dependencies.patch b/pkgs/tools/filesystems/android-file-transfer/darwin-dont-vendor-dependencies.patch
deleted file mode 100644
index 4d1afac81a50..000000000000
--- a/pkgs/tools/filesystems/android-file-transfer/darwin-dont-vendor-dependencies.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 574b354..1a62874 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -254,16 +254,6 @@ endif()
- 
- if (${CMAKE_SYSTEM_NAME} MATCHES "Darwin")
- 	set(MACOSX_BUNDLE_LIBS)
--	if (OPENSSL_FOUND)
--		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/opt/openssl@1.1/lib/libcrypto.1.1.dylib)
--	endif()
--	if (TAGLIB_FOUND)
--		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/opt/taglib/lib/libtag.2.dylib)
--	endif()
--	if (FUSE_FOUND)
--		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/lib/libosxfuse.2.dylib)
--	endif()
--
- 	set(MACOSX_BUNDLE_LIBS_INSTALL)
- 	set(MACOSX_BUNDLE_ROOT_DIR "${CMAKE_INSTALL_PREFIX}/${CMAKE_PROJECT_NAME}.app")
- 	message(STATUS "bundle root dir: ${MACOSX_BUNDLE_ROOT_DIR}")
diff --git a/pkgs/tools/filesystems/android-file-transfer/default.nix b/pkgs/tools/filesystems/android-file-transfer/default.nix
deleted file mode 100644
index 75c7db22608e..000000000000
--- a/pkgs/tools/filesystems/android-file-transfer/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  fuse3,
-  readline,
-  pkg-config,
-  qt6,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "android-file-transfer";
-  version = "4.5";
-
-  src = fetchFromGitHub {
-    owner = "whoozle";
-    repo = "android-file-transfer-linux";
-    rev = "v${version}";
-    sha256 = "sha256-G+ErwZ/F8Cl8WLSzC+5LrEWWqNZL3xDMBvx/gjkgAXk=";
-  };
-
-  patches = [ ./darwin-dont-vendor-dependencies.patch ];
-
-  nativeBuildInputs = [
-    cmake
-    readline
-    pkg-config
-    qt6.wrapQtAppsHook
-  ];
-  buildInputs = [
-    fuse3
-    qt6.qtbase
-    qt6.qttools
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir $out/Applications
-    mv $out/*.app $out/Applications
-  '';
-
-  meta = with lib; {
-    description = "Reliable MTP client with minimalistic UI";
-    homepage = "https://whoozle.github.io/android-file-transfer-linux/";
-    license = licenses.lgpl21Plus;
-    maintainers = [ maintainers.xaverdh ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d5209cff3ad..050f836dc0d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16170,8 +16170,6 @@ with pkgs;
 
   ### MISC
 
-  android-file-transfer = callPackage ../tools/filesystems/android-file-transfer { };
-
   antimicrox = libsForQt5.callPackage ../tools/misc/antimicrox { };
 
   autotiling = python3Packages.callPackage ../misc/autotiling { };
