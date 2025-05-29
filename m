From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] hotspot: use qt6
Date: Thu, 29 May 2025 16:41:07 +0000
Message-ID: <412125.patch.fae935a9f4f1@nixpkgs.nixlore.dev>
In-Reply-To: <412125@nixpkgs.nixlore.dev>
References: <412125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412125/commits/fae935a9f4f11194b8e6b9019e808f708898957b
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port hotspot as well as kddockwidgets to use qt6.
As hotspot is the only reverse dependency of kddockwidgets,
kddockwidgets is simply moved to qt6 alongside hotspot.
Also prepare for by-name migration by taking top-level qt6 as an input.
---
 .../libraries/kddockwidgets/default.nix       | 16 ++--
 .../tools/analysis/hotspot/default.nix        | 77 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 49 insertions(+), 48 deletions(-)

diff --git a/pkgs/development/libraries/kddockwidgets/default.nix b/pkgs/development/libraries/kddockwidgets/default.nix
index a9c2e8cd44d5..6b3afa39ad12 100644
--- a/pkgs/development/libraries/kddockwidgets/default.nix
+++ b/pkgs/development/libraries/kddockwidgets/default.nix
@@ -3,10 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  qtbase,
-  qtdeclarative,
-  qtquickcontrols2,
-  qtx11extras,
+  qt6,
   spdlog,
   fmt,
   nlohmann_json,
@@ -29,13 +26,13 @@ stdenv.mkDerivation rec {
     fmt
     nlohmann_json
   ];
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with qt6; [
     qtbase
     qtdeclarative
-    qtquickcontrols2
-    qtx11extras
   ];
 
+  cmakeFlags = [ (lib.strings.cmakeBool "KDDockWidgets_QT6" true) ];
+
   dontWrapQtApps = true;
 
   meta = with lib; {
@@ -45,6 +42,9 @@ stdenv.mkDerivation rec {
       gpl2Only
       gpl3Only
     ];
-    maintainers = with maintainers; [ _1000teslas ];
+    maintainers = with maintainers; [
+      _1000teslas
+      tmarkus
+    ];
   };
 }
diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
index 65c09e9cc453..cf6c26885172 100644
--- a/pkgs/development/tools/analysis/hotspot/default.nix
+++ b/pkgs/development/tools/analysis/hotspot/default.nix
@@ -3,29 +3,16 @@
   stdenv,
   binutils,
   cmake,
-  extra-cmake-modules,
   patchelfUnstable,
-  wrapQtAppsHook,
   elfutils,
   fetchFromGitHub,
-  kconfigwidgets,
+  fetchpatch,
   kddockwidgets,
-  kgraphviewer,
-  ki18n,
-  kio,
-  kitemmodels,
-  kitemviews,
-  konsole,
-  kparts,
-  kwindowsystem,
+  kdePackages,
   libelf,
   linuxPackages,
-  qcustomplot,
-  qtbase,
-  qtsvg,
+  qt6,
   rustc-demangle,
-  syntax-highlighting,
-  threadweaver,
   zstd,
 }:
 
@@ -43,34 +30,48 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     # stable patchelf corrupts the binary
     patchelfUnstable
-    wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
-  buildInputs = [
-    (elfutils.override { enableDebuginfod = true; }) # perfparser needs to find debuginfod.h
-    kconfigwidgets
-    kddockwidgets
-    kgraphviewer
-    ki18n
-    kio
-    kitemmodels
-    kitemviews
-    konsole
-    kparts
-    kwindowsystem
-    libelf
-    qcustomplot
-    qtbase
-    qtsvg
-    rustc-demangle
-    syntax-highlighting
-    threadweaver
-    zstd
+  patches = [
+    # Fix build issue with Qt 6.9, can be removed in next release
+    (fetchpatch {
+      url = "https://github.com/KDAB/hotspot/pull/694/commits/5ef04c1dd60846b0d1746132e7e63289ee25f259.patch";
+      hash = "sha256-WYMM1/CY05fztSiRNZQ2Q16n5erjY+AE6gSQgSlb3HA=";
+    })
   ];
 
+  cmakeFlags = [ (lib.strings.cmakeBool "QT6_BUILD" true) ];
+
+  buildInputs =
+    [
+      (elfutils.override { enableDebuginfod = true; }) # perfparser needs to find debuginfod.h
+      kddockwidgets
+      libelf
+      qt6.qtbase
+      qt6.qtsvg
+      rustc-demangle
+      zstd
+    ]
+    ++ (with kdePackages; [
+      kconfig
+      kconfigwidgets
+      kgraphviewer
+      ki18n
+      kio
+      kitemmodels
+      kitemviews
+      konsole
+      kparts
+      kwindowsystem
+      qcustomplot
+      syntax-highlighting
+      threadweaver
+    ]);
+
   qtWrapperArgs = [
     "--suffix PATH : ${
       lib.makeBinPath [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index acf278a13c50..d0383e111034 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3312,7 +3312,7 @@ with pkgs;
 
   hotdoc = python3Packages.callPackage ../development/tools/hotdoc { };
 
-  hotspot = libsForQt5.callPackage ../development/tools/analysis/hotspot { };
+  hotspot = callPackage ../development/tools/analysis/hotspot { };
 
   hpccm = with python3Packages; toPythonApplication hpccm;
 
@@ -8602,7 +8602,7 @@ with pkgs;
 
   json2yaml = haskell.lib.compose.justStaticExecutables haskellPackages.json2yaml;
 
-  kddockwidgets = libsForQt5.callPackage ../development/libraries/kddockwidgets { };
+  kddockwidgets = callPackage ../development/libraries/kddockwidgets { };
 
   keybinder = callPackage ../development/libraries/keybinder {
     automake = automake111x;
