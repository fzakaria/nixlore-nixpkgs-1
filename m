From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vdr-markad: 3.6.0 -> 4.2.5
Date: Sat, 02 Nov 2024 10:45:53 +0000
Message-ID: <353084.patch.709c75309a5f@nixpkgs.nixlore.dev>
In-Reply-To: <353084@nixpkgs.nixlore.dev>
References: <353084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353084/commits/709c75309a5f7b94c1d97afdadb9ef2508859a21
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/vdr/markad/default.nix | 28 ++++++++++---------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/video/vdr/markad/default.nix b/pkgs/applications/video/vdr/markad/default.nix
index c86a8ff29643..96375c04a5aa 100644
--- a/pkgs/applications/video/vdr/markad/default.nix
+++ b/pkgs/applications/video/vdr/markad/default.nix
@@ -1,21 +1,25 @@
-{ lib
-, stdenv
-, vdr
-, fetchFromGitHub
-, ffmpeg
+{
+  lib,
+  stdenv,
+  vdr,
+  fetchFromGitHub,
+  ffmpeg,
 }:
 stdenv.mkDerivation rec {
   pname = "vdr-markad";
-  version = "3.6.0";
+  version = "4.2.5";
 
   src = fetchFromGitHub {
     repo = "vdr-plugin-markad";
     owner = "kfb77";
-    sha256 = "sha256-O958GNQI6Z+m4sIJfGQzLaCrzyrdpn+ZY8COx7RoUZs=";
+    hash = "sha256-zN52wyER1PuMr0oAj/BWaiX7kHqq5qW8JZqGXrVPtbU=";
     rev = "V${version}";
   };
 
-  buildInputs = [ vdr ffmpeg ];
+  buildInputs = [
+    vdr
+    ffmpeg
+  ];
 
   postPatch = ''
     substituteInPlace command/Makefile --replace '/usr' ""
@@ -35,13 +39,11 @@ stdenv.mkDerivation rec {
 
   installFlags = buildFlags;
 
-  meta = with lib; {
+  meta = {
     inherit (src.meta) homepage;
     description = "Plugin for VDR that marks advertisements";
     mainProgram = "markad";
-    maintainers = [ maintainers.ck3d ];
-    license = licenses.gpl2;
-    inherit (vdr.meta) platforms;
+    maintainers = [ lib.maintainers.ck3d ];
+    inherit (vdr.meta) platforms license;
   };
-
 }
