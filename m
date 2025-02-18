From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plasma-panel-colorizer: fix presets not being listed
Date: Tue, 18 Feb 2025 22:54:38 +0000
Message-ID: <383192.patch.6d7519ecfae5@nixpkgs.nixlore.dev>
In-Reply-To: <383192@nixpkgs.nixlore.dev>
References: <383192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383192/commits/6d7519ecfae50f172975623dd7cc6579416a6ede
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script for listing presets didn't have execute permissions.
This commit adds executable permission for the script
---
 pkgs/by-name/pl/plasma-panel-colorizer/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
index 8e5de5a58e6d..269d67f1ed8f 100644
--- a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
+++ b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
@@ -6,7 +6,6 @@
   kdePackages,
   nix-update-script,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "plasma-panel-colorizer";
   version = "2.4.1";
@@ -23,10 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.extra-cmake-modules
   ];
 
-  buildInputs = [
-    kdePackages.plasma-desktop
-  ];
+  buildInputs = [ kdePackages.plasma-desktop ];
 
+  dontWrapQtApps = true;
   strictDeps = true;
 
   cmakeFlags = [
@@ -35,16 +33,19 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "Qt6_DIR" "${kdePackages.qtbase}/lib/cmake/Qt6")
   ];
 
-  dontWrapQtApps = true;
+  postInstall = ''
+    chmod 755 $out/share/plasma/plasmoids/luisbocanegra.panel.colorizer/contents/ui/tools/list_presets.sh
+  '';
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    changelog = "https://github.com/luisbocanegra/plasma-panel-colorizer/blob/main/CHANGELOG.md";
     description = "Fully-featured widget to bring Latte-Dock and WM status bar customization features to the default KDE Plasma panel";
     homepage = "https://github.com/luisbocanegra/plasma-panel-colorizer";
-    changelog = "https://github.com/luisbocanegra/plasma-panel-colorizer/blob/main/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
     inherit (kdePackages.kwindowsystem.meta) platforms;
   };
 })
