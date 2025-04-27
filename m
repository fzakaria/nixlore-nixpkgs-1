From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] vrcx: Add desktop item, move $out/lib to $out/share
Date: Sun, 27 Apr 2025 00:37:21 +0000
Message-ID: <402174.patch.8e4d39ec1b54@nixpkgs.nixlore.dev>
In-Reply-To: <402174@nixpkgs.nixlore.dev>
References: <402174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402174/commits/8e4d39ec1b540c5614e795690690c2e369bf11e2
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcx/package.nix | 36 +++++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
index dea67517ddb8..508149e1d899 100644
--- a/pkgs/by-name/vr/vrcx/package.nix
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
+  fetchFromGitHub,
+  buildDotnetModule,
+  dotnetCorePackages,
   buildNpmPackage,
   electron_34,
   makeWrapper,
-  buildDotnetModule,
-  fetchFromGitHub,
-  dotnetCorePackages,
+  copyDesktopItems,
+  makeDesktopItem,
 }:
 let
   pname = "vrcx";
@@ -48,6 +50,7 @@ buildNpmPackage {
 
   nativeBuildInputs = [
     makeWrapper
+    copyDesktopItems
   ];
 
   buildPhase = ''
@@ -65,18 +68,35 @@ buildNpmPackage {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/lib/vrcx
-    cp -r build/*-unpacked/resources "$out/lib/vrcx/"
-    mkdir -p $out/lib/vrcx/resources/app.asar.unpacked/build
-    cp -r ${backend} "$out/lib/vrcx/resources/app.asar.unpacked/build/Electron"
+    mkdir -p "$out/share/vrcx"
+    cp -r build/*-unpacked/resources "$out/share/vrcx/"
+    mkdir -p $out/share/vrcx/resources/app.asar.unpacked/build
+    cp -r ${backend} "$out/share/vrcx/resources/app.asar.unpacked/build/Electron"
 
     makeWrapper '${electron}/bin/electron' "$out/bin/vrcx" \
-      --add-flags "$out/lib/vrcx/resources/app.asar" \
+      --add-flags "$out/share/vrcx/resources/app.asar" \
       --set NODE_ENV production
 
+    install -Dm644 VRCX.png "$out/share/icons/hicolor/256x256/apps/vrcx.png"
+
     runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "vrcx";
+      desktopName = "VRCX";
+      comment = "Friendship management tool for VRChat";
+      icon = "vrcx";
+      exec = "vrcx";
+      terminal = false;
+      categories = [
+        "Utility"
+        "Application"
+      ];
+    })
+  ];
+
   passthru = {
     inherit backend;
   };
