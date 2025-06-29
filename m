From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gotify-server.ui: modernize
Date: Sun, 29 Jun 2025 17:39:40 +0000
Message-ID: <421071.patch.895138d1b713@nixpkgs.nixlore.dev>
In-Reply-To: <421071@nixpkgs.nixlore.dev>
References: <421071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421071/commits/895138d1b7131e15b5103587341d7c16ba70f5c6
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use finalAttrs.
- Use yarnConfigHook and yarnBuildHook.
- nix-update specify ui subpackage.
---
 pkgs/by-name/go/gotify-server/package.nix | 20 ++++++------
 pkgs/by-name/go/gotify-server/ui.nix      | 40 ++++++++---------------
 2 files changed, 23 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/go/gotify-server/package.nix b/pkgs/by-name/go/gotify-server/package.nix
index 70d5cea80d41..7d972e514783 100644
--- a/pkgs/by-name/go/gotify-server/package.nix
+++ b/pkgs/by-name/go/gotify-server/package.nix
@@ -28,20 +28,20 @@ buildGoModule (finalAttrs: {
     sqlite
   ];
 
-  ui = callPackage ./ui.nix { };
+  ui = callPackage ./ui.nix { inherit (finalAttrs) src version; };
 
-  preBuild = ''
-    if [ -n "$ui" ] # to make the preBuild a no-op inside the goModules fixed-output derivation, where it would fail
-    then
-      cp -r $ui ui/build
-    fi
+  # Use preConfigure instead of preBuild to keep goModules independent from ui
+  preConfigure = ''
+    cp -r ${finalAttrs.ui} ui/build
   '';
 
   passthru = {
-    # For nix-update to detect the location of this attribute from this
-    # derivation.
-    inherit (finalAttrs.ui) offlineCache;
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "ui"
+      ];
+    };
     tests = {
       nixos = nixosTests.gotify-server;
     };
diff --git a/pkgs/by-name/go/gotify-server/ui.nix b/pkgs/by-name/go/gotify-server/ui.nix
index 104b5670b994..432aeedafd60 100644
--- a/pkgs/by-name/go/gotify-server/ui.nix
+++ b/pkgs/by-name/go/gotify-server/ui.nix
@@ -1,45 +1,31 @@
 {
+  src,
+  version,
   stdenv,
-  yarn,
-  fixup-yarn-lock,
+  yarnConfigHook,
+  yarnBuildHook,
   nodejs-slim,
   fetchYarnDeps,
-  gotify-server,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gotify-ui";
-  inherit (gotify-server) version;
+  inherit version;
 
-  src = gotify-server.src + "/ui";
+  src = src + "/ui";
 
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${src}/yarn.lock";
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
     hash = "sha256-ejHzo6NHCMlNiYePWvfMY9Blb58pj3UQ5PFI0V84flI=";
   };
 
   nativeBuildInputs = [
-    yarn
-    fixup-yarn-lock
+    yarnConfigHook
+    yarnBuildHook
     nodejs-slim
   ];
 
-  postPatch = ''
-    export HOME=$NIX_BUILD_TOP/fake_home
-    yarn config --offline set yarn-offline-mirror $offlineCache
-    fixup-yarn-lock yarn.lock
-    yarn install --offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
-    patchShebangs node_modules/
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    export NODE_OPTIONS=--openssl-legacy-provider
-    yarn --offline build
-
-    runHook postBuild
-  '';
+  env.NODE_OPTIONS = "--openssl-legacy-provider";
 
   installPhase = ''
     runHook preInstall
@@ -48,4 +34,4 @@ stdenv.mkDerivation rec {
 
     runHook postInstall
   '';
-}
+})
