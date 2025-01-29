From: "Matthew Penner" <me@matthewp.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-completion-language-server: init at 0-unstable-2025-01-28
Date: Wed, 29 Jan 2025 17:45:15 +0000
Message-ID: <377782.patch.ebe93fe98da5@nixpkgs.nixlore.dev>
In-Reply-To: <377782@nixpkgs.nixlore.dev>
References: <377782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377782/commits/ebe93fe98da53065e6d26802c8407927733c6415
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthew Penner <me@matthewp.io>
---
 ...8ca0715c0f037240e97cf3a77bef788a36cc.patch | 57 +++++++++++++++++++
 .../package.nix                               | 50 ++++++++++++++++
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/si/simple-completion-language-server/3c098ca0715c0f037240e97cf3a77bef788a36cc.patch
 create mode 100644 pkgs/by-name/si/simple-completion-language-server/package.nix

diff --git a/pkgs/by-name/si/simple-completion-language-server/3c098ca0715c0f037240e97cf3a77bef788a36cc.patch b/pkgs/by-name/si/simple-completion-language-server/3c098ca0715c0f037240e97cf3a77bef788a36cc.patch
new file mode 100644
index 000000000000..f5bb23e16b66
--- /dev/null
+++ b/pkgs/by-name/si/simple-completion-language-server/3c098ca0715c0f037240e97cf3a77bef788a36cc.patch
@@ -0,0 +1,57 @@
+From 3c098ca0715c0f037240e97cf3a77bef788a36cc Mon Sep 17 00:00:00 2001
+From: Piotr Osiewicz <24362066+osiewicz@users.noreply.github.com>
+Date: Wed, 19 Jun 2024 11:34:08 +0200
+Subject: [PATCH] 0.1.1: Add SCLS_CONFIG_SUBDIRECTORY to override default
+ lookup dir
+
+---
+ src/main.rs  | 12 +++++++-----
+ 1 files changed, 7 insertions(+), 5 deletions(-)
+
+diff --git a/src/main.rs b/src/main.rs
+index 8a9d612..850732b 100644
+--- a/src/main.rs
++++ b/src/main.rs
+@@ -1,5 +1,5 @@
+ use etcetera::base_strategy::{choose_base_strategy, BaseStrategy};
+-use std::collections::HashMap;
++use std::{collections::HashMap, path::PathBuf};
+ use tracing_subscriber::{layer::SubscriberExt, util::SubscriberInitExt};
+ use xshell::{cmd, Shell};
+
+@@ -132,7 +132,9 @@ async fn main() {
+
+     let strategy = choose_base_strategy().expect("Unable to find the config directory!");
+     let mut config_dir = strategy.config_dir();
+-    config_dir.push("helix");
++    let config_subdirectory_name =
++        std::env::var("SCLS_CONFIG_SUBDIRECTORY").unwrap_or_else(|_| "helix".to_owned());
++    config_dir.push(config_subdirectory_name);
+
+     let start_options = StartOptions {
+         home_dir: etcetera::home_dir()
+@@ -141,21 +143,21 @@ async fn main() {
+             .expect("Unable to get home dir as string!")
+             .to_string(),
+         snippets_path: std::env::var("SNIPPETS_PATH")
+-            .map(std::path::PathBuf::from)
++            .map(PathBuf::from)
+             .unwrap_or_else(|_| {
+                 let mut filepath = config_dir.clone();
+                 filepath.push("snippets");
+                 filepath
+             }),
+         external_snippets_config_path: std::env::var("EXTERNAL_SNIPPETS_CONFIG")
+-            .map(std::path::PathBuf::from)
++            .map(PathBuf::from)
+             .unwrap_or_else(|_| {
+                 let mut filepath = config_dir.clone();
+                 filepath.push("external-snippets.toml");
+                 filepath
+             }),
+         unicode_input_path: std::env::var("UNICODE_INPUT_PATH")
+-            .map(std::path::PathBuf::from)
++            .map(PathBuf::from)
+             .unwrap_or_else(|_| {
+                 let mut filepath = config_dir.clone();
+                 filepath.push("unicode-input");
diff --git a/pkgs/by-name/si/simple-completion-language-server/package.nix b/pkgs/by-name/si/simple-completion-language-server/package.nix
new file mode 100644
index 000000000000..c06a30c9bd25
--- /dev/null
+++ b/pkgs/by-name/si/simple-completion-language-server/package.nix
@@ -0,0 +1,50 @@
+{
+  applyPatches,
+  fetchFromGitHub,
+  lib,
+  openssl,
+  pkg-config,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage {
+  pname = "simple-completion-language-server";
+  version = "0-unstable-2025-01-28";
+
+  # We need to use `applyPatches` here since our patch modifies the `Cargo.lock` file.
+  # `cargoHash` seems to use `src` directly without applying `patches`.
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "estin";
+      repo = "simple-completion-language-server";
+      rev = "7bdf05bbf2c72d2b083c04c025de9c2af5bf1d78";
+      hash = "sha256-SNhn4J3EPFsyjh97OmXHJmq6FmDWZLXOWZDi8Sway+A=";
+    };
+    patches = [
+      # Ideally we would fetch this patch from GitHub directly, but I needed to
+      # modify it to only include the changes for src/main.rs.
+      #
+      # ref; https://github.com/zed-industries/simple-completion-language-server/commit/3c098ca0715c0f037240e97cf3a77bef788a36cc
+      ./3c098ca0715c0f037240e97cf3a77bef788a36cc.patch
+    ];
+  };
+
+  cargoHash = "sha256-ziVmO86modj1pQmwAp1HfFqnF4j2V+sJNwu2o3v/oZ8=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  doCheck = false;
+
+  meta = {
+    mainProgram = "simple-completion-language-server";
+    description = "Language server to enable word completion and snippets";
+    homepage = "https://github.com/zed-industries/simple-completion-language-server/";
+    maintainers = with lib.maintainers; [ matthewpi ];
+    license = lib.licenses.mit;
+  };
+}
