From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zint: split library and GUI
Date: Thu, 15 May 2025 09:41:11 +0000
Message-ID: <407308.patch.c866bcb72751@nixpkgs.nixlore.dev>
In-Reply-To: <407308@nixpkgs.nixlore.dev>
References: <407308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407308/commits/c866bcb727514b43e046057cce00c2ebd330268c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/by-name/pa/passes/package.nix            |  6 +-
 .../fix-installation-of-cmake-files.patch     | 39 ++++++++
 pkgs/by-name/zi/zint-qt/package.nix           | 88 +++++++++++++++++++
 .../fix-installation-of-cmake-files.patch     | 39 --------
 pkgs/by-name/zi/zint/package.nix              | 78 ----------------
 pkgs/by-name/zx/zxing-cpp/package.nix         |  4 +-
 .../python-modules/zxing-cpp/default.nix      |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +
 9 files changed, 137 insertions(+), 124 deletions(-)
 create mode 100644 pkgs/by-name/zi/zint-qt/fix-installation-of-cmake-files.patch
 create mode 100644 pkgs/by-name/zi/zint-qt/package.nix
 delete mode 100644 pkgs/by-name/zi/zint/fix-installation-of-cmake-files.patch
 delete mode 100644 pkgs/by-name/zi/zint/package.nix

diff --git a/pkgs/by-name/pa/passes/package.nix b/pkgs/by-name/pa/passes/package.nix
index 5d0e37b8d651..60fda3dff640 100644
--- a/pkgs/by-name/pa/passes/package.nix
+++ b/pkgs/by-name/pa/passes/package.nix
@@ -13,7 +13,7 @@
   pkg-config,
   python3,
   wrapGAppsHook4,
-  zint,
+  libzint,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/model/meson.build \
-      --replace-fail /app/lib ${lib.getLib zint}/lib
+      --replace-fail /app/lib ${lib.getLib libzint}/lib
   '';
 
   strictDeps = true;
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk4
     libadwaita
-    zint
+    libzint
   ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/zi/zint-qt/fix-installation-of-cmake-files.patch b/pkgs/by-name/zi/zint-qt/fix-installation-of-cmake-files.patch
