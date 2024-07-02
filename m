From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libqt5pas: move to qt5/qt6 scopes
Date: Tue, 02 Jul 2024 13:13:24 +0000
Message-ID: <324035.patch.19d20fc90a99@nixpkgs.nixlore.dev>
In-Reply-To: <324035@nixpkgs.nixlore.dev>
References: <324035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324035/commits/19d20fc90a99ae786ebc691abc64f8bb9c122e1c
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fpc/libqt5pas.nix | 24 -------------
 pkgs/development/compilers/fpc/libqtpas.nix  | 38 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 --
 pkgs/top-level/qt5-packages.nix              |  6 +++-
 pkgs/top-level/qt6-packages.nix              |  1 +
 5 files changed, 44 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/compilers/fpc/libqt5pas.nix
 create mode 100644 pkgs/development/compilers/fpc/libqtpas.nix

diff --git a/pkgs/development/compilers/fpc/libqt5pas.nix b/pkgs/development/compilers/fpc/libqt5pas.nix
deleted file mode 100644
index f3ddfe9edc23..000000000000
--- a/pkgs/development/compilers/fpc/libqt5pas.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ mkDerivation, lib, lazarus, qmake, qtbase, qtx11extras }:
-
-mkDerivation {
-  pname = "libqt5pas";
-  inherit (lazarus) version src;
-
-  sourceRoot = "lazarus/lcl/interfaces/qt5/cbindings";
-
-  postPatch = ''
-    substituteInPlace Qt5Pas.pro \
-      --replace 'target.path = $$[QT_INSTALL_LIBS]' "target.path = $out/lib"
-  '';
-
-  nativeBuildInputs = [ qmake ];
-
-  buildInputs = [ qtbase qtx11extras ];
-
-  meta = with lib; {
-    description = "Free Pascal Qt5 binding library";
-    homepage = "https://wiki.freepascal.org/Qt5_Interface#libqt5pas";
-    maintainers = with maintainers; [ sikmir ];
-    inherit (lazarus.meta) license platforms;
-  };
-}
diff --git a/pkgs/development/compilers/fpc/libqtpas.nix b/pkgs/development/compilers/fpc/libqtpas.nix
new file mode 100644
index 000000000000..d28ff9293e0e
--- /dev/null
+++ b/pkgs/development/compilers/fpc/libqtpas.nix
@@ -0,0 +1,38 @@
+{ stdenv
+, lib
+, lazarus
+, qmake
+, qtbase
+, qtx11extras ? null
+}:
+
+let
+  vers = lib.versions.major qtbase.version;
+
+in
+stdenv.mkDerivation {
+  pname = "libqt${vers}pas";
+  inherit (lazarus) version src;
+
+  sourceRoot = "lazarus/lcl/interfaces/qt${vers}/cbindings";
+
+  postPatch = ''
+    substituteInPlace Qt${vers}Pas.pro \
+      --replace-fail 'target.path = $$[QT_INSTALL_LIBS]' "target.path = $out/lib"
+  '';
+
+  nativeBuildInputs = [ qmake ];
+
+  buildInputs = [ qtbase qtx11extras ];
+
+  env.LANG = "C.UTF-8";
+
+  dontWrapQtApps = true;
+
+  meta = {
+    description = "Free Pascal Qt${vers} binding library";
+    homepage = "https://wiki.freepascal.org/Qt${vers}_Interface";
+    maintainers = with lib.maintainers; [ sikmir ];
+    inherit (lazarus.meta) license platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5020c42dfb9..9d9d907153c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22615,8 +22615,6 @@ with pkgs;
 
   libqalculate = callPackage ../development/libraries/libqalculate { };
 
-  libqt5pas = libsForQt5.callPackage ../development/compilers/fpc/libqt5pas.nix { };
-
   librclone = callPackage ../development/libraries/librclone { };
 
   libroxml = callPackage ../development/libraries/libroxml { };
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 331c97d5a4d3..14de9e1ca0cb 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -73,7 +73,7 @@ makeScopeWithSplicing' {
     lib.attrsets.removeAttrs set [ "extend" "override" "overrideScope" "overrideScope'" "overrideDerivation" ]
     // { __attrsFailEvaluation = true; };
 
-in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGear // mauiPackages // qt5 // {
+in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGear // mauiPackages // qt5 // rec {
 
   inherit kdeFrameworks plasmaMobileGear plasma5 kdeGear mauiPackages qt5;
 
@@ -174,6 +174,10 @@ in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdP
 
   libqtav = callPackage ../development/libraries/libqtav { };
 
+  libqtpas = callPackage ../development/compilers/fpc/libqtpas.nix { };
+
+  libqt5pas = libqtpas;
+
   libquotient = callPackage ../development/libraries/libquotient { };
 
   libqaccessibilityclient = callPackage ../development/libraries/libqaccessibilityclient { };
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index aab679783224..8cd26b3be699 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -55,6 +55,7 @@ makeScopeWithSplicing' {
   futuresql = callPackage ../development/libraries/futuresql { };
   kquickimageedit = callPackage ../development/libraries/kquickimageedit { };
   libqaccessibilityclient = callPackage ../development/libraries/libqaccessibilityclient { };
+  libqtpas = callPackage ../development/compilers/fpc/libqtpas.nix { };
   libquotient = callPackage ../development/libraries/libquotient { };
   mlt = pkgs.mlt.override {
     qt = qt6;
