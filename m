From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calamares: update to qt6
Date: Fri, 18 Apr 2025 08:01:41 +0000
Message-ID: <399668.patch.5167c0b8c041@nixpkgs.nixlore.dev>
In-Reply-To: <399668@nixpkgs.nixlore.dev>
References: <399668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399668/commits/5167c0b8c041235ced6c83f52d80e596a5209618
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

calamares is the only remaining dependency on qt5.qtwebengine
in the graphical installer
---
 ...4-Adds-unfree-qml-to-packagechooserq.patch |  8 ++---
 pkgs/tools/misc/calamares/default.nix         | 36 ++++++++-----------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 19 insertions(+), 27 deletions(-)

diff --git a/pkgs/tools/misc/calamares/0004-Adds-unfree-qml-to-packagechooserq.patch b/pkgs/tools/misc/calamares/0004-Adds-unfree-qml-to-packagechooserq.patch
index 97961c265b10..9dd9d36d5014 100644
--- a/pkgs/tools/misc/calamares/0004-Adds-unfree-qml-to-packagechooserq.patch
+++ b/pkgs/tools/misc/calamares/0004-Adds-unfree-qml-to-packagechooserq.patch
@@ -4,17 +4,17 @@ Date: Thu, 1 Aug 2024 16:00:43 -0400
 Subject: [PATCH] Adds unfree qml to packagechooserq
 
 ---
- .../packagechooserq/packagechooserq.qrc       |  1 +
+ .../packagechooserq/packagechooserq-qt6.qrc   |  1 +
  .../packagechooserq@unfree.qml                | 75 +++++++++++++++++++
  src/modules/packagechooserq/unfree.conf       | 11 +++
  3 files changed, 87 insertions(+)
  create mode 100644 src/modules/packagechooserq/packagechooserq@unfree.qml
  create mode 100644 src/modules/packagechooserq/unfree.conf
 
-diff --git a/src/modules/packagechooserq/packagechooserq.qrc b/src/modules/packagechooserq/packagechooserq.qrc
+diff --git a/src/modules/packagechooserq/packagechooserq-qt6.qrc b/src/modules/packagechooserq/packagechooserq-qt6.qrc
 index 1b892dce1..ee80a934b 100644
---- a/src/modules/packagechooserq/packagechooserq.qrc
-+++ b/src/modules/packagechooserq/packagechooserq.qrc
+--- a/src/modules/packagechooserq/packagechooserq-qt6.qrc
++++ b/src/modules/packagechooserq/packagechooserq-qt6.qrc
 @@ -4,5 +4,6 @@
          <file>images/libreoffice.jpg</file>
          <file>images/no-selection.png</file>
diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
index ecab0d9c0fab..f9b4ccc59d00 100644
--- a/pkgs/tools/misc/calamares/default.nix
+++ b/pkgs/tools/misc/calamares/default.nix
@@ -4,33 +4,25 @@
   boost,
   cmake,
   extra-cmake-modules,
-  kparts,
-  kpmcore,
-  kirigami2,
-  kservice,
+  kdePackages,
   libatasmart,
   libxcb,
   yaml-cpp,
   libpwquality,
   parted,
-  polkit-qt,
   python3,
-  qtbase,
-  qtquickcontrols,
-  qtsvg,
-  qttools,
-  qtwebengine,
+  qt6,
+  stdenv,
   util-linux,
   tzdata,
   ckbcomp,
   xkeyboard_config,
-  mkDerivation,
   nixos-extensions ? false,
   # passthru.tests
   calamares-nixos,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "calamares";
   version = "3.3.13";
 
@@ -60,25 +52,25 @@ mkDerivation rec {
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
+    qt6.wrapQtAppsHook
   ];
   buildInputs = [
     boost
-    kparts.dev
-    kpmcore.out
-    kservice.dev
-    kirigami2
+    kdePackages.kparts.dev
+    kdePackages.kpmcore.dev
+    kdePackages.kservice.dev
+    kdePackages.kirigami
     libatasmart
     libxcb
     yaml-cpp
     libpwquality
     parted
-    polkit-qt
+    kdePackages.polkit-qt-1
     python3
-    qtbase
-    qtquickcontrols
-    qtsvg
-    qttools
-    qtwebengine.dev
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qttools
+    qt6.qtwebengine.dev
     util-linux
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b4db4c33be0..6244f1d6d76b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1992,7 +1992,7 @@ with pkgs;
       '';
     });
 
-  calamares = libsForQt5.callPackage ../tools/misc/calamares {
+  calamares = callPackage ../tools/misc/calamares {
     boost = boost.override {
       enablePython = true;
       python = python3;
