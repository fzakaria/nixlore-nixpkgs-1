From: "Purin" <118902463+Dylouwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] modrinth-app: 0.9.0 -> 0.9.3
Date: Thu, 03 Apr 2025 07:59:54 +0000
Message-ID: <395691.patch.5e711fbab63d@nixpkgs.nixlore.dev>
In-Reply-To: <395691@nixpkgs.nixlore.dev>
References: <395691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395691/commits/5e711fbab63d5bc6af1513dd8126bd396d4bfed1
X-GitHub-Login: Dylouwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/modrinth/code/compare/refs/tags/v0.9.0...v0.9.3
---
 .../mo/modrinth-app-unwrapped/package.nix     | 72 +++++++------------
 1 file changed, 24 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index 1323ac457f59..bee325d2d6b0 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -1,37 +1,22 @@
-{
-  lib,
-  stdenv,
-  cacert,
-  cargo-tauri,
-  desktop-file-utils,
-  fetchFromGitHub,
-  makeBinaryWrapper,
-  nodejs,
-  openssl,
-  pkg-config,
-  pnpm_9,
-  rustPlatform,
-  turbo,
-  webkitgtk_4_1,
-}:
+{ lib, stdenv, cacert, cargo-tauri, desktop-file-utils, fetchFromGitHub
+, makeBinaryWrapper, nodejs, openssl, pkg-config, pnpm_9, rustPlatform, turbo
+, webkitgtk_4_1, }:
 
-let
-  pnpm = pnpm_9;
-in
+let pnpm = pnpm_9;
 
-rustPlatform.buildRustPackage rec {
+in rustPlatform.buildRustPackage rec {
   pname = "modrinth-app-unwrapped";
-  version = "0.9.0";
+  version = "0.9.3";
 
   src = fetchFromGitHub {
     owner = "modrinth";
     repo = "code";
     tag = "v${version}";
-    hash = "sha256-uDG+WHeMY/quzF8mHBn5o8xod4/G5+S4/zD2lbqdN0M=";
+    hash = "sha256-h+zj4Hm7v8SU6Zy0rIWbOknXVdSDf8b1d4q6M12J5Lc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-D9hkdliyKc8m9i2D9pG3keGmZsx+rzrgVXZws9Ot24I=";
+  cargoHash = "sha256-RrXSBgVh4UZFHcgUWhUjE7rEm/RZFDSDCpXS22gVjZ0=";
 
   pnpmDeps = pnpm.fetchDeps {
     inherit pname version src;
@@ -47,31 +32,25 @@ rustPlatform.buildRustPackage rec {
     pnpm.configHook
   ] ++ lib.optional stdenv.hostPlatform.isDarwin makeBinaryWrapper;
 
-  buildInputs = [ openssl ] ++ lib.optional stdenv.hostPlatform.isLinux webkitgtk_4_1;
+  buildInputs = [ openssl ]
+    ++ lib.optional stdenv.hostPlatform.isLinux webkitgtk_4_1;
 
   # Tests fail on other, unrelated packages in the monorepo
-  cargoTestFlags = [
-    "--package"
-    "theseus_gui"
-  ];
+  cargoTestFlags = [ "--package" "theseus_gui" ];
 
-  env = {
-    TURBO_BINARY_PATH = lib.getExe turbo;
-  };
+  env = { TURBO_BINARY_PATH = lib.getExe turbo; };
 
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      makeBinaryWrapper "$out"/Applications/Modrinth\ App.app/Contents/MacOS/Modrinth\ App "$out"/bin/ModrinthApp
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      desktop-file-edit \
-        --set-comment "Modrinth's game launcher" \
-        --set-key="StartupNotify" --set-value="true" \
-        --set-key="Categories" --set-value="Game;ActionGame;AdventureGame;Simulation;" \
-        --set-key="Keywords" --set-value="game;minecraft;mc;" \
-        --set-key="StartupWMClass" --set-value="ModrinthApp" \
-        $out/share/applications/Modrinth\ App.desktop
-    '';
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    makeBinaryWrapper "$out"/Applications/Modrinth\ App.app/Contents/MacOS/Modrinth\ App "$out"/bin/ModrinthApp
+  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+    desktop-file-edit \
+      --set-comment "Modrinth's game launcher" \
+      --set-key="StartupNotify" --set-value="true" \
+      --set-key="Categories" --set-value="Game;ActionGame;AdventureGame;Simulation;" \
+      --set-key="Keywords" --set-value="game;minecraft;mc;" \
+      --set-key="StartupWMClass" --set-value="ModrinthApp" \
+      $out/share/applications/Modrinth\ App.desktop
+  '';
 
   meta = {
     description = "Modrinth's game launcher";
@@ -80,10 +59,7 @@ rustPlatform.buildRustPackage rec {
       and keep them up to date, all in one neat little package
     '';
     homepage = "https://modrinth.com";
-    license = with lib.licenses; [
-      gpl3Plus
-      unfreeRedistributable
-    ];
+    license = with lib.licenses; [ gpl3Plus unfreeRedistributable ];
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "ModrinthApp";
     platforms = with lib; platforms.linux ++ platforms.darwin;
