From: "jh-devv" <jesper.halenius@jh-devv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] stardrop: fix icons and theming
Date: Sat, 31 Aug 2024 17:57:10 +0000
Message-ID: <338661.patch.d449a5a46bc5@nixpkgs.nixlore.dev>
In-Reply-To: <338661@nixpkgs.nixlore.dev>
References: <338661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338661/commits/d449a5a46bc5952b74db3db0654dd58ad300811d
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardrop/package.nix  |  22 ++++++++++++----------
 pkgs/by-name/st/stardrop/stardrop.ico | Bin 0 -> 6533 bytes
 2 files changed, 12 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/st/stardrop/stardrop.ico

diff --git a/pkgs/by-name/st/stardrop/package.nix b/pkgs/by-name/st/stardrop/package.nix
index 53a95e8f106e..16b133a8adcb 100644
--- a/pkgs/by-name/st/stardrop/package.nix
+++ b/pkgs/by-name/st/stardrop/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  iconConvTools,
+  imagemagick,
   fetchFromGitHub,
   buildFHSEnv,
   appimageTools,
@@ -37,25 +37,27 @@ let
 
     nativeBuildInputs = [
       copyDesktopItems
-      iconConvTools
+      imagemagick
     ];
 
-    postInstall = ''
-      for theme in ${lib.concatStringsSep " " (map (t: "${t}") extraThemes)}; do
-        cp -rv $theme $out/lib/stardrop/Themes/
-      done
-    '';
+    postInstall = builtins.concatStringsSep "\n" (
+      map (theme: "cp ${theme} $out/lib/stardrop/Themes/${builtins.baseNameOf theme}") extraThemes
+    );
 
     postFixup = ''
-      icoFileToHiColorTheme $src/Stardrop/Assets/icon.ico stardrop $out
+      for size in 16 24 32 48 64 128 256; do
+        mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+          magick ${./stardrop.ico} -background none -resize "$size"x"$size" -flatten \
+            $out/share/icons/hicolor/"$size"x"$size"/apps/stardrop.png
+      done;
     '';
 
     desktopItems = [
       (makeDesktopItem {
-        name = "Stardrop";
+        name = "stardrop";
+        desktopName = "Stardrop";
         exec = "stardrop --nxm %u";
         icon = "stardrop";
-        desktopName = "Stardrop";
         comment = meta.description;
         categories = [ "Game" ];
         startupWMClass = "stardrop";
diff --git a/pkgs/by-name/st/stardrop/stardrop.ico b/pkgs/by-name/st/stardrop/stardrop.ico
new file mode 100644
index 0000000000000000000000000000000000000000..b4b4c0337c8cc13317c9260f7cc4dbc55cdc56f2
GIT binary patch
literal 6533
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
V`SE0F(=*VNi>Irf%Q~loCIGE*H=qCj

literal 0
HcmV?d00001

