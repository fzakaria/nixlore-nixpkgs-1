From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qzdl: move to by-name
Date: Sun, 20 Apr 2025 22:15:11 +0000
Message-ID: <400405.patch.a443e015b2cb@nixpkgs.nixlore.dev>
In-Reply-To: <400405@nixpkgs.nixlore.dev>
References: <400405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400405/commits/a443e015b2cba3dec28a91b8ecb4f5c30a122bdc
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qz/qzdl/cmake.patch | 37 ++++++++++++++++++
 pkgs/by-name/qz/qzdl/package.nix | 65 +++++++++++++++++++++++++++++++
 pkgs/games/qzdl/cmake.patch      | 37 ------------------
 pkgs/games/qzdl/default.nix      | 66 --------------------------------
 pkgs/top-level/all-packages.nix  |  2 -
 5 files changed, 102 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/by-name/qz/qzdl/cmake.patch
 create mode 100644 pkgs/by-name/qz/qzdl/package.nix
 delete mode 100644 pkgs/games/qzdl/cmake.patch
 delete mode 100644 pkgs/games/qzdl/default.nix

diff --git a/pkgs/by-name/qz/qzdl/cmake.patch b/pkgs/by-name/qz/qzdl/cmake.patch
new file mode 100644
index 000000000000..cdb4a451f37d
--- /dev/null
+++ b/pkgs/by-name/qz/qzdl/cmake.patch
@@ -0,0 +1,37 @@
+diff --git i/CMakeLists.txt w/CMakeLists.txt
+index 364f72b..2d5070d 100644
+--- i/CMakeLists.txt
++++ w/CMakeLists.txt
+@@ -7,16 +7,8 @@ project(qzdl LANGUAGES C CXX)
+ find_package(QT NAMES Qt6 Qt5 REQUIRED COMPONENTS Core Widgets)
+ find_package(Qt${QT_VERSION_MAJOR} REQUIRED COMPONENTS Core Widgets REQUIRED)
+ 
+-include(FetchContent)
+-FetchContent_Declare(
+-	inih
+-	GIT_REPOSITORY https://github.com/benhoyt/inih.git
+-	GIT_TAG r44
+-)
+-FetchContent_GetProperties(inih)
+-if (NOT inih_POPULATED)
+-	FetchContent_MakeAvailable(inih)
+-endif()
++find_package(PkgConfig)
++pkg_check_modules(INIH inih)
+ 
+ add_executable(
+ 	zdl
+@@ -46,9 +38,9 @@ add_executable(
+ 	libwad.cpp
+ 	qzdl.cpp
+ 	${PROJECT_SOURCE_DIR}/zdlconf/zdlconf.cpp
+-	${inih_SOURCE_DIR}/ini.c
+ )
+ 
+-target_include_directories(zdl PRIVATE ${PROJECT_SOURCE_DIR}/zdlconf)
+-target_include_directories(zdl PRIVATE ${inih_SOURCE_DIR})
+-target_link_libraries(zdl Qt${QT_VERSION_MAJOR}::Core Qt${QT_VERSION_MAJOR}::Widgets)
++target_include_directories(zdl PRIVATE ${PROJECT_SOURCE_DIR}/zdlconf ${inih_INCLUDE_DIR})
++target_link_libraries(zdl Qt${QT_VERSION_MAJOR}::Core Qt${QT_VERSION_MAJOR}::Widgets ${INIH_LDFLAGS})
++
++install(TARGETS zdl RUNTIME DESTINATION "bin")
diff --git a/pkgs/by-name/qz/qzdl/package.nix b/pkgs/by-name/qz/qzdl/package.nix
new file mode 100644
index 000000000000..3b708036d9e0
--- /dev/null
+++ b/pkgs/by-name/qz/qzdl/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  inih,
+  ninja,
+  pkg-config,
+  libsForQt5,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+
+stdenv.mkDerivation {
+  pname = "qzdl";
+  version = "unstable-2025-01-04";
+
+  src = fetchFromGitHub {
+    owner = "qbasicer";
+    repo = "qzdl";
+    rev = "a03191777152b932b9bf15f45d439bf38e8c7679";
+    hash = "sha256-YRWJBuYY1QI/liiGw5zYFqsrK+DyvW1Lpava6CkmVnQ=";
+  };
+
+  patches = [
+    ./cmake.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    ninja
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    inih
+    libsForQt5.qtbase
+  ];
+
+  postInstall = ''
+    install -Dm644 $src/res/zdl3.svg $out/share/icons/hicolor/scalable/apps/zdl3.svg
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "zdl3";
+      exec = "zdl %U";
+      icon = "zdl3";
+      desktopName = "ZDL";
+      genericName = "A ZDoom WAD Launcher";
+      categories = [ "Game" ];
+    })
+  ];
+
+  meta = with lib; {
+    description = "ZDoom WAD Launcher";
+    homepage = "https://zdl.vectec.net";
+    license = licenses.gpl3Only;
+    inherit (libsForQt5.qtbase.meta) platforms;
+    maintainers = with maintainers; [ azahi ];
+    mainProgram = "zdl";
+  };
+}
diff --git a/pkgs/games/qzdl/cmake.patch b/pkgs/games/qzdl/cmake.patch
deleted file mode 100644
index cdb4a451f37d..000000000000
--- a/pkgs/games/qzdl/cmake.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git i/CMakeLists.txt w/CMakeLists.txt
-index 364f72b..2d5070d 100644
---- i/CMakeLists.txt
-+++ w/CMakeLists.txt
-@@ -7,16 +7,8 @@ project(qzdl LANGUAGES C CXX)
- find_package(QT NAMES Qt6 Qt5 REQUIRED COMPONENTS Core Widgets)
- find_package(Qt${QT_VERSION_MAJOR} REQUIRED COMPONENTS Core Widgets REQUIRED)
- 
--include(FetchContent)
--FetchContent_Declare(
--	inih
--	GIT_REPOSITORY https://github.com/benhoyt/inih.git
--	GIT_TAG r44
--)
--FetchContent_GetProperties(inih)
--if (NOT inih_POPULATED)
--	FetchContent_MakeAvailable(inih)
--endif()
-+find_package(PkgConfig)
-+pkg_check_modules(INIH inih)
- 
- add_executable(
- 	zdl
-@@ -46,9 +38,9 @@ add_executable(
- 	libwad.cpp
- 	qzdl.cpp
- 	${PROJECT_SOURCE_DIR}/zdlconf/zdlconf.cpp
--	${inih_SOURCE_DIR}/ini.c
- )
- 
--target_include_directories(zdl PRIVATE ${PROJECT_SOURCE_DIR}/zdlconf)
--target_include_directories(zdl PRIVATE ${inih_SOURCE_DIR})
--target_link_libraries(zdl Qt${QT_VERSION_MAJOR}::Core Qt${QT_VERSION_MAJOR}::Widgets)
-+target_include_directories(zdl PRIVATE ${PROJECT_SOURCE_DIR}/zdlconf ${inih_INCLUDE_DIR})
-+target_link_libraries(zdl Qt${QT_VERSION_MAJOR}::Core Qt${QT_VERSION_MAJOR}::Widgets ${INIH_LDFLAGS})
-+
-+install(TARGETS zdl RUNTIME DESTINATION "bin")
diff --git a/pkgs/games/qzdl/default.nix b/pkgs/games/qzdl/default.nix
deleted file mode 100644
index a2f0dac3a385..000000000000
--- a/pkgs/games/qzdl/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  inih,
-  ninja,
-  pkg-config,
-  qtbase,
-  wrapQtAppsHook,
-  makeDesktopItem,
-  copyDesktopItems,
-}:
-
-stdenv.mkDerivation {
-  pname = "qzdl";
-  version = "unstable-2025-01-04";
-
-  src = fetchFromGitHub {
-    owner = "qbasicer";
-    repo = "qzdl";
-    rev = "a03191777152b932b9bf15f45d439bf38e8c7679";
-    hash = "sha256-YRWJBuYY1QI/liiGw5zYFqsrK+DyvW1Lpava6CkmVnQ=";
-  };
-
-  patches = [
-    ./cmake.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    copyDesktopItems
-    ninja
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    inih
-    qtbase
-  ];
-
-  postInstall = ''
-    install -Dm644 $src/res/zdl3.svg $out/share/icons/hicolor/scalable/apps/zdl3.svg
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "zdl3";
-      exec = "zdl %U";
-      icon = "zdl3";
-      desktopName = "ZDL";
-      genericName = "A ZDoom WAD Launcher";
-      categories = [ "Game" ];
-    })
-  ];
-
-  meta = with lib; {
-    description = "ZDoom WAD Launcher";
-    homepage = "https://zdl.vectec.net";
-    license = licenses.gpl3Only;
-    inherit (qtbase.meta) platforms;
-    maintainers = with maintainers; [ azahi ];
-    mainProgram = "zdl";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e695a90ed900..a7662651a7de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18942,8 +18942,6 @@ with pkgs;
 
   qtrvsim = libsForQt5.callPackage ../applications/science/computer-architecture/qtrvsim { };
 
-  qzdl = libsForQt5.callPackage ../games/qzdl { };
-
   rbspy = darwin.apple_sdk_11_0.callPackage ../development/tools/rbspy { };
 
   pick-colour-picker = python3Packages.callPackage ../applications/graphics/pick-colour-picker {
