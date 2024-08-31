From: "jh-devv" <jesper.halenius@jh-devv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] stardrop: add nxm protocol support
Date: Sat, 31 Aug 2024 17:57:09 +0000
Message-ID: <338661.patch.d67e20df8910@nixpkgs.nixlore.dev>
In-Reply-To: <338661@nixpkgs.nixlore.dev>
References: <338661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338661/commits/d67e20df89101453d483dab02aa21793bd90ba1e
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardrop/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/stardrop/package.nix b/pkgs/by-name/st/stardrop/package.nix
index 2d3ad17028d7..53a95e8f106e 100644
--- a/pkgs/by-name/st/stardrop/package.nix
+++ b/pkgs/by-name/st/stardrop/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  iconConvTools,
   fetchFromGitHub,
   buildFHSEnv,
   appimageTools,
@@ -34,25 +35,31 @@ let
     dotnet-runtime = dotnetCorePackages.runtime_7_0;
     nugetDeps = ./deps.nix;
 
+    nativeBuildInputs = [
+      copyDesktopItems
+      iconConvTools
+    ];
+
     postInstall = ''
-      mkdir -pv $out/share/icon/
-      cp Stardrop/Assets/icon.ico $out/share/icon/stardrop.ico
       for theme in ${lib.concatStringsSep " " (map (t: "${t}") extraThemes)}; do
         cp -rv $theme $out/lib/stardrop/Themes/
       done
     '';
 
-    nativeBuildInputs = [ copyDesktopItems ];
+    postFixup = ''
+      icoFileToHiColorTheme $src/Stardrop/Assets/icon.ico stardrop $out
+    '';
 
     desktopItems = [
       (makeDesktopItem {
         name = "Stardrop";
-        exec = "stardrop";
+        exec = "stardrop --nxm %u";
         icon = "stardrop";
-        desktopName = "stardrop";
+        desktopName = "Stardrop";
         comment = meta.description;
         categories = [ "Game" ];
         startupWMClass = "stardrop";
+        mimeTypes = [ "x-scheme-handler/nxm" ];
       })
     ];
   };
