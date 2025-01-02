From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckan: Install desktop file and icons
Date: Thu, 02 Jan 2025 06:35:58 +0000
Message-ID: <370141.patch.ba58e46cc70c@nixpkgs.nixlore.dev>
In-Reply-To: <370141@nixpkgs.nixlore.dev>
References: <370141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370141/commits/ba58e46cc70cdaf6b046df1f2d20fc47f6698b49
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ck/ckan/package.nix | 41 +++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ck/ckan/package.nix b/pkgs/by-name/ck/ckan/package.nix
index ba33a6737582..d7e846f579a6 100644
--- a/pkgs/by-name/ck/ckan/package.nix
+++ b/pkgs/by-name/ck/ckan/package.nix
@@ -6,6 +6,9 @@
   mono,
   gtk2,
   curl,
+  imagemagick,
+  copyDesktopItems,
+  makeDesktopItem,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,9 +20,19 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-SK2eKdH/bm+W+qU8XUHRD9uffmfp5bR4dBvBEUKCm8E=";
   };
 
+  icon = fetchurl {
+    url = "https://raw.githubusercontent.com/KSP-CKAN/CKAN/450e2f960e1a3fee4ab7cf74ad56bddc5296fc7e/assets/ckan-256.png";
+    hash = "sha256-BJvuOz8NWmzpYzzhveeq6rcuqXIxQqxtBIcRvobx+TY=";
+  };
+
   dontUnpack = true;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    copyDesktopItems
+    imagemagick
+    makeWrapper
+  ];
+
   buildInputs = [ mono ];
 
   libraries = lib.makeLibraryPath [
@@ -30,12 +43,38 @@ stdenv.mkDerivation rec {
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
+    for size in 16 24 48 64 96 128 256; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      magick -background none ${icon} -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/${pname}.png
+    done
     install -m 644 -D $src $out/bin/ckan.exe
     makeWrapper ${mono}/bin/mono $out/bin/ckan \
       --add-flags $out/bin/ckan.exe \
       --set LD_LIBRARY_PATH $libraries
+    runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ckan";
+      comment = "The Comprehensive Kerbal Archive Network Client";
+      desktopName = "CKAN";
+      categories = [
+        "Game"
+        "PackageManager"
+      ];
+      exec = "ckan";
+      icon = "ckan";
+      keywords = [
+        "Kerbal Space Program"
+        "KSP"
+        "Mod"
+      ];
+      extraConfig.X-GNOME-SingleWindow = "true";
+    })
+  ];
+
   meta = with lib; {
     description = "Mod manager for Kerbal Space Program";
     mainProgram = "ckan";