new file mode 100644
index 000000000000..7bbe0b23508c
--- /dev/null
+++ b/pkgs/by-name/zi/zint-qt/fix-installation-of-cmake-files.patch
@@ -0,0 +1,39 @@
+From ba86d5d0826d221075329aaf67f1f4f8f868550f Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Sandro=20J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
+Date: Fri, 11 Apr 2025 03:24:38 +0200
+Subject: [PATCH] Fix installation of cmake files
+
+When binaries, libs and development files like include or cmake files
+are installed to different target directories then those where before
+relatively installed to the binary and not in the correct directory
+where other development related files where installed.
+
+Tested inside of nixpkgs with zxing using the system library of zint.
+---
+ CMakeLists.txt         | 2 +-
+ backend/CMakeLists.txt | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 6f7cf220..ecfe53c3 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -201,4 +201,4 @@ if(ZINT_UNINSTALL)
+ endif()
+ 
+ configure_file("zint-config.cmake.in" "zint-config.cmake" @ONLY)
+-install(FILES "${CMAKE_CURRENT_BINARY_DIR}/zint-config.cmake" DESTINATION "${CMAKE_INSTALL_DATADIR}/zint")
++install(FILES "${CMAKE_CURRENT_BINARY_DIR}/zint-config.cmake" DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/zint")
+diff --git a/backend/CMakeLists.txt b/backend/CMakeLists.txt
+index 45538515..1e7e40b3 100644
+--- a/backend/CMakeLists.txt
++++ b/backend/CMakeLists.txt
+@@ -131,7 +131,7 @@ endif()
+ if(ZINT_STATIC)
+     install(TARGETS zint-static EXPORT zint-targets ${INSTALL_TARGETS_DEFAULT_ARGS})
+ endif()
+-install(EXPORT zint-targets NAMESPACE zint:: DESTINATION "${CMAKE_INSTALL_DATADIR}/zint")
++install(EXPORT zint-targets NAMESPACE zint:: DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/zint")
+ install(FILES zint.h DESTINATION ${CMAKE_INSTALL_INCLUDEDIR} COMPONENT Devel)
+ 
+ if(ZINT_TEST)
diff --git a/pkgs/by-name/zi/zint-qt/package.nix b/pkgs/by-name/zi/zint-qt/package.nix
new file mode 100644
index 000000000000..624a0e9fb4b7
--- /dev/null
+++ b/pkgs/by-name/zi/zint-qt/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  libpng,
+  qt6,
+  versionCheckHook,
+  zlib,
+  withGUI ? true,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zint${lib.optionalString withGUI "-qt"}";
+  version = "2.15.0";
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "zint";
+    repo = "zint";
+    tag = finalAttrs.version;
+    hash = "sha256-+dXIU66HIS2mE0pa99UemMMFBGCYjupUX8P7q3G7Nis=";
+  };
+
+  patches = [
+    # Fix cmake file installation
+    # https://github.com/zint/zint/pull/8
+    ./fix-installation-of-cmake-files.patch
+  ];
+
+  nativeBuildInputs =
+    [
+      cmake
+      ninja
+    ]
+    ++ lib.optionals withGUI [
+      qt6.wrapQtAppsHook
+    ];
+
+  buildInputs = lib.optionals withGUI [
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qttools
+  ];
+
+  propagatedBuildInputs = [
+    libpng
+    zlib
+  ];
+
+  cmakeFlags =
+    [
+      (lib.cmakeBool "ZINT_USE_QT" withGUI)
+    ]
+    ++ lib.optionals withGUI [
+      (lib.cmakeBool "ZINT_QT6" true) # do not use Qt 5
+    ];
+
+  doInstallCheck = true;
+  nativeCheckInputs = [ versionCheckHook ];
+
+  postInstall = lib.optionalString withGUI ''
+    install -Dm644 -t $out/share/applications $src/zint-qt.desktop
+    install -Dm644 -t $out/share/pixmaps $src/zint-qt.png
+    install -Dm644 -t $out/share/icons/hicolor/scalable/apps $src/frontend_qt/images/scalable/zint-qt.svg
+  '';
+
+  meta = with lib; {
+    description = "Barcode generating tool and library";
+    longDescription = ''
+      The Zint project aims to provide a complete cross-platform open source
+      barcode generating solution. The package currently consists of "${lib.optionalString withGUI "a Qt based GUI, "}
+      a CLI command line executable and a library with an API to allow
+      developers access to the capabilities of Zint.
+    '';
+    homepage = "https://www.zint.org.uk";
+    changelog = "https://github.com/zint/zint/blob/${finalAttrs.src.rev}/ChangeLog";
+    license = licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.azahi ];
+    platforms = platforms.all;
+    mainProgram = "zint${lib.optionalString withGUI "-qt"}";
+  };
+})
diff --git a/pkgs/by-name/zi/zint/fix-installation-of-cmake-files.patch b/pkgs/by-name/zi/zint/fix-installation-of-cmake-files.patch
deleted file mode 100644
index 7bbe0b23508c..000000000000
--- a/pkgs/by-name/zi/zint/fix-installation-of-cmake-files.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From ba86d5d0826d221075329aaf67f1f4f8f868550f Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Sandro=20J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
-Date: Fri, 11 Apr 2025 03:24:38 +0200
-Subject: [PATCH] Fix installation of cmake files
-
-When binaries, libs and development files like include or cmake files
-are installed to different target directories then those where before
-relatively installed to the binary and not in the correct directory
-where other development related files where installed.
-
-Tested inside of nixpkgs with zxing using the system library of zint.
----
- CMakeLists.txt         | 2 +-
- backend/CMakeLists.txt | 2 +-
- 2 files changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 6f7cf220..ecfe53c3 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -201,4 +201,4 @@ if(ZINT_UNINSTALL)
- endif()
- 
- configure_file("zint-config.cmake.in" "zint-config.cmake" @ONLY)
--install(FILES "${CMAKE_CURRENT_BINARY_DIR}/zint-config.cmake" DESTINATION "${CMAKE_INSTALL_DATADIR}/zint")
-+install(FILES "${CMAKE_CURRENT_BINARY_DIR}/zint-config.cmake" DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/zint")
-diff --git a/backend/CMakeLists.txt b/backend/CMakeLists.txt
-index 45538515..1e7e40b3 100644
---- a/backend/CMakeLists.txt
-+++ b/backend/CMakeLists.txt
-@@ -131,7 +131,7 @@ endif()
- if(ZINT_STATIC)
-     install(TARGETS zint-static EXPORT zint-targets ${INSTALL_TARGETS_DEFAULT_ARGS})
- endif()
--install(EXPORT zint-targets NAMESPACE zint:: DESTINATION "${CMAKE_INSTALL_DATADIR}/zint")
-+install(EXPORT zint-targets NAMESPACE zint:: DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/zint")
- install(FILES zint.h DESTINATION ${CMAKE_INSTALL_INCLUDEDIR} COMPONENT Devel)
- 
- if(ZINT_TEST)
diff --git a/pkgs/by-name/zi/zint/package.nix b/pkgs/by-name/zi/zint/package.nix
deleted file mode 100644
index 605e6c26ce29..000000000000
--- a/pkgs/by-name/zi/zint/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  ninja,
-  libpng,
-  qt6,
-  versionCheckHook,
-  zlib,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zint";
-  version = "2.15.0";
-
-  outputs = [
-    "out"
-    "lib"
-    "dev"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "zint";
-    repo = "zint";
-    tag = finalAttrs.version;
-    hash = "sha256-+dXIU66HIS2mE0pa99UemMMFBGCYjupUX8P7q3G7Nis=";
-  };
-
-  patches = [
-    # Fix cmake file installation
-    # https://github.com/zint/zint/pull/8
-    ./fix-installation-of-cmake-files.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qt6.qtbase
-    qt6.qtsvg
-    qt6.qttools
-  ];
-
-  propagatedBuildInputs = [
-    libpng
-    zlib
-  ];
-
-  cmakeFlags = [ (lib.cmakeBool "ZINT_QT6" true) ];
-
-  doInstallCheck = true;
-  nativeCheckInputs = [ versionCheckHook ];
-
-  postInstall = ''
-    install -Dm644 -t $out/share/applications $src/zint-qt.desktop
-    install -Dm644 -t $out/share/pixmaps $src/zint-qt.png
-    install -Dm644 -t $out/share/icons/hicolor/scalable/apps $src/frontend_qt/images/scalable/zint-qt.svg
-  '';
-
-  meta = with lib; {
-    description = "Barcode generating tool and library";
-    longDescription = ''
-      The Zint project aims to provide a complete cross-platform open source
-      barcode generating solution. The package currently consists of a Qt based
-      GUI, a CLI command line executable and a library with an API to allow
-      developers access to the capabilities of Zint.
-    '';
-    homepage = "https://www.zint.org.uk";
-    changelog = "https://github.com/zint/zint/blob/${finalAttrs.src.rev}/ChangeLog";
-    license = licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.azahi ];
-    platforms = platforms.all;
-    mainProgram = "zint";
-  };
-})
diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
index df47193fa32c..684152b4d73c 100644
--- a/pkgs/by-name/zx/zxing-cpp/package.nix
+++ b/pkgs/by-name/zx/zxing-cpp/package.nix
@@ -5,7 +5,7 @@
   gitUpdater,
   python3,
   stdenv,
