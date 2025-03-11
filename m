From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-tauri.hook: disable bundle updater
Date: Tue, 11 Mar 2025 22:31:15 +0000
Message-ID: <389107.patch.bfb992bf0692@nixpkgs.nixlore.dev>
In-Reply-To: <389107@nixpkgs.nixlore.dev>
References: <389107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389107/commits/bfb992bf0692a8c52c4dd0d41ebbb378f8455264
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tauri/hook.nix |  5 +++++
 pkgs/by-name/ca/cargo-tauri/hook.sh  | 15 +++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-tauri/hook.nix b/pkgs/by-name/ca/cargo-tauri/hook.nix
index bc1d57f52356..29fb4a367980 100644
--- a/pkgs/by-name/ca/cargo-tauri/hook.nix
+++ b/pkgs/by-name/ca/cargo-tauri/hook.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  jq,
+  moreutils,
   stdenv,
   makeSetupHook,
   cargo,
@@ -24,6 +26,9 @@ makeSetupHook {
     inherit targetSubdirectory;
     inherit (rust.envVars) rustHostPlatformSpec setEnv;
 
+    jq = lib.getExe jq;
+    sponge = lib.getExe' moreutils "sponge";
+
     # A map of the bundles used for Tauri's different supported platforms
     # https://github.com/tauri-apps/tauri/blob/23a912bb84d7c6088301e1ffc59adfa8a799beab/README.md#platforms
     defaultTauriBundleType =
diff --git a/pkgs/by-name/ca/cargo-tauri/hook.sh b/pkgs/by-name/ca/cargo-tauri/hook.sh
index adfa24b515b8..74f7eb1a84c6 100644
--- a/pkgs/by-name/ca/cargo-tauri/hook.sh
+++ b/pkgs/by-name/ca/cargo-tauri/hook.sh
@@ -4,6 +4,21 @@
 export dontCargoBuild=true
 export dontCargoInstall=true
 
+tauriDisableUpdaterHook() {
+    echo "tauriDisableUpdaterHook"
+
+    local tauriConf="${cargoRoot}/tauri.conf.json"
+    if [ -f "$tauriConf" ]; then
+    @jq@ 'if .plugins.updater then .plugins.updater = {"active": false, "pubkey": "", "endpoints": []} else . end |
+        if .bundle then .bundle.createUpdaterArtifacts = false else . end' \
+        "$tauriConf" | @sponge@ "$tauriConf"
+    fi
+
+    echo "Finished tauriDisableUpdaterHook"
+}
+
+postPatchHooks+=(tauriDisableUpdaterHook)
+
 tauriBuildHook() {
     echo "Executing tauriBuildHook"
 
