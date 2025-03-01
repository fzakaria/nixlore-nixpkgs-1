From: "[Assassin]" <ShyAssassin@assassin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrcx: 2025.01.31 -> 2025.03.01
Date: Sat, 01 Mar 2025 00:32:04 +0000
Message-ID: <385950.patch.e2ea484dd67f@nixpkgs.nixlore.dev>
In-Reply-To: <385950@nixpkgs.nixlore.dev>
References: <385950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385950/commits/e2ea484dd67f74f4bed14a719c86f97cafd68544
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcx/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
index e7c618d6b28b..81e4bd785906 100644
--- a/pkgs/by-name/vr/vrcx/package.nix
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -2,14 +2,14 @@
   lib,
   fetchurl,
   appimageTools,
-  dotnet-runtime,
+  dotnet-runtime_9,
 }:
 let
   pname = "vrcx";
-  version = "2025.01.31";
+  version = "2025.03.01";
   filename = builtins.replaceStrings [ "." ] [ "" ] version;
   src = fetchurl {
-    hash = "sha256-hrAsy/yv8GW0mIDA5PJLUs4EYNufPiOplLlmb9pFwX4=";
+    hash = "sha256-d+sqebPDZC0GWtd+5/R1KXIKUbpZ0k9YFupsf29IHCs=";
     url = "https://github.com/vrcx-team/VRCX/releases/download/v${version}/VRCX_${filename}.AppImage";
   };
   appimageContents = appimageTools.extract {
@@ -18,17 +18,17 @@ let
 in
 appimageTools.wrapType2 rec {
   inherit pname version src;
-  extraPkgs = pkgs: [ dotnet-runtime ];
+  extraPkgs = pkgs: [ dotnet-runtime_9 ];
   extraInstallCommands = ''
     install -m 444 -D ${appimageContents}/vrcx.desktop \
-      $out/share/applications/vrcx.desktop
+      $out/share/applications/VRCX.desktop
     install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/256x256/apps/vrcx.png \
-      $out/share/icons/hicolor/256x256/apps/vrcx.png
+      $out/share/icons/hicolor/256x256/apps/VRCX.png
 
-    substituteInPlace $out/share/applications/vrcx.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
-    substituteInPlace $out/share/applications/vrcx.desktop \
-      --replace-fail 'Icon=VRCX' "Icon=$out/share/icons/hicolor/256x256/apps/vrcx.png"
+    substituteInPlace $out/share/applications/VRCX.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname} --no-install --ozone-platform-hint=auto'
+    substituteInPlace $out/share/applications/VRCX.desktop \
+      --replace-fail 'Icon=VRCX' "Icon=$out/share/icons/hicolor/256x256/apps/VRCX.png"
   '';
 
   meta = {
@@ -42,6 +42,6 @@ appimageTools.wrapType2 rec {
     downloadPage = "https://github.com/vrcx-team/VRCX/releases";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ ShyAssassin ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 }
