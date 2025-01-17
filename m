From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.deepin-pdfium: fix strictDeps build
Date: Fri, 17 Jan 2025 07:53:41 +0000
Message-ID: <374478.patch.ebf16c9c616c@nixpkgs.nixlore.dev>
In-Reply-To: <374478@nixpkgs.nixlore.dev>
References: <374478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374478/commits/ebf16c9c616ce63432054e4369039b2186bc7b04
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/library/deepin-pdfium/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/deepin/library/deepin-pdfium/default.nix b/pkgs/desktops/deepin/library/deepin-pdfium/default.nix
index 94db61834bb0..5d904914218d 100644
--- a/pkgs/desktops/deepin/library/deepin-pdfium/default.nix
+++ b/pkgs/desktops/deepin/library/deepin-pdfium/default.nix
@@ -2,9 +2,12 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  freetype,
+  icu,
   libsForQt5,
   pkg-config,
   libchardet,
+  libjpeg,
   lcms2,
   openjpeg,
 }:
@@ -28,13 +31,16 @@ stdenv.mkDerivation rec {
   dontWrapQtApps = true;
 
   buildInputs = [
+    freetype
+    icu
     libchardet
+    libjpeg
     lcms2
     openjpeg
   ];
 
   meta = with lib; {
-    description = "development library for pdf on deepin";
+    description = "Development library for PDF on deepin";
     homepage = "https://github.com/linuxdeepin/deepin-pdfium";
     license = licenses.lgpl3Plus;
     platforms = platforms.linux;
