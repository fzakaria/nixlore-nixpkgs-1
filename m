From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] eintopf.frontend: cleanup and modernize
Date: Tue, 03 Dec 2024 13:34:22 +0000
Message-ID: <361451.patch.1c91a0a70d0a@nixpkgs.nixlore.dev>
In-Reply-To: <361451@nixpkgs.nixlore.dev>
References: <361451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361451/commits/1c91a0a70d0ae86c4c99d065511eee8aeab70487
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6176b5fd2941ddf40563bef9c1a4a7359b3102b)
---
 pkgs/by-name/ei/eintopf/frontend.nix | 29 +++++-----------------------
 1 file changed, 5 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ei/eintopf/frontend.nix b/pkgs/by-name/ei/eintopf/frontend.nix
index 17b12546abe1..08108d97081a 100644
--- a/pkgs/by-name/ei/eintopf/frontend.nix
+++ b/pkgs/by-name/ei/eintopf/frontend.nix
@@ -1,12 +1,12 @@
 {
   stdenv,
   fetchYarnDeps,
-  fixup-yarn-lock,
-  yarn,
   src,
   version,
   nodejs,
   eintopf,
+  yarnConfigHook,
+  yarnBuildHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,31 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    fixup-yarn-lock
+    yarnConfigHook
+    yarnBuildHook
+    # Needed for executing package.json scripts
     nodejs
-    yarn
   ];
 
-  configurePhase = ''
-    runHook preConfigure
-
-    export HOME=$(mktemp -d)
-    yarn config --offline set yarn-offline-mirror $offlineCache
-    fixup-yarn-lock yarn.lock
-    yarn --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive install
-    patchShebangs node_modules
-
-    runHook postConfigure
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    yarn --offline build
-
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
 
