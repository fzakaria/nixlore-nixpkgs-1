From: "Martin" <git@binarious.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] fix: set package-manager-strict as config
Date: Thu, 18 Apr 2024 10:40:02 +0000
Message-ID: <305026.patch.6dff43a6df8f@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026/commits/6dff43a6df8ff86ff71bbe83ed4eb2d99baf0a4a
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/youtube-music/default.nix | 6 ++++--
 pkgs/applications/networking/geph/default.nix     | 6 ++++--
 pkgs/by-name/ki/kiwitalk/package.nix              | 6 ++++--
 pkgs/by-name/po/pot/package.nix                   | 6 ++++--
 pkgs/by-name/ve/vesktop/package.nix               | 6 ++++--
 pkgs/by-name/vi/vikunja/package.nix               | 6 ++++--
 6 files changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
index a89e039fea7c..7a61f2015758 100644
--- a/pkgs/applications/audio/youtube-music/default.nix
+++ b/pkgs/applications/audio/youtube-music/default.nix
@@ -33,8 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     installPhase = ''
       export HOME=$(mktemp -d)
 
+      pnpm config set package-manager-strict false
       pnpm config set store-dir $out
-      pnpm install --frozen-lockfile --ignore-script --config.package-manager-strict=false
+      pnpm install --frozen-lockfile --ignore-script
 
       rm -rf $out/v3/tmp
       for f in $(find $out -name "*.json"); do
@@ -67,8 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
     cp -Tr "$pnpmDeps" "$STORE_PATH"
     chmod -R +w "$STORE_PATH"
 
+    pnpm config set package-manager-strict false
     pnpm config set store-dir "$STORE_PATH"
-    pnpm install --offline --frozen-lockfile --ignore-script --config.package-manager-strict=false
+    pnpm install --offline --frozen-lockfile --ignore-script
     patchShebangs node_modules/{*,.*}
   '';
 
diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
index aaea5fdd641b..9c25ad124bc1 100644
--- a/pkgs/applications/networking/geph/default.nix
+++ b/pkgs/applications/networking/geph/default.nix
@@ -75,8 +75,9 @@ in
 
       installPhase = ''
         export HOME=$(mktemp -d)
+        pnpm config set package-manager-strict false
         pnpm config set store-dir $out
-        pnpm install --ignore-scripts --config.package-manager-strict=false
+        pnpm install --ignore-scripts
 
         # Remove timestamp and sort the json files
         rm -rf $out/v3/tmp
@@ -135,8 +136,9 @@ in
       preBuild = ''
         cd gephgui
         export HOME=$(mktemp -d)
+        pnpm config set package-manager-strict false
         pnpm config set store-dir ${pnpm-deps}
-        pnpm install --ignore-scripts --offline --config.package-manager-strict=false
+        pnpm install --ignore-scripts --offline
         chmod -R +w node_modules
         pnpm rebuild
         pnpm build
