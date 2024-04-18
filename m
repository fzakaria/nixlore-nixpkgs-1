From: "Martin" <git@binarious.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] fix: add config to offline installations
Date: Thu, 18 Apr 2024 10:40:01 +0000
Message-ID: <305026.patch.fd7b83e074cd@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026/commits/fd7b83e074cdd6143287c10461d40e35e4e2b14c
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/youtube-music/default.nix | 2 +-
 pkgs/applications/networking/geph/default.nix     | 2 +-
 pkgs/by-name/ki/kiwitalk/package.nix              | 2 +-
 pkgs/by-name/po/pot/package.nix                   | 2 +-
 pkgs/by-name/ve/vesktop/package.nix               | 2 +-
 pkgs/by-name/vi/vikunja/package.nix               | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
index a9a433e9960d..a89e039fea7c 100644
--- a/pkgs/applications/audio/youtube-music/default.nix
+++ b/pkgs/applications/audio/youtube-music/default.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     chmod -R +w "$STORE_PATH"
 
     pnpm config set store-dir "$STORE_PATH"
-    pnpm install --offline --frozen-lockfile --ignore-script
+    pnpm install --offline --frozen-lockfile --ignore-script --config.package-manager-strict=false
     patchShebangs node_modules/{*,.*}
   '';
 
diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
index 9ebeea13f5dc..aaea5fdd641b 100644
--- a/pkgs/applications/networking/geph/default.nix
+++ b/pkgs/applications/networking/geph/default.nix
@@ -136,7 +136,7 @@ in
         cd gephgui
         export HOME=$(mktemp -d)
         pnpm config set store-dir ${pnpm-deps}
-        pnpm install --ignore-scripts --offline
+        pnpm install --ignore-scripts --offline --config.package-manager-strict=false
         chmod -R +w node_modules
         pnpm rebuild
         pnpm build
diff --git a/pkgs/by-name/ki/kiwitalk/package.nix b/pkgs/by-name/ki/kiwitalk/package.nix
index 6f9178164f59..79c6024db5b6 100644
--- a/pkgs/by-name/ki/kiwitalk/package.nix
+++ b/pkgs/by-name/ki/kiwitalk/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation rec {
   preBuild = ''
     export HOME=$(mktemp -d)
     pnpm config set store-dir ${pnpm-deps}
-    pnpm install --offline --frozen-lockfile --ignore-script
+    pnpm install --offline --frozen-lockfile --ignore-script --config.package-manager-strict=false
     pnpm rebuild
     cargo tauri build -b deb
   '';
diff --git a/pkgs/by-name/po/pot/package.nix b/pkgs/by-name/po/pot/package.nix
index 5295ed71f92f..f022aabfa846 100644
--- a/pkgs/by-name/po/pot/package.nix
+++ b/pkgs/by-name/po/pot/package.nix
@@ -115,7 +115,7 @@ stdenv.mkDerivation rec {
     export HOME=$(mktemp -d)
     pnpm config set store-dir ${pnpm-deps}
     chmod +w ..
-    pnpm install --offline --frozen-lockfile --no-optional --ignore-script
+    pnpm install --offline --frozen-lockfile --no-optional --ignore-script --config.package-manager-strict=false
     chmod -R +w ../node_modules
     pnpm rebuild
     # Use cargo-tauri from nixpkgs instead of pnpm tauri from npm
diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index a71ec2694b25..bbc694ed4e91 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     chmod -R +w "$STORE_PATH"
 
     pnpm config set store-dir "$STORE_PATH"
-    pnpm install --offline --frozen-lockfile --ignore-script
+    pnpm install --offline --frozen-lockfile --ignore-script --config.package-manager-strict=false
     patchShebangs node_modules/{*,.*}
   '';
 
diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index 5e01dc3c5d3d..49ae166efe7f 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -75,7 +75,7 @@ let
       export HOME=$(mktemp -d)
 
       pnpm config set store-dir ${finalAttrs.pnpmDeps}
-      pnpm install --offline --frozen-lockfile --ignore-script
+      pnpm install --offline --frozen-lockfile --ignore-script --config.package-manager-strict=false
       patchShebangs node_modules/{*,.*}
     '';
 
