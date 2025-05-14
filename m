From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] overlayed: use cargo-tauri.hook
Date: Wed, 14 May 2025 22:32:31 +0000
Message-ID: <407188.patch.674f036cdc66@nixpkgs.nixlore.dev>
In-Reply-To: <407188@nixpkgs.nixlore.dev>
References: <407188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407188/commits/674f036cdc6633213b3404608c1041bdd7f297d5
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overlayed/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ov/overlayed/package.nix b/pkgs/by-name/ov/overlayed/package.nix
index 3e50a9d5b16e..4b6f82a184cc 100644
--- a/pkgs/by-name/ov/overlayed/package.nix
+++ b/pkgs/by-name/ov/overlayed/package.nix
@@ -3,6 +3,9 @@
   rustPlatform,
   fetchFromGitHub,
 
+  cargo-tauri,
+  jq,
+  moreutils,
   nodejs,
   pkg-config,
   pnpm_9,
@@ -36,12 +39,16 @@ rustPlatform.buildRustPackage rec {
   };
 
   nativeBuildInputs = [
+    cargo-tauri.hook
+    jq
+    moreutils
     nodejs
     pkg-config
     pnpm_9.configHook
   ];
 
   buildInputs = [
+    libayatana-appindicator
     libsoup_3
     openssl
     webkitgtk_4_1
@@ -54,6 +61,10 @@ rustPlatform.buildRustPackage rec {
   postPatch = ''
     substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
       --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+
+    # disable updater
+    jq '.plugins.updater.endpoints = [ ] | .bundle.createUpdaterArtifacts = false' \
+      apps/desktop/src-tauri/tauri.conf.json | sponge apps/desktop/src-tauri/tauri.conf.json
   '';
 
   meta = {
