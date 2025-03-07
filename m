From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] extremetuxracer: use sfml_2
Date: Fri, 07 Mar 2025 00:25:11 +0000
Message-ID: <387764.patch.f4d104a7d899@nixpkgs.nixlore.dev>
In-Reply-To: <387764@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764/commits/f4d104a7d899f2b85fa575ce996c8b7cb1307770
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extremetuxracer/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ex/extremetuxracer/package.nix b/pkgs/by-name/ex/extremetuxracer/package.nix
index 0b64b85637d5..b2c6b1799f65 100644
--- a/pkgs/by-name/ex/extremetuxracer/package.nix
+++ b/pkgs/by-name/ex/extremetuxracer/package.nix
@@ -9,7 +9,7 @@
   tcl,
   libglut,
   freetype,
-  sfml,
+  sfml_2,
   libXi,
   libXmu,
   libXext,
@@ -22,13 +22,13 @@
   intltool,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "0.8.4";
   pname = "extremetuxracer";
 
   src = fetchurl {
-    url = "mirror://sourceforge/extremetuxracer/etr-${version}.tar.xz";
-    sha256 = "sha256-+jKFzAx1Wlr/Up8/LOo1FkgRFMa0uOHsB2n+7/BHc+U=";
+    url = "mirror://sourceforge/extremetuxracer/etr-${finalAttrs.version}.tar.xz";
+    hash = "sha256-+jKFzAx1Wlr/Up8/LOo1FkgRFMa0uOHsB2n+7/BHc+U=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     tcl
     libglut
     freetype
-    sfml
+    sfml_2
     libXi
     libXmu
     libXext
@@ -71,4 +71,4 @@ stdenv.mkDerivation rec {
     mainProgram = "etr";
     platforms = with lib.platforms; linux;
   };
-}
+})
