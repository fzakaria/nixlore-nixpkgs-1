From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitbutler: 0.14.4 -> 0.14.7
Date: Fri, 14 Feb 2025 15:41:59 +0000
Message-ID: <382079.patch.0964820656bd@nixpkgs.nixlore.dev>
In-Reply-To: <382079@nixpkgs.nixlore.dev>
References: <382079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382079/commits/0964820656bd6b0dc18f27dba83d6fbcd5d65cbd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gitbutlerapp/gitbutler/compare/refs/tags/release/0.14.4...0.14.7

Changelog: https://github.com/gitbutlerapp/gitbutler/releases/tag/release/0.14.7
(cherry picked from commit 6e3495c9253f661f202f126d52d43720f7c48153)
---
 pkgs/by-name/gi/gitbutler/package.nix | 42 ++++++++++++++++-----------
 1 file changed, 25 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index f984ca11b2e4..fcaf71596538 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -35,37 +35,36 @@ in
 
 rustPlatform.buildRustPackage rec {
   pname = "gitbutler";
-  version = "0.14.4";
+  version = "0.14.7";
 
   src = fetchFromGitHub {
     owner = "gitbutlerapp";
     repo = "gitbutler";
     tag = "release/${version}";
-    hash = "sha256-JeiiV7OXRI4xTTQp1dXqT1ozTrIc7cltvZ6yVOhcjGU=";
+    hash = "sha256-4RWZ1eRUvHj+PU9iNnDsq8k5qHpkAn6g4Zn0cXyUEzM=";
   };
 
-  # Deactivate the upstream updater, set the version, and merge Tauri's
-  # configuration files
+  # Let Tauri know what version we're building
   #
   # Remove references to non-existent workspaces in `gix` crates
+  #
+  # Deactivate the built-in updater
   postPatch = ''
-    jq --slurp \
-      '.[0] * .[1]
-      | .version = "${version}"
-      | .bundle.createUpdaterArtifacts = false
-      | .plugins.updater.endpoints = [ ]' \
-      crates/gitbutler-tauri/tauri.conf{,.release}.json \
-      | sponge crates/gitbutler-tauri/tauri.conf.json
+    tauriConfRelease="crates/gitbutler-tauri/tauri.conf.release.json"
+    jq '.version = "${version}" | .bundle.createUpdaterArtifacts = false' "$tauriConfRelease" | sponge "$tauriConfRelease"
 
     tomlq -ti 'del(.lints) | del(.workspace.lints)' "$cargoDepsCopy"/gix*/Cargo.toml
+
+    substituteInPlace apps/desktop/src/lib/backend/tauri.ts \
+      --replace-fail 'checkUpdate = check;' 'checkUpdate = () => null;'
   '';
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-ooe9in3JfEPMbZSMjobVJpWZdqBTf2AsfEkcsQc0Fts=";
+  cargoHash = "sha256-f7FMJ4h+gFwHnKwisbn1c7Si2/aPJqxhqQ7ablNu3yo=";
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
-    hash = "sha256-bLuKG+7QncLwiwKDrlcHKaSrUmDaJUxdvpdv0Jc6UPo=";
+    hash = "sha256-w7DGB9OlzXMsgikCbhBcsVQzKx2atSqIOAKF+kfNoTM=";
   };
 
   nativeBuildInputs = [
@@ -96,7 +95,7 @@ rustPlatform.buildRustPackage rec {
 
   tauriBuildFlags = [
     "--config"
-    "crates/gitbutler-tauri/tauri.conf.json"
+    "crates/gitbutler-tauri/tauri.conf.release.json"
   ];
 
   nativeCheckInputs = [ git ];
@@ -107,9 +106,18 @@ rustPlatform.buildRustPackage rec {
     [
       "--workspace"
     ]
-    # Errors with "Lazy instance has previously been poisoned"
-    ++ excludeSpec "gitbutler-branch-actions"
-    ++ excludeSpec "gitbutler-stack";
+    ++ lib.concatMap excludeSpec [
+      # Requires Git directories
+      "but-core"
+      # Fails due to the issues above and below
+      "but-hunk-dependency"
+      # Errors with "Lazy instance has previously been poisoned"
+      "gitbutler-branch-actions"
+      "gitbutler-stack"
+      # `Expecting driver to be located at "../../target/debug/gitbutler-cli" - we also assume a certain crate location`
+      # We're not (usually) building in debug mode and always have a different target directory, so...
+      "gitbutler-edit-mode"
+    ];
 
   env = {
     # Make sure `crates/gitbutler-tauri/inject-git-binaries.sh` can find our
