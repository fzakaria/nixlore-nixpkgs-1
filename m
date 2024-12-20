From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] {libsForQt5,qt6Packages}.sailfish-access-control-plugin: init at 0.0.11
Date: Fri, 20 Dec 2024 22:52:00 +0000
Message-ID: <366949.patch.6c7b4c7972b9@nixpkgs.nixlore.dev>
In-Reply-To: <366949@nixpkgs.nixlore.dev>
References: <366949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366949/commits/6c7b4c7972b936ffde0dfd946b82698cfc40f415
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sa/sailfish-access-control/package.nix    | 12 +++-
 .../default.nix                               | 57 +++++++++++++++++++
 pkgs/top-level/qt5-packages.nix               |  2 +
 pkgs/top-level/qt6-packages.nix               |  2 +
 4 files changed, 70 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/libraries/sailfish-access-control-plugin/default.nix

diff --git a/pkgs/by-name/sa/sailfish-access-control/package.nix b/pkgs/by-name/sa/sailfish-access-control/package.nix
index 064739584669..305dc0bbd96b 100644
--- a/pkgs/by-name/sa/sailfish-access-control/package.nix
+++ b/pkgs/by-name/sa/sailfish-access-control/package.nix
@@ -5,7 +5,9 @@
   gitUpdater,
   testers,
   glib,
+  libsForQt5,
   pkg-config,
+  qt6Packages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,9 +53,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gitUpdater { };
-    tests.pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-      versionCheck = true;
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+        versionCheck = true;
+      };
+      qt5 = libsForQt5.sailfish-access-control-plugin;
+      qt6 = qt6Packages.sailfish-access-control-plugin;
     };
   };
 
diff --git a/pkgs/development/libraries/sailfish-access-control-plugin/default.nix b/pkgs/development/libraries/sailfish-access-control-plugin/default.nix
new file mode 100644
index 000000000000..b53b46474f89
--- /dev/null
+++ b/pkgs/development/libraries/sailfish-access-control-plugin/default.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  lib,
+  pkg-config,
+  qmake,
+  qtbase,
+  qtdeclarative,
+  sailfish-access-control,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sailfish-access-control-plugin";
+  inherit (sailfish-access-control) version src patches;
+
+  postPatch = ''
+    substituteInPlace qt/qt.pro \
+      --replace-fail '$$[QT_INSTALL_QML]' '${placeholder "out"}/${qtbase.qtQmlPrefix}'
+  '';
+
+  # QMake doesn't handle strictDeps well
+  strictDeps = false;
+
+  nativeBuildInputs = [
+    pkg-config
+    qmake
+    qtdeclarative # qmlplugindump
+  ];
+
+  buildInputs = [
+    qtdeclarative
+    sailfish-access-control
+  ];
+
+  # Qt plugin
+  dontWrapQtApps = true;
+
+  # sourceRoot breaks patches
+  preConfigure = ''
+    cd qt
+  '';
+
+  # Do all configuring now, not during build
+  postConfigure = ''
+    make qmake_all
+  '';
+
+  meta = {
+    description = "QML interface for sailfish-access-control";
+    inherit (sailfish-access-control.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      platforms
+      ;
+  };
+})
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 0c80734993fb..34d68aa4ae50 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -271,6 +271,8 @@ in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdP
 
   rlottie-qml = callPackage ../development/libraries/rlottie-qml { };
 
+  sailfish-access-control-plugin = callPackage ../development/libraries/sailfish-access-control-plugin { };
+
   sierra-breeze-enhanced = callPackage ../data/themes/kwin-decorations/sierra-breeze-enhanced { useQt5 = true; };
 
   soqt = callPackage ../development/libraries/soqt { };
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 237a4757afb3..002bf6fc59ac 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -111,6 +111,8 @@ makeScopeWithSplicing' {
     suffix = "qt6";
   };
 
+  sailfish-access-control-plugin = callPackage ../development/libraries/sailfish-access-control-plugin { };
+
   # Not a library, but we do want it to be built for every qt version there
   # is, to allow users to choose the right build if needed.
   sddm = kdePackages.callPackage ../applications/display-managers/sddm {};
