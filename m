From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura-appimage: init at 5.9.0
Date: Sat, 11 Jan 2025 10:18:15 +0000
Message-ID: <372614.c2585194053@nixpkgs.nixlore.dev>
In-Reply-To: <372614@nixpkgs.nixlore.dev>
References: <372614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372614#issuecomment-2585194053
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get automatic updates
```diff
diff --git a/pkgs/by-name/cu/cura-appimage/package.nix b/pkgs/by-name/cu/cura-appimage/package.nix
index c5b4f16297c9..8957584b3163 100644
--- a/pkgs/by-name/cu/cura-appimage/package.nix
+++ b/pkgs/by-name/cu/cura-appimage/package.nix
@@ -7,9 +7,10 @@
   appimageTools,
   copyDesktopItems,
   makeDesktopItem,
+  nix-update-script,
 }:
 
-let
+stdenvNoCC.mkDerivation rec {
   pname = "cura-appimage";
   version = "5.9.0";
 
@@ -52,9 +53,7 @@ let
     done
     QT_QPA_PLATFORM=xcb exec "${curaAppimageToolsWrapped}/bin/${appimageBinName}" "''${args[@]}"
   '';
-in
-stdenvNoCC.mkDerivation rec {
-  inherit pname version;
+
   dontUnpack = true;
 
   nativeBuildInputs = [ copyDesktopItems ];
@@ -107,6 +106,8 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=([56789].+)" ]; };
+
   meta = {
     description = "3D printing software";
     homepage = "https://github.com/ultimaker/cura";
```
