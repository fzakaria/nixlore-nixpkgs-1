From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insulator2: clean up dependencies and fix structure of $out
Date: Sat, 17 May 2025 03:14:52 +0000
Message-ID: <407804.patch.a067794eec4e@nixpkgs.nixlore.dev>
In-Reply-To: <407804@nixpkgs.nixlore.dev>
References: <407804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407804/commits/a067794eec4e6b2af87ee0a102486ea5ceb72c72
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/insulator2/package.nix | 57 ++++++++++++--------------
 1 file changed, 27 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/in/insulator2/package.nix b/pkgs/by-name/in/insulator2/package.nix
index 9e5d2c2eac0f..b74147d0e620 100644
--- a/pkgs/by-name/in/insulator2/package.nix
+++ b/pkgs/by-name/in/insulator2/package.nix
@@ -1,26 +1,26 @@
 {
   lib,
-  cmake,
-  dbus,
+  stdenv,
+
   fetchFromGitHub,
   fetchYarnDeps,
-  openssl,
+
+  cargo,
+  cargo-tauri_1,
+  cmake,
+  jq,
+  moreutils,
+  nodejs-slim,
   pkg-config,
+  rustc,
+  rustPlatform,
+  yarnConfigHook,
+
+  cyrus_sasl,
   freetype,
   libsoup_2_4,
-  gtk3,
+  openssl,
   webkitgtk_4_0,
-  perl,
-  cyrus_sasl,
-  stdenv,
-  yarnConfigHook,
-  nodejs-slim,
-  cargo-tauri_1,
-  cargo,
-  rustPlatform,
-  rustc,
-  jq,
-  moreutils,
 }:
 
 stdenv.mkDerivation rec {
@@ -60,36 +60,33 @@ stdenv.mkDerivation rec {
   cargoRoot = "backend/";
   buildAndTestSubdir = cargoRoot;
 
-  dontUseCmakeConfigure = true;
+  strictDeps = true;
 
-  preInstall = ''
-    mkdir -p "$out"
-  '';
+  dontUseCmakeConfigure = true;
 
   nativeBuildInputs = [
-    cmake
-    pkg-config
-    perl
-    rustPlatform.cargoSetupHook
     cargo
-    rustc
     cargo-tauri_1.hook
-    yarnConfigHook
-    nodejs-slim
-    cyrus_sasl
+    cmake
     jq
     moreutils # for sponge
+    nodejs-slim
+    pkg-config
+    rustc
+    rustPlatform.cargoSetupHook
+    yarnConfigHook
   ];
 
   buildInputs = [
-    dbus
-    openssl.out
+    cyrus_sasl
     freetype
     libsoup_2_4
-    gtk3
+    openssl
     webkitgtk_4_0
   ];
 
+  env.OPENSSL_NO_VENDOR = 1;
+
   meta = with lib; {
     description = "Client UI to inspect Kafka topics, consume, produce and much more";
     homepage = "https://github.com/andrewinci/insulator2";
