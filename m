From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: remove ad-hoc patches to disable updaters for tauri packages
Date: Tue, 11 Mar 2025 22:31:16 +0000
Message-ID: <389107.patch.7ebd630eec16@nixpkgs.nixlore.dev>
In-Reply-To: <389107@nixpkgs.nixlore.dev>
References: <389107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389107/commits/7ebd630eec16695d7517c18c50f0fed2cd64950d
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ao/aonsoku/package.nix           |  2 -
 pkgs/by-name/ao/aonsoku/remove_updater.patch  | 39 -------------------
 pkgs/by-name/ga/gale/package.nix              |  4 --
 pkgs/by-name/rc/rclone-ui/package.nix         |  3 --
 .../by-name/rc/rclone-ui/remove_updater.patch | 32 ---------------
 pkgs/by-name/re/readest/package.nix           |  1 -
 pkgs/by-name/su/surrealist/package.nix        |  9 -----
 pkgs/by-name/we/wealthfolio/package.nix       |  8 ----
 8 files changed, 98 deletions(-)
 delete mode 100644 pkgs/by-name/ao/aonsoku/remove_updater.patch
 delete mode 100644 pkgs/by-name/rc/rclone-ui/remove_updater.patch

diff --git a/pkgs/by-name/ao/aonsoku/package.nix b/pkgs/by-name/ao/aonsoku/package.nix
index c2ab26c2dbf7..2eae3423efea 100644
--- a/pkgs/by-name/ao/aonsoku/package.nix
+++ b/pkgs/by-name/ao/aonsoku/package.nix
@@ -36,8 +36,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   useFetchCargoVendor = true;
   cargoHash = "sha256-8UtfL8iB1XKP31GT9Ok5hIQSobQTm681uiluG+IhK/s=";
 
