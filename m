From: "mnv" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gimp: v2.10.38 -> v3.0.0-RC1
Date: Thu, 07 Nov 2024 14:57:20 +0000
Message-ID: <354247.patch.96ca755487ef@nixpkgs.nixlore.dev>
In-Reply-To: <354247@nixpkgs.nixlore.dev>
References: <354247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354247/commits/96ca755487efc3df96ac06d6bd8dd78165ff1eb7
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GNOME/gimp/releases/tag/GIMP_3_0_0_RC1
<br />
https://download.gimp.org/gimp/v3.0/
---
 pkgs/applications/graphics/gimp/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index e71cefc6ce06..6b971dda0e4a 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -57,13 +57,13 @@ let
   python = python2.withPackages (pp: [ pp.pygtk ]);
 in stdenv.mkDerivation (finalAttrs: {
   pname = "gimp";
-  version = "2.10.38";
+  version = "3.0.0-rc1";
 
   outputs = [ "out" "dev" ];
 
   src = fetchurl {
-    url = "http://download.gimp.org/pub/gimp/v${lib.versions.majorMinor finalAttrs.version}/gimp-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-UKhF7sEciDH+hmFweVD1uERuNfMO37ms+Y+FwRM/hW4=";
+    url = "https://download.gimp.org/gimp/v${lib.versions.majorMinor finalAttrs.version}/gimp-${finalAttrs.version}.tar.xz";
+    sha256 = "b3d0b264c5e38e789faaf3417003397f3240014c59c7f417f9ca3bd39c5ffb66";
   };
 
   patches = [
@@ -147,7 +147,7 @@ in stdenv.mkDerivation (finalAttrs: {
     python2.pkgs.pygtk
   ];
 
-  # needed by gimp-2.0.pc
+  # needed by gimp-3.0.pc
   propagatedBuildInputs = [
     gegl
   ];