-  zint,
+  libzint,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    zint
+    libzint
   ];
 
   cmakeFlags = [
diff --git a/pkgs/development/python-modules/zxing-cpp/default.nix b/pkgs/development/python-modules/zxing-cpp/default.nix
index 0f900b55b7c2..cc6d821abba5 100644
--- a/pkgs/development/python-modules/zxing-cpp/default.nix
+++ b/pkgs/development/python-modules/zxing-cpp/default.nix
@@ -7,7 +7,7 @@
   pybind11,
   libzxing-cpp,
   pytestCheckHook,
-  zint,
+  libzint,
 }:
 
 buildPythonPackage rec {
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     cmake
   ];
 
-  buildInputs = [ zint ];
+  buildInputs = [ libzint ];
 
   nativeCheckInputs = [
     pillow
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2ec215065942..0e01d567d36e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2148,6 +2148,7 @@ mapAliases {
   zig_0_11 = throw "zig 0.11 has been removed, upgrade to a newer version instead"; # Added 2025-04-09
   zimlib = throw "'zimlib' has been removed because it was an outdated and unused version of 'libzim'"; # Added 2025-03-07
   zinc = zincsearch; # Added 2023-05-28
+  zint = zint-qt; # Added 2025-05-15
   zk-shell = throw "zk-shell has been removed as it was broken and unmaintained"; # Added 2024-08-10
   zkg = throw "'zkg' has been replaced by 'zeek'";
   zsh-history = throw "'zsh-history' has been removed as it was unmaintained"; # Added 2025-04-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf24872632db..0992cff0889d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9839,6 +9839,8 @@ with pkgs;
 
   zigStdenv = if stdenv.cc.isZig then stdenv else lowPrio zig.passthru.stdenv;
 
+  libzint = zint-qt.override { withGUI = false; };
+
   aroccPackages = recurseIntoAttrs (callPackage ../development/compilers/arocc { });
   arocc = aroccPackages.latest;
 
