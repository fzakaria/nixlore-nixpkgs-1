From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] trgui-ng: build webui as 'passthru.frontend'
Date: Sun, 18 May 2025 03:23:58 +0000
Message-ID: <408232.patch.2f9b36321ae5@nixpkgs.nixlore.dev>
In-Reply-To: <408232@nixpkgs.nixlore.dev>
References: <408232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408232/commits/2f9b36321ae5c0eb98f715f4d75a6d09fc7da5d4
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To allow using the webui as a `TRANSMISSION_WEB_HOME`.
---
 pkgs/by-name/tr/trgui-ng/package.nix | 67 +++++++++++++++++++---------
 1 file changed, 46 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/tr/trgui-ng/package.nix b/pkgs/by-name/tr/trgui-ng/package.nix
index 01535ead81bc..0d3c0f805fd5 100644
--- a/pkgs/by-name/tr/trgui-ng/package.nix
+++ b/pkgs/by-name/tr/trgui-ng/package.nix
@@ -2,22 +2,18 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchNpmDeps,
   alsa-lib,
+  buildNpmPackage,
   cargo-tauri,
   dbip-country-lite,
   glib,
   libayatana-appindicator,
-  nodejs,
-  npmHooks,
   openssl,
   pkg-config,
   rustPlatform,
   webkitgtk_4_1,
 }:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "TrguiNG";
+let
   version = "1.4.0-unstable-2025-05-18";
 
   src = fetchFromGitHub {
@@ -27,29 +23,58 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-Y3ZSpXmG+wi7x7qanKpRp917alssqF78L27Yt9K9Khs=";
   };
 
-  cargoHash = "sha256-TflzT1BNAciMcxcejrlmIOIjXc1tpm/zX0kjk+dpGiM=";
-
-  npmDeps = fetchNpmDeps {
-    name = "${finalAttrs.pname}-npm-deps-${finalAttrs.version}";
-    inherit (finalAttrs) src;
-    hash = "sha256-sHZHAlV3zVeCmVTlIr0NeS1zxRCKfRMv1w9bW0tOg3g=";
+  meta = {
+    description = "Remote GUI for Transmission torrent daemon";
+    homepage = "https://github.com/openscopeproject/TrguiNG";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ ambroisie ];
   };
 
+  frontend = buildNpmPackage (finalAttrs: {
+    pname = "TrguiNG-frontend";
+    inherit version src;
+    npmDepsHash = "sha256-sHZHAlV3zVeCmVTlIr0NeS1zxRCKfRMv1w9bW0tOg3g=";
+
+    npmBuildScript = "webpack-prod";
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r dist/ $out
+
+      runHook postInstall
+    '';
+
+    env.TRGUING_VERSION = finalAttrs.version;
+
+    meta = meta // {
+      description = "Web UI for Transmission torrent daemon";
+    };
+  });
+in
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "TrguiNG";
+  inherit version src;
+
+  cargoHash = "sha256-TflzT1BNAciMcxcejrlmIOIjXc1tpm/zX0kjk+dpGiM=";
+
   postPatch =
     ''
       cp ${dbip-country-lite}/share/dbip/dbip-country-lite.mmdb src-tauri/dbip.mmdb
+
+      # Copy pre-built frontend and remove `beforeBuildCommand` to build it
+      cp -r ${finalAttrs.passthru.frontend} dist/
+      substituteInPlace src-tauri/tauri.conf.json \
+        --replace-fail '"npm run webpack-prod"' '""'
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
         --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
     '';
 
-  env.TRGUING_VERSION = finalAttrs.version;
-
   nativeBuildInputs = [
     cargo-tauri.hook
-    nodejs
-    npmHooks.npmConfigHook
     pkg-config
   ];
 
@@ -67,11 +92,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = "src-tauri";
 
-  meta = {
-    description = "Remote GUI for Transmission torrent daemon";
-    homepage = "https://github.com/openscopeproject/TrguiNG";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ ambroisie ];
+  passthru = {
+    inherit frontend;
+  };
+
+  meta = meta // {
     mainProgram = "TrguiNG";
   };
 })
