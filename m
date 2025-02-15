From: "zestsystem" <mk337337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eas-cli: replace yarnInstallHook to fix symlink and missing cli features
Date: Sat, 15 Feb 2025 08:36:06 +0000
Message-ID: <382261.patch.a293dbbda638@nixpkgs.nixlore.dev>
In-Reply-To: <382261@nixpkgs.nixlore.dev>
References: <382261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382261/commits/a293dbbda638836db9acbf9c7d26b333affa554c
X-GitHub-Login: zestsystem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eas-cli: add preInstall and postInstall hooks

eas-cli: use postFixup instead of postInstall

chore: remove patchelf
---
 pkgs/by-name/ea/eas-cli/package.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
index f1eac04a1687..2284f2987642 100644
--- a/pkgs/by-name/ea/eas-cli/package.nix
+++ b/pkgs/by-name/ea/eas-cli/package.nix
@@ -5,7 +5,6 @@
   fetchYarnDeps,
   yarnConfigHook,
   yarnBuildHook,
-  yarnInstallHook,
   nodejs,
   jq,
 }:
@@ -20,8 +19,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-h7LohShs4j9Z7Mbe6MSMqfszrEPBcGeTpB+ma3iBXyM=";
   };
 
-  packageJson = finalAttrs.src + "/packages/eas-cli/package.json";
-
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock"; # Point to the root lockfile
     hash = "sha256-pnp9MI2S5v4a7KftxYC3Sgc487vooX8+7lmYkmRTWWs=";
@@ -30,23 +27,24 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     yarnConfigHook
     yarnBuildHook
-    yarnInstallHook
     nodejs
     jq
   ];
 
-  # Add version field to package.json to prevent yarn pack from failing
-  preInstall = ''
-    echo "Adding version field to package.json"
-    jq '. + {version: "${finalAttrs.version}"}' package.json > package.json.tmp
-    mv package.json.tmp package.json
+  # yarnInstallHook strips out build outputs within packages/eas-cli resulting in most commands missing from eas-cli.
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/node_modules/eas-cli-root
+    cp -r . $out/lib/node_modules/eas-cli-root
+
+    runHook postInstall
   '';
 
-  postInstall = ''
-    echo "Creating symlink for eas-cli binary"
+  # postFixup is used to override the symlink created in the fixupPhase
+  postFixup = ''
     mkdir -p $out/bin
     ln -sf $out/lib/node_modules/eas-cli-root/packages/eas-cli/bin/run $out/bin/eas
-    chmod +x $out/bin/eas
   '';
 
   meta = {
