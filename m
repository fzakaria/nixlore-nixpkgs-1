From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-call: 0.5.16 -> 0.6.3
Date: Fri, 23 Aug 2024 17:36:29 +0000
Message-ID: <336823.patch.850d4975d69a@nixpkgs.nixlore.dev>
In-Reply-To: <336823@nixpkgs.nixlore.dev>
References: <336823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336823/commits/850d4975d69a97ea226db529ae6df71cd5a76253
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the bundled libolm.
---
 pkgs/by-name/el/element-call/name.patch  | 10 ----------
 pkgs/by-name/el/element-call/package.nix | 16 ++++++----------
 2 files changed, 6 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/el/element-call/name.patch

diff --git a/pkgs/by-name/el/element-call/name.patch b/pkgs/by-name/el/element-call/name.patch
deleted file mode 100644
index fa6ab068d18c..000000000000
--- a/pkgs/by-name/el/element-call/name.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/package.json b/package.json
-index e25221f2..5268d11a 100644
---- a/package.json
-+++ b/package.json
-@@ -1,4 +1,5 @@
- {
-+  "name": "element-call",
-   "version": "0.0.0",
-   "type": "module",
-   "scripts": {
\ No newline at end of file
diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
index 8f9e27b3a9b3..452662c65783 100644
--- a/pkgs/by-name/el/element-call/package.nix
+++ b/pkgs/by-name/el/element-call/package.nix
@@ -6,32 +6,29 @@
 , yarnBuildHook
 , nodejs
 , npmHooks
-, olm
 }:
 
 let
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
   offlineCacheHash = {
-    x86_64-linux = "sha256-mZCnvX6hzkdi/zjPiefcmbyC2kGemjS4w7WTVkyq8W0=";
-    aarch64-linux = "sha256-mZCnvX6hzkdi/zjPiefcmbyC2kGemjS4w7WTVkyq8W0=";
-    x86_64-darwin = "sha256-G4doEnZORJqcl3bWaKZPuQmBeXNXud06nLO12Afr9kM=";
-    aarch64-darwin = "sha256-G4doEnZORJqcl3bWaKZPuQmBeXNXud06nLO12Afr9kM=";
+    x86_64-linux = "sha256-g4PWB1EstNB7gd/yZyrXf+U8Py8OLeea0gDlEXhInhU=";
+    aarch64-linux = "sha256-g4PWB1EstNB7gd/yZyrXf+U8Py8OLeea0gDlEXhInhU=";
+    x86_64-darwin = "sha256-g4PWB1EstNB7gd/yZyrXf+U8Py8OLeea0gDlEXhInhU=";
+    aarch64-darwin = "sha256-g4PWB1EstNB7gd/yZyrXf+U8Py8OLeea0gDlEXhInhU=";
   }.${system} or throwSystem;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-call";
-  version = "0.5.16";
+  version = "0.6.3";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-call";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GTHM27i716RZk+kDELMg/lYy355/SZoQLXGPQ90M4xg=";
+    hash = "sha256-PyxqUhnlWfcACsoFYrppO7g5e74jI4/xxXBi6oWyWsg=";
   };
 
-  patches = [ ./name.patch ];
-
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
     hash = offlineCacheHash;
@@ -53,6 +50,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.asl20;
     maintainers = with maintainers; [ kilimnik ];
     mainProgram = "element-call";
-    inherit (olm.meta) knownVulnerabilities;
   };
 })