-  patches = [ ./remove_updater.patch ];
-
   nativeBuildInputs = [
     nodejs
     pnpm_8.configHook
diff --git a/pkgs/by-name/ao/aonsoku/remove_updater.patch b/pkgs/by-name/ao/aonsoku/remove_updater.patch
deleted file mode 100644
index 8145cf552b63..000000000000
--- a/pkgs/by-name/ao/aonsoku/remove_updater.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-diff --git a/src-tauri/src/main.rs b/src-tauri/src/main.rs
-index 112ee8e..35137f2 100644
---- a/src-tauri/src/main.rs
-+++ b/src-tauri/src/main.rs
-@@ -50,7 +50,6 @@ fn main() {
-             Ok(())
-         })
-         .plugin(tauri_plugin_shell::init())
--        .plugin(tauri_plugin_updater::Builder::new().build())
-         .plugin(tauri_plugin_process::init())
-         .plugin(tauri_plugin_os::init())
-         .invoke_handler(tauri::generate_handler![commands::download_file])
-diff --git a/src-tauri/tauri.conf.json b/src-tauri/tauri.conf.json
-index 3afc5f6..19785e5 100644
---- a/src-tauri/tauri.conf.json
-+++ b/src-tauri/tauri.conf.json
-@@ -8,7 +8,6 @@
-   "bundle": {
-     "active": true,
-     "category": "Music",
--    "createUpdaterArtifacts": true,
-     "targets": "all",
-     "icon": [
-       "icons/32x32.png",
-@@ -26,14 +25,6 @@
-   "productName": "Aonsoku",
-   "mainBinaryName": "Aonsoku",
-   "identifier": "com.victoralvesf.aonsoku",
--  "plugins": {
--    "updater": {
--      "pubkey": "dW50cnVzdGVkIGNvbW1lbnQ6IG1pbmlzaWduIHB1YmxpYyBrZXk6IDRDNTlENjZCNTJFRDdDRDAKUldUUWZPMVNhOVpaVENsbXg5RTM1TzFnME43TmZoaHU5bWplS1VSSW9YcE1QT0w1ZHRIWHNUOVoK",
--      "endpoints": [
--        "https://github.com/victoralvesf/aonsoku/releases/latest/download/latest.json"
--      ]
--    }
--  },
-   "app": {
-     "withGlobalTauri": true,
-     "security": {
diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index 9c87c8b7a52d..f6f9a92715b3 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -30,10 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YNTmREWSsXjQ8S2bM9JTsoTdPCmPnmt/svhTOoUFEs4=";
   };
 
-  postPatch = ''
-    jq '.bundle.createUpdaterArtifacts = false' src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
-  '';
-
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
diff --git a/pkgs/by-name/rc/rclone-ui/package.nix b/pkgs/by-name/rc/rclone-ui/package.nix
index d9320d6fe6ea..aa79afb1885d 100644
--- a/pkgs/by-name/rc/rclone-ui/package.nix
+++ b/pkgs/by-name/rc/rclone-ui/package.nix
@@ -42,9 +42,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   useFetchCargoVendor = true;
   cargoHash = "sha256-o21of2eS2KZtg1U1E6RwdaA8jGhEVzg7HkgOv1k5wxI=";
 
-  # Disable tauri bundle updater, can be removed when #389107 is merged
-  patches = [ ./remove_updater.patch ];
-
   postPatch = ''
     substituteInPlace src-tauri/Cargo.toml \
        --replace-fail 'name = "app"' 'name = "${finalAttrs.pname}"'
diff --git a/pkgs/by-name/rc/rclone-ui/remove_updater.patch b/pkgs/by-name/rc/rclone-ui/remove_updater.patch
deleted file mode 100644
index 398ba86b2bc8..000000000000
--- a/pkgs/by-name/rc/rclone-ui/remove_updater.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/src-tauri/src/lib.rs b/src-tauri/src/lib.rs
-index 001faa3..2d7ae0c 100644
---- a/src-tauri/src/lib.rs
-+++ b/src-tauri/src/lib.rs
-@@ -82,7 +82,6 @@ pub fn run() {
-     let _guard = minidump::init(&client);
- 	
-     let mut app = tauri::Builder::default()
--        .plugin(tauri_plugin_updater::Builder::new().build())
-         .plugin(tauri_plugin_os::init())
-         .plugin(tauri_plugin_notification::init())
-         .plugin(tauri_plugin_process::init())
-diff --git a/src-tauri/tauri.conf.json b/src-tauri/tauri.conf.json
-index 4f9df22..58d6c06 100644
---- a/src-tauri/tauri.conf.json
-+++ b/src-tauri/tauri.conf.json
-@@ -86,14 +86,9 @@
-                 "installMode": "both"
-             },
-             "signCommand": "trusted-signing-cli %1 -e https://eus.codesigning.azure.net -a sign-1 -c Sign1"
--        },
--        "createUpdaterArtifacts": true
-+        }
-     },
-     "plugins": {
--        "updater": {
--            "pubkey": "dW50cnVzdGVkIGNvbW1lbnQ6IG1pbmlzaWduIHB1YmxpYyBrZXk6IDIyNDFENEZGNjFDNTBGOEYKUldTUEQ4VmgvOVJCSWhVZmw0enhmcW1kWFk3TS9mMzBDRjVEZWdxKzQ5ZmRhTlYvT2gvdFNMbE8K",
--            "endpoints": ["https://github.com/FTCHD/rclone-ui/releases/latest/download/latest.json"]
--        },
-         "fs": {
-             "requireLiteralLeadingDot": false
-         }
diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index b0a85304ab84..4f83d92d11c0 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -55,7 +55,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace src-tauri/Cargo.toml \
       --replace-fail '"devtools"' '"devtools", "rustls-tls"'
     substituteInPlace src-tauri/tauri.conf.json \
-      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false' \
       --replace-fail '"Readest"' '"readest"'
     jq 'del(.plugins."deep-link")' src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
     substituteInPlace src/services/constants.ts \
diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
index 175366a2c8fe..7b9bfb6508bd 100644
--- a/pkgs/by-name/su/surrealist/package.nix
+++ b/pkgs/by-name/su/surrealist/package.nix
@@ -101,15 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  # Deactivate the upstream update mechanism
-  postPatch = ''
-    jq '
-      .bundle.createUpdaterArtifacts = false |
-      .plugins.updater = {"active": false, "pubkey": "", "endpoints": []}
-    ' \
-    src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
-  '';
-
   postFixup = ''
     wrapProgram "$out/bin/surrealist" \
       --set GIO_EXTRA_MODULES ${glib-networking}/lib/gio/modules \
diff --git a/pkgs/by-name/we/wealthfolio/package.nix b/pkgs/by-name/we/wealthfolio/package.nix
index c7ce95234a5a..03f617996a21 100644
--- a/pkgs/by-name/we/wealthfolio/package.nix
+++ b/pkgs/by-name/we/wealthfolio/package.nix
@@ -58,14 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  postPatch = ''
-    jq \
-      '.plugins.updater.endpoints = [ ]
-      | .bundle.createUpdaterArtifacts = false' \
-      src-tauri/tauri.conf.json \
-      | sponge src-tauri/tauri.conf.json
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
