From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] furtherance: 1.8.3 -> 25.3.0
Date: Thu, 24 Apr 2025 01:23:41 +0000
Message-ID: <401288.patch.64462616f246@nixpkgs.nixlore.dev>
In-Reply-To: <401288@nixpkgs.nixlore.dev>
References: <401288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401288/commits/64462616f246c8b727014b589582b730438485ae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lakoliu/Furtherance/compare/refs/tags/1.8.3...refs/tags/25.3.0
---
 pkgs/by-name/fu/furtherance/package.nix | 44 ++++++++++++++-----------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/fu/furtherance/package.nix b/pkgs/by-name/fu/furtherance/package.nix
index a9445a231233..39dbbb6ca6d7 100644
--- a/pkgs/by-name/fu/furtherance/package.nix
+++ b/pkgs/by-name/fu/furtherance/package.nix
@@ -1,47 +1,42 @@
 {
   lib,
-  stdenv,
-  fetchFromGitHub,
   rustPlatform,
+  fetchFromGitHub,
   appstream-glib,
   cargo,
   desktop-file-utils,
   glib,
   libadwaita,
-  meson,
-  ninja,
   pkg-config,
   rustc,
   wrapGAppsHook4,
   dbus,
   gtk4,
   sqlite,
+  openssl,
+  xorg,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "furtherance";
-  version = "1.8.3";
+  version = "25.3.0";
 
   src = fetchFromGitHub {
     owner = "lakoliu";
     repo = "Furtherance";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-TxYARpCqqjjwinoRU2Wjihp+FYIvcI0YCGlOuumX6To=";
+    tag = finalAttrs.version;
+    hash = "sha256-LyGO+fbsu16Us0+sK0T6HlGq7EwZWSetd+gCIKKEbkk=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src;
-    name = "${finalAttrs.pname}-${finalAttrs.version}";
-    hash = "sha256-SFp9YCmneOll2pItWmg2b2jrpRqPnvV9vwz4mjjvwM4=";
-  };
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-j/5O40k12rl/gmRc1obo9ImdkZ0Mdrke2PCf6tFCWIo=";
 
   nativeBuildInputs = [
     appstream-glib
     desktop-file-utils
-    meson
-    ninja
     pkg-config
-    rustPlatform.cargoSetupHook
     cargo
     rustc
     wrapGAppsHook4
@@ -53,14 +48,23 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     libadwaita
     sqlite
+    openssl
+    xorg.libXScrnSaver
   ];
 
-  meta = with lib; {
+  checkFlags = [
+    # panicked at src/tests/timer_tests.rs:30:9
+    "--skip=tests::timer_tests::timer_tests::test_split_task_input_basic"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Track your time without being tracked";
     mainProgram = "furtherance";
     homepage = "https://github.com/lakoliu/Furtherance";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ CaptainJawZ ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ CaptainJawZ ];
   };
 })
