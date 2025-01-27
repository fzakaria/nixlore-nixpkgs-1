From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qscintilla: 2.13.2 -> 2.14.1
Date: Mon, 27 Jan 2025 17:33:44 +0000
Message-ID: <377360.patch.717e5ab690bf@nixpkgs.nixlore.dev>
In-Reply-To: <377360@nixpkgs.nixlore.dev>
References: <377360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377360/commits/717e5ab690bf2e299240c78648cccfceb5f42e95
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qscintilla/default.nix          | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
index 5456aa0811e2..cdc2ff5d80bc 100644
--- a/pkgs/development/libraries/qscintilla/default.nix
+++ b/pkgs/development/libraries/qscintilla/default.nix
@@ -9,16 +9,16 @@
   fixDarwinDylibNames,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qscintilla-qt5";
-  version = "2.13.2";
+  version = "2.14.1";
 
   src = fetchurl {
-    url = "https://www.riverbankcomputing.com/static/Downloads/QScintilla/${version}/QScintilla_src-${version}.tar.gz";
-    sha256 = "sha256-tsfl8ntR0l8J/mz4Sumn8Idq8NZdjMtVEQnm57JYhfQ=";
+    url = "https://www.riverbankcomputing.com/static/Downloads/QScintilla/${finalAttrs.version}/QScintilla_src-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-3+E8asydhd/Lp2zMgGHnGiI5V6bALzw0OzCp1DpM3U0=";
   };
 
-  sourceRoot = "QScintilla_src-${version}/src";
+  sourceRoot = "QScintilla_src-${finalAttrs.version}/src";
 
   buildInputs = [ qtbase ];
 
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
       --replace '$$[QT_INSTALL_DATA]'         $out/share
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Qt port of the Scintilla text editing library";
     longDescription = ''
       QScintilla is a port to Qt of Neil Hodgson's Scintilla C++ editor
@@ -67,10 +67,10 @@ stdenv.mkDerivation rec {
       background colours and multiple fonts.
     '';
     homepage = "https://www.riverbankcomputing.com/software/qscintilla/intro";
-    license = with licenses; [ gpl3 ]; # and commercial
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    platforms = lib.platforms.unix;
     # ld: library not found for -lcups
     broken = stdenv.hostPlatform.isDarwin && lib.versionAtLeast qtbase.version "6";
   };
-}
+})
