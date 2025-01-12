From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wealthfolio: deactivate the upstream updater
Date: Sun, 12 Jan 2025 14:20:37 +0000
Message-ID: <373198.patch.dc1fa5e41f07@nixpkgs.nixlore.dev>
In-Reply-To: <373198@nixpkgs.nixlore.dev>
References: <373198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373198/commits/dc1fa5e41f070a2183235fe195227d97bbc184f6
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wealthfolio/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/we/wealthfolio/package.nix b/pkgs/by-name/we/wealthfolio/package.nix
index bdb44f343fdd..37b9c0a125ed 100644
--- a/pkgs/by-name/we/wealthfolio/package.nix
+++ b/pkgs/by-name/we/wealthfolio/package.nix
@@ -3,7 +3,9 @@
   stdenv,
   fetchFromGitHub,
   cargo-tauri,
+  jq,
   libsoup_3,
+  moreutils,
   nodejs,
   openssl,
   pkg-config,
@@ -41,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cargo-tauri.hook
+    jq
+    moreutils
     nodejs
     pkg-config
     pnpm.configHook
@@ -54,6 +58,14 @@ stdenv.mkDerivation (finalAttrs: {
     webkitgtk_4_1
   ];
 
+  postPatch = ''
+    jq \
+      '.plugins.updater.endpoints = [ ]
+      | .bundle.createUpdaterArtifacts = false' \
+      src-tauri/tauri.conf.json \
+      | sponge src-tauri/tauri.conf.json
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
