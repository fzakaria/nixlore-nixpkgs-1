From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seamly2d: 2022-08-15.0339 -> 2025.2.24.204
Date: Fri, 28 Feb 2025 02:32:29 +0000
Message-ID: <385707.patch.0317c88520a2@nixpkgs.nixlore.dev>
In-Reply-To: <385707@nixpkgs.nixlore.dev>
References: <385707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385707/commits/0317c88520a260770d79e72bfa081a05ed350b26
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/seamly2d/default.nix             | 24 ++++++-------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/graphics/seamly2d/default.nix b/pkgs/applications/graphics/seamly2d/default.nix
index beeb92b47ef1..e23057864d65 100644
--- a/pkgs/applications/graphics/seamly2d/default.nix
+++ b/pkgs/applications/graphics/seamly2d/default.nix
@@ -17,22 +17,24 @@
   python3,
   qttools,
   git,
+  qtmultimedia,
 }:
 let
   qtPython = python3.withPackages (pkgs: with pkgs; [ pyqt5 ]);
 in
 stdenv.mkDerivation rec {
   pname = "seamly2d";
-  version = "2022-08-15.0339";
+  version = "2025.2.24.204";
 
   src = fetchFromGitHub {
     owner = "FashionFreedom";
     repo = "Seamly2D";
-    rev = "v${version}";
-    sha256 = "13jxkg84jfz8g52zwhh5jvi23wryzkavwbsfalzr9m04blj5xnik";
+    tag = "v${version}";
+    hash = "sha256-Mz4uXYohMf5SE/NWbFtw3hXEIXBWr3A0zuWGeD+zkQE=";
   };
 
   buildInputs = [
+    qtmultimedia
     git
     qtPython
     qtbase
@@ -56,19 +58,10 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    substituteInPlace common.pri \
-      --replace '$$[QT_INSTALL_HEADERS]/QtXmlPatterns' '${lib.getDev qtxmlpatterns}/include/QtXmlPatterns' \
-      --replace '$$[QT_INSTALL_HEADERS]/QtSvg' '${lib.getDev qtsvg}/include/QtSvg' \
-      --replace '$$[QT_INSTALL_HEADERS]/' '${lib.getDev qtbase}/include/' \
-      --replace '$$[QT_INSTALL_HEADERS]' '${lib.getDev qtbase}'
-    substituteInPlace src/app/translations.pri \
-      --replace '$$[QT_INSTALL_BINS]/$$LRELEASE' '${lib.getDev qttools}/bin/lrelease'
     substituteInPlace src/app/seamly2d/mainwindowsnogui.cpp \
-      --replace 'define PDFTOPS "pdftops"' 'define PDFTOPS "${lib.getBin poppler-utils}/bin/pdftops"'
+      --replace-fail 'define PDFTOPS "pdftops"' 'define PDFTOPS "${lib.getBin poppler-utils}/bin/pdftops"'
     substituteInPlace src/libs/vwidgets/export_format_combobox.cpp \
-      --replace 'define PDFTOPS "pdftops"' 'define PDFTOPS "${lib.getBin poppler-utils}/bin/pdftops"'
-    substituteInPlace src/app/seamlyme/mapplication.cpp \
-      --replace 'diagrams.rcc' '../share/diagrams.rcc'
+      --replace-fail 'define PDFTOPS "pdftops"' 'define PDFTOPS "${lib.getBin poppler-utils}/bin/pdftops"'
   '';
 
   qmakeFlags = [
@@ -83,9 +76,6 @@ stdenv.mkDerivation rec {
   installFlags = [ "INSTALL_ROOT=$(out)" ];
 
   postInstall = ''
-    mv $out/usr/share $out/
-    rmdir $out/usr
-
     mv $out/share/seamly2d/* $out/share/.
     rmdir $out/share/seamly2d
 
