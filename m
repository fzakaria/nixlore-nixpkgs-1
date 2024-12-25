From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] qt6Packages.libqtpas: init at 3.6-0
Date: Wed, 25 Dec 2024 21:21:26 +0000
Message-ID: <368201.patch.542c24caaf45@nixpkgs.nixlore.dev>
In-Reply-To: <368201@nixpkgs.nixlore.dev>
References: <368201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368201/commits/542c24caaf45b8d5b1a52e06de48e4ac5975e98c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fpc/libqtpas.nix | 27 ++++++++++++++-------
 pkgs/top-level/qt6-packages.nix             |  3 +++
 2 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/fpc/libqtpas.nix b/pkgs/development/compilers/fpc/libqtpas.nix
index 9c85456a1cb0..5cce2ae6de4f 100644
--- a/pkgs/development/compilers/fpc/libqtpas.nix
+++ b/pkgs/development/compilers/fpc/libqtpas.nix
@@ -4,32 +4,41 @@
   lazarus,
   qmake,
   qtbase,
-  qtx11extras,
+  # Not in Qt6 anymore
+  qtx11extras ? null,
 }:
 
+let
+  qtVersion = lib.versions.major qtbase.version;
+in
 stdenv.mkDerivation {
   pname = "libqtpas";
   inherit (lazarus) version src;
 
-  sourceRoot = "lazarus/lcl/interfaces/qt5/cbindings";
+  sourceRoot = "lazarus/lcl/interfaces/qt${qtVersion}/cbindings";
 
   postPatch = ''
-    substituteInPlace Qt5Pas.pro \
+    substituteInPlace Qt${qtVersion}Pas.pro \
       --replace 'target.path = $$[QT_INSTALL_LIBS]' "target.path = $out/lib"
   '';
 
   nativeBuildInputs = [ qmake ];
 
-  buildInputs = [
-    qtbase
-    qtx11extras
-  ];
+  buildInputs =
+    [
+      qtbase
+    ]
+    ++ lib.optionals (qtVersion == "5") [
+      qtx11extras
+    ];
 
   dontWrapQtApps = true;
 
   meta = with lib; {
-    description = "Free Pascal Qt5 binding library";
-    homepage = "https://wiki.freepascal.org/Qt5_Interface#libqt5pas";
+    description = "Free Pascal Qt${qtVersion} binding library";
+    homepage =
+      "https://wiki.freepascal.org/Qt${qtVersion}_Interface"
+      + lib.optionalString (qtVersion == "5") "#libqt5pas";
     maintainers = with maintainers; [ sikmir ];
     inherit (lazarus.meta) license platforms;
   };
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 84b5ea164ffb..d2d084b60b4b 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -55,6 +55,9 @@ makeScopeWithSplicing' {
   futuresql = callPackage ../development/libraries/futuresql { };
   kquickimageedit = callPackage ../development/libraries/kquickimageedit { };
   libqaccessibilityclient = callPackage ../development/libraries/libqaccessibilityclient { };
+
+  libqtpas = callPackage ../development/compilers/fpc/libqtpas.nix { };
+
   libquotient = callPackage ../development/libraries/libquotient { };
   mlt = pkgs.mlt.override {
     qt = qt6;
