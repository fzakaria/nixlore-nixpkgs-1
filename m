From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zerobyte: 0.43.2 -> 0.44.1
Date: Fri, 11 Dec 2026 17:06:17 +0000
Message-ID: <600911.patch.913d0cd2fea8@nixpkgs.nixlore.dev>
In-Reply-To: <600911@nixpkgs.nixlore.dev>
References: <600911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600911/commits/913d0cd2fea8540a38917a04ad7a2b8c588eade7
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/600878
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 nixos/modules/services/web-apps/zerobyte.nix |  6 ++++++
 pkgs/by-name/ze/zerobyte/package.nix         | 14 ++++++++------
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/zerobyte.nix b/nixos/modules/services/web-apps/zerobyte.nix
index 90c386c40db8..8b646538abab 100644
--- a/nixos/modules/services/web-apps/zerobyte.nix
+++ b/nixos/modules/services/web-apps/zerobyte.nix
@@ -80,6 +80,12 @@ in
         directly to the internet; bind `HOST` to localhost and use a secure
         tunnel or an authenticating reverse proxy instead.
 
+        If you use a reverse proxy, preserve the browser's `Origin` and
+        `Sec-Fetch-Site` headers for CSRF protection. The origin of
+        `BASE_URL` is trusted automatically. If users also access Zerobyte
+        through other addresses, list their complete origins in
+        `TRUSTED_ORIGINS` as a comma-separated string.
+
         Do not put secrets here; use
         [](#opt-services.zerobyte.environmentFile) instead.
       '';
diff --git a/pkgs/by-name/ze/zerobyte/package.nix b/pkgs/by-name/ze/zerobyte/package.nix
index 021cb5fd49d1..4df65936e773 100644
--- a/pkgs/by-name/ze/zerobyte/package.nix
+++ b/pkgs/by-name/ze/zerobyte/package.nix
@@ -54,6 +54,8 @@ let
 
         mkdir -p $out
         cp -R ./node_modules $out/node_modules
+        # The agent has workspace-local dependency links in Bun's isolated layout.
+        cp -R --parents ./apps/agent/node_modules "$out"
         # Keep workspace packages so the workspace symlinks inside
         # node_modules keep resolving.
         cp -R ./packages $out/packages
@@ -68,14 +70,14 @@ let
       # Required, otherwise the fixed-output derivation references store paths.
       dontFixup = true;
 
-      outputHash = "sha256-4MuYKmi4Vit50g5kUQhHuTTyz7aL73igFcD0yaLRckw=";
+      outputHash = "sha256-W5DEhmOw09xdtZR2BzRr2C1avRj6H1b68OMHlG81a4A=";
       outputHashAlgo = "sha256";
       outputHashMode = "recursive";
     };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zerobyte";
-  version = "0.43.2";
+  version = "0.44.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -84,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nicotsx";
     repo = "zerobyte";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bv2ZFOWYiKEwjVLHnAY/N8+KqZVaF03mRGl9rkNyohI=";
+    hash = "sha256-2B1ZnYioKLpg6HWX+MnSmxX5wCeXaMCXhAUrBJi40v8=";
   };
 
   nativeBuildInputs = [
@@ -105,8 +107,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preConfigure
 
     cp -R ${finalAttrs.passthru.node_modules}/node_modules ./node_modules
-    cp -R ${finalAttrs.passthru.node_modules}/packages ./packages
-    chmod -R u+w ./node_modules ./packages
+    cp -R ${finalAttrs.passthru.node_modules}/apps/agent/node_modules ./apps/agent/
+    cp -R ${finalAttrs.passthru.node_modules}/packages/. ./packages/
+    chmod -R u+w ./node_modules ./apps/agent/node_modules ./packages
     patchShebangs --build ./node_modules
 
     # Nitro embeds build and asset timestamps, and collects assets in parallel.
@@ -123,7 +126,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preBuild
 
     bun run build
-    bun build apps/agent/src/index.ts --outfile .output/agent/index.mjs --target bun
 
     runHook postBuild
   '';
