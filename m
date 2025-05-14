From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capacities: init at 1.48.7
Date: Wed, 14 May 2025 11:38:23 +0000
Message-ID: <360002.r2839759448@nixpkgs.nixlore.dev>
In-Reply-To: <360002@nixpkgs.nixlore.dev>
References: <360002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360002#pullrequestreview-2839759448
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I compiled my changes to a small patch you can apply:
```diff
diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
index 287c33a8ffa2..f981fa433a11 100644
--- a/pkgs/by-name/ca/capacities/package.nix
+++ b/pkgs/by-name/ca/capacities/package.nix
@@ -4,22 +4,21 @@
   makeWrapper,
   imagemagick,
   lib,
-  ...
 }:
 let
   pname = "capacities";
-  version = "1.43.34";
+  version = "1.48.6";
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "https://capacities-desktop-app.fra1.cdn.digitaloceanspaces.com/Capacities-1.43.34.AppImage";
-    sha256 = "sha256-2XQOog60plA8yJX/y+89Us0fTGB2BPiKnLyCS2AjrXI=";
+    url = "https://capacities-desktop-app.fra1.cdn.digitaloceanspaces.com/Capacities-${version}.AppImage";
+    hash = "sha256-s1L4Ng7JauGUHDpNNvnmFLews/r5JLbdaCN857wABdA=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit name src; };
 in
-appimageTools.wrapType2 rec {
-  inherit name src;
+appimageTools.wrapType2 {
+  inherit name src version;
 
   extraInstallCommands = ''
     mv $out/bin/${name} $out/bin/capacities
@@ -33,9 +32,9 @@ appimageTools.wrapType2 rec {
       exit 1
     else
       # Install and modify the desktop file
-      install -m 444 -D ${appimageContents}/capacities.desktop $out/share/applications/${pname}.desktop
-      substituteInPlace $out/share/applications/${pname}.desktop \
-        --replace 'Exec=capacities' 'Exec=${pname}'
+      install -m 444 -D ${appimageContents}/capacities.desktop $out/share/applications/capacities.desktop
+      substituteInPlace $out/share/applications/capacities.desktop \
+        --replace-fail 'Exec=capacities' 'Exec=capacities'
     fi
 
     # Check for required icon file
@@ -44,8 +43,8 @@ appimageTools.wrapType2 rec {
       exit 1
     else
       # Resize and install the icon
-      ${imagemagick}/bin/magick ${appimageContents}/capacities.png -resize 512x512 ${pname}_512.png
-      install -m 444 -D ${pname}_512.png $out/share/icons/hicolor/512x512/apps/${pname}.png
+      ${lib.getExe imagemagick} ${appimageContents}/capacities.png -resize 512x512 capacities_512.png
+      install -m 444 -D capacities_512.png $out/share/icons/hicolor/512x512/apps/capacities.png
     fi
   '';
```