diff --git a/pkgs/by-name/ki/kiwitalk/package.nix b/pkgs/by-name/ki/kiwitalk/package.nix
index 79c6024db5b6..1b07cf653445 100644
--- a/pkgs/by-name/ki/kiwitalk/package.nix
+++ b/pkgs/by-name/ki/kiwitalk/package.nix
@@ -47,11 +47,12 @@ stdenv.mkDerivation rec {
 
     installPhase = ''
       export HOME=$(mktemp -d)
+      pnpm config set package-manager-strict false
       pnpm config set store-dir $out
       # This version of the package has different versions of esbuild as a dependency.
       # You can use the command below to get esbuild binaries for a specific platform and calculate hashes for that platforms. (linux, darwin for os, and x86, arm64, ia32 for cpu)
       # cat package.json | jq '.pnpm.supportedArchitectures += { "os": ["linux"], "cpu": ["arm64"] }' | sponge package.json
-      pnpm install --frozen-lockfile --ignore-script --config.package-manager-strict=false
+      pnpm install --frozen-lockfile --ignore-script
 
       # Remove timestamp and sort the json files.
       rm -rf $out/v3/tmp
@@ -99,8 +100,9 @@ stdenv.mkDerivation rec {
 
   preBuild = ''
     export HOME=$(mktemp -d)
+    pnpm config set package-manager-strict false
     pnpm config set store-dir ${pnpm-deps}
-    pnpm install --offline --frozen-lockfile --ignore-script --config.package-manager-strict=false
+    pnpm install --offline --frozen-lockfile --ignore-script
     pnpm rebuild
     cargo tauri build -b deb
   '';
diff --git a/pkgs/by-name/po/pot/package.nix b/pkgs/by-name/po/pot/package.nix
index f022aabfa846..8e540c17eeb0 100644
--- a/pkgs/by-name/po/pot/package.nix
+++ b/pkgs/by-name/po/pot/package.nix
@@ -53,10 +53,11 @@ stdenv.mkDerivation rec {
 
     installPhase = ''
       export HOME=$(mktemp -d)
+      pnpm config set package-manager-strict false
       pnpm config set store-dir $out
       # use --ignore-script and --no-optional to avoid downloading binaries
       # use --frozen-lockfile to avoid checking git deps
-      pnpm install --frozen-lockfile --no-optional --ignore-script --config.package-manager-strict=false
+      pnpm install --frozen-lockfile --no-optional --ignore-script
 
       # Remove timestamp and sort the json files
       rm -rf $out/v3/tmp
@@ -113,9 +114,10 @@ stdenv.mkDerivation rec {
 
   preBuild = ''
     export HOME=$(mktemp -d)
+    pnpm config set package-manager-strict false
     pnpm config set store-dir ${pnpm-deps}
     chmod +w ..
-    pnpm install --offline --frozen-lockfile --no-optional --ignore-script --config.package-manager-strict=false
+    pnpm install --offline --frozen-lockfile --no-optional --ignore-script
     chmod -R +w ../node_modules
     pnpm rebuild
     # Use cargo-tauri from nixpkgs instead of pnpm tauri from npm
diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index bbc694ed4e91..8027127eb665 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -64,8 +64,9 @@ stdenv.mkDerivation (finalAttrs: {
       installPhase = ''
         export HOME=$(mktemp -d)
 
+        pnpm config set package-manager-strict false
         pnpm config set store-dir $out
-        pnpm install --frozen-lockfile --ignore-script --config.package-manager-strict=false
+        pnpm install --frozen-lockfile --ignore-script
 
         rm -rf $out/v3/tmp
         for f in $(find $out -name "*.json"); do
@@ -100,8 +101,9 @@ stdenv.mkDerivation (finalAttrs: {
     cp -Tr "$pnpmDeps" "$STORE_PATH"
     chmod -R +w "$STORE_PATH"
 
+    pnpm config set package-manager-strict false
     pnpm config set store-dir "$STORE_PATH"
-    pnpm install --offline --frozen-lockfile --ignore-script --config.package-manager-strict=false
+    pnpm install --offline --frozen-lockfile --ignore-script
     patchShebangs node_modules/{*,.*}
   '';
 
diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index 49ae166efe7f..ea403a4d02d2 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -45,8 +45,9 @@ let
       installPhase = ''
         export HOME=$(mktemp -d)
 
+        pnpm config set package-manager-strict false
         pnpm config set store-dir $out
-        pnpm install --frozen-lockfile --ignore-script --config.package-manager-strict=false
+        pnpm install --frozen-lockfile --ignore-script
 
         rm -rf $out/v3/tmp
         for f in $(find $out -name "*.json"); do
@@ -74,8 +75,9 @@ let
     preBuild = ''
       export HOME=$(mktemp -d)
 
+      pnpm config set package-manager-strict false
       pnpm config set store-dir ${finalAttrs.pnpmDeps}
-      pnpm install --offline --frozen-lockfile --ignore-script --config.package-manager-strict=false
+      pnpm install --offline --frozen-lockfile --ignore-script
       patchShebangs node_modules/{*,.*}
     '';
 
