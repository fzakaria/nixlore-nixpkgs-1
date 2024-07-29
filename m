From: "Marin Kitagawa" <49131888+Marin-Kitagawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Joplin: v3.0.12 -> v3.0.14
Date: Mon, 29 Jul 2024 16:09:30 +0000
Message-ID: <330888.patch.e3c9b504cd78@nixpkgs.nixlore.dev>
In-Reply-To: <330888@nixpkgs.nixlore.dev>
References: <330888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330888/commits/e3c9b504cd783dc3e6f2c007e0471d9d91cdcac9
X-GitHub-Login: Marin-Kitagawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/joplin-desktop/default.nix           | 66 +++++++++++++------
 1 file changed, 45 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/misc/joplin-desktop/default.nix b/pkgs/applications/misc/joplin-desktop/default.nix
index 55acb6ef0db2..f908c1616c9d 100644
--- a/pkgs/applications/misc/joplin-desktop/default.nix
+++ b/pkgs/applications/misc/joplin-desktop/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, appimageTools, fetchurl, makeWrapper, undmg }:
+{
+  lib,
+  stdenv,
+  appimageTools,
+  fetchurl,
+  makeWrapper,
+  undmg,
+}:
 
 let
   pname = "joplin-desktop";
@@ -7,24 +14,26 @@ let
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
 
-  suffix = {
-    x86_64-linux = ".AppImage";
-    x86_64-darwin = ".dmg";
-    aarch64-darwin = "-arm64.dmg";
-  }.${system} or throwSystem;
+  suffix =
+    {
+      x86_64-linux = ".AppImage";
+      x86_64-darwin = ".dmg";
+      aarch64-darwin = "-arm64.dmg";
+    }
+    .${system} or throwSystem;
 
   src = fetchurl {
     url = "https://github.com/laurent22/joplin/releases/download/v${version}/Joplin-${version}${suffix}";
-    sha256 = {
-      x86_64-linux = "sha256-u4wEchyljurmwVZsRnmUBITZUR6SxDxyGczZjXNsJkg=";
-      x86_64-darwin = "sha256-KjNwAnJZGX/DvHDPw15vGlSbJ47s6YT59EalARt1mx4=";
-      aarch64-darwin = "sha256-OYpsHPI+7riMVNAp2JpBlmdFdJUSNqNvBmeYHDw6yzY=";
-    }.${system} or throwSystem;
+    sha256 =
+      {
+        x86_64-linux = "sha256-u4wEchyljurmwVZsRnmUBITZUR6SxDxyGczZjXNsJkg=";
+        x86_64-darwin = "sha256-KjNwAnJZGX/DvHDPw15vGlSbJ47s6YT59EalARt1mx4=";
+        aarch64-darwin = "sha256-OYpsHPI+7riMVNAp2JpBlmdFdJUSNqNvBmeYHDw6yzY=";
+      }
+      .${system} or throwSystem;
   };
 
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
 
   meta = with lib; {
     description = "An open source note taking and to-do application with synchronisation capabilities";
@@ -38,12 +47,24 @@ let
     '';
     homepage = "https://joplinapp.org";
     license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ hugoreeves qjoly ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin"];
+    maintainers = with maintainers; [
+      hugoreeves
+      qjoly
+    ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
   };
 
   linux = appimageTools.wrapType2 rec {
-    inherit pname version src meta;
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
 
     profile = ''
       export LC_ALL=C.UTF-8
@@ -64,7 +85,12 @@ let
   };
 
   darwin = stdenv.mkDerivation {
-    inherit pname version src meta;
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
 
     nativeBuildInputs = [ undmg ];
 
@@ -76,6 +102,4 @@ let
     '';
   };
 in
-if stdenv.isDarwin
-then darwin
-else linux
+if stdenv.isDarwin then darwin else linux
