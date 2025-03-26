From: "Jean Lucas" <jean@4ray.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] headphones-toolbox: 0.0.5 -> 0.0.7
Date: Wed, 26 Mar 2025 14:52:19 +0000
Message-ID: <393404.patch.2b4de530888b@nixpkgs.nixlore.dev>
In-Reply-To: <393404@nixpkgs.nixlore.dev>
References: <393404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393404/commits/2b4de530888b99d8e5e889b5544ab350c5987a8e
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Source build
- Switch to George Norton's tree for newer releases
- Tauri v2
---
 .../by-name/he/headphones-toolbox/package.nix | 75 +++++++++++--------
 1 file changed, 42 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/he/headphones-toolbox/package.nix b/pkgs/by-name/he/headphones-toolbox/package.nix
index 3b4c5f783729..876717323add 100644
--- a/pkgs/by-name/he/headphones-toolbox/package.nix
+++ b/pkgs/by-name/he/headphones-toolbox/package.nix
@@ -1,52 +1,61 @@
 {
+  cargo-tauri,
+  fetchFromGitHub,
+  fetchYarnDeps,
   lib,
-  stdenv,
-  dpkg,
-  fetchurl,
-  autoPatchelfHook,
-  webkitgtk_4_0,
+  nix-update-script,
+  nodejs,
+  pkg-config,
+  rustPlatform,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+  yarnConfigHook,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  name = "headphones-toolbox";
-  version = "0.0.5";
+rustPlatform.buildRustPackage (rec {
+  pname = "headphones-toolbox";
+  version = "0.0.7";
+  tag = "test-tauri-v2-2";
 
-  src = fetchurl {
-    url = "https://github.com/ploopyco/headphones-toolbox/releases/download/app-v${finalAttrs.version}/ploopy-headphones-toolbox_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-lWjmpybGcL3sbBng8zCTUtwYhlrQ6cCrKkhiu+g9MsE=";
+  src = fetchFromGitHub {
+    owner = "george-norton";
+    repo = "headphones-toolbox";
+    rev = "${tag}";
+    hash = "sha256-X2HTEPxvBzbhfN1vqQVk81Qk1Z+EV+7/SpjZrDHv+fM=";
   };
 
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-  ];
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    hash = "sha256-Ln5U0KKsKm6ZLViZIWfBiBjm/mQNEIxaj4nTR55PcRg=";
+  };
 
-  buildInputs = [
-    webkitgtk_4_0
-  ];
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-VgCxYYNBV45sTzouS5NE7nOUViPj0gJO7DSKlJSAT4U=";
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = cargoRoot;
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    pkg-config
+    wrapGAppsHook3
+    yarnConfigHook
+  ];
 
-    mkdir -p $out/bin
-    mv usr/bin $out
-    mv usr/lib $out
-    mv usr/share $out
+  buildInputs = [ webkitgtk_4_1 ];
 
-    runHook postInstall
-  '';
+  passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "UI for configuring Ploopy Headphones";
     homepage = "https://github.com/ploopyco/headphones-toolbox/";
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Only;
+    mainProgram = "headphones-toolbox";
+    maintainers = with lib.maintainers; [
+      flacks
       knarkzel
       nyabinary
-      flacks
     ];
-    license = licenses.gpl3Only;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "headphones-toolbox";
+    platforms = lib.platforms.linux;
   };
 })
