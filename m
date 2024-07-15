From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-desktop: 2024.6.4 -> 2024.7.0
Date: Mon, 15 Jul 2024 22:53:56 +0000
Message-ID: <327501.patch.9f460247f5ec@nixpkgs.nixlore.dev>
In-Reply-To: <327501@nixpkgs.nixlore.dev>
References: <327501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327501/commits/9f460247f5ec816a647cf03084a0395ad681d1ea
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bitwarden/clients/compare/desktop-v2024.6.4...desktop-v2024.7.0

Changelog: https://github.com/bitwarden/clients/releases/tag/desktop-v2024.7.0

- Upstream switched to Electron 30
- Upstream split desktop_native Cargo crate into multiple crates within
  a workspace; adjust paths accordingly
- For reasons not totally clear to me, now need to explicitly build
  desktop_native, whereas previously it just-happened; this now needs
  node-gyp (again, unclear why not before), and the version of node-gyp
  in-use requires Python 3.11 (as it requires distutils), so downgrade
  that from Python 3.12
---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 1e237c32aa63..08c6f0d88710 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -3,7 +3,7 @@
 , cargo
 , copyDesktopItems
 , dbus
-, electron_29
+, electron_30
 , fetchFromGitHub
 , glib
 , gnome-keyring
@@ -17,7 +17,7 @@
 , nodejs_20
 , patchutils_0_4_2
 , pkg-config
-, python3
+, python311
 , runCommand
 , rustc
 , rustPlatform
@@ -26,16 +26,16 @@
 let
   description = "Secure and free password manager for all of your devices";
   icon = "bitwarden";
-  electron = electron_29;
+  electron = electron_30;
 in buildNpmPackage rec {
   pname = "bitwarden-desktop";
-  version = "2024.6.4";
+  version = "2024.7.0";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
     rev = "desktop-v${version}";
-    hash = "sha256-oQ2VZoxePdYUC+xMKlRMpvPubSPULvt31XSh/OBw3Ec=";
+    hash = "sha256-FH7++E+kc86lksHjTbVFU0mP0ZB2xb6ZCojdyNm1iWU=";
   };
 
   patches = [
@@ -60,7 +60,7 @@ in buildNpmPackage rec {
   makeCacheWritable = true;
   npmFlags = [ "--engine-strict" "--legacy-peer-deps" ];
   npmWorkspace = "apps/desktop";
-  npmDepsHash = "sha256-9d9pWrFYelAx/PPDHY3m92Frp8RSQuBqpiOjmWtm/1g=";
+  npmDepsHash = "sha256-F2iqTWgK+5ts2wd5NLsuyMZp1FnsbJmSjT3lJzV9PUo=";
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     name = "${pname}-${version}";
@@ -76,7 +76,7 @@ in buildNpmPackage rec {
       patches;
     patchFlags = [ "-p4" ];
     sourceRoot = "${src.name}/${cargoRoot}";
-    hash = "sha256-ZmblY1APVa8moAR1waVBZPhrf5Wt1Gi6dvAxkhizckQ=";
+    hash = "sha256-kEMu7IvIBfcold3rORZpnilyLfO1GrzoqKIluAdRlQQ=";
   };
   cargoRoot = "apps/desktop/desktop_native";
 
@@ -90,7 +90,7 @@ in buildNpmPackage rec {
     moreutils
     napi-rs-cli
     pkg-config
-    python3
+    python311
     rustc
     rustPlatform.cargoCheckHook
     rustPlatform.cargoSetupHook
@@ -107,13 +107,17 @@ in buildNpmPackage rec {
       echo 'ERROR: electron version mismatch'
       exit 1
     fi
+
+    pushd apps/desktop/desktop_native/napi
+    npm run build
+    popd
   '';
 
   postBuild = ''
     pushd apps/desktop
 
     # desktop_native/index.js loads a file of that name regarldess of the libc being used
-    mv desktop_native/desktop_native.* desktop_native/desktop_native.linux-x64-musl.node
+    mv desktop_native/napi/desktop_napi.* desktop_native/napi/desktop_napi.linux-x64-musl.node
 
     npm exec electron-builder -- \
       --dir \
