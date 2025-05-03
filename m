From: "Bauke" <me@bauke.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n: 1.75.2 -> 1.91.0
Date: Sat, 03 May 2025 15:01:33 +0000
Message-ID: <403934.patch.9cf2cf9cfe9e@nixpkgs.nixlore.dev>
In-Reply-To: <403934@nixpkgs.nixlore.dev>
References: <403934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403934/commits/9cf2cf9cfe9e2f8b62a820c3794194cb5dba450d
X-GitHub-Login: Bauke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 2b2ffc2aeec3..594b5b6c1573 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -4,7 +4,7 @@
   nixosTests,
   fetchFromGitHub,
   nodejs,
-  pnpm_9,
+  pnpm_10,
   python3,
   node-gyp,
   cctools,
@@ -17,23 +17,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "n8n";
-  version = "1.75.2";
+  version = "1.91.0";
 
   src = fetchFromGitHub {
     owner = "n8n-io";
     repo = "n8n";
     tag = "n8n@${finalAttrs.version}";
-    hash = "sha256-fIdwciI4QUNr2wNWiq7qT4c6aZeUnkaVhSkIgFO4Svw=";
+    hash = "sha256-YbN1i1c/AhLczpX5Zp3x+4mX0R6pwre47Pr5/YzzhYw=";
   };
 
-  pnpmDeps = pnpm_9.fetchDeps {
+  pnpmDeps = pnpm_10.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-rtXTAHZUeitQFTa1Tw6l4el+xWD2hLT+2wu2LXW80cE=";
+    hash = "sha256-tYUbCAb2FI9NXyViDEYcpOST2LwZGx66Zwqy9sl2V1A=";
   };
 
   nativeBuildInputs =
     [
-      pnpm_9.configHook
+      pnpm_10.configHook
       python3 # required to build sqlite3 bindings
       node-gyp # required to build sqlite3 bindings
       makeWrapper
