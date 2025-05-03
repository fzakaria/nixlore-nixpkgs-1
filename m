From: "Alojzy Leszcz" <alojzy.leszcz.semester130@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n: update to version 1.90.2 with pnpm v10
Date: Sat, 03 May 2025 21:23:59 +0000
Message-ID: <404009.patch.16f88f805485@nixpkgs.nixlore.dev>
In-Reply-To: <404009@nixpkgs.nixlore.dev>
References: <404009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404009/commits/16f88f80548520304e38ca693669dc3b37c9bc45
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 2b2ffc2aeec3..2ecf284bfdab 100644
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
@@ -17,23 +17,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "n8n";
-  version = "1.75.2";
+  version = "1.90.2";
 
   src = fetchFromGitHub {
     owner = "n8n-io";
     repo = "n8n";
     tag = "n8n@${finalAttrs.version}";
-    hash = "sha256-fIdwciI4QUNr2wNWiq7qT4c6aZeUnkaVhSkIgFO4Svw=";
+    hash = "sha256-kqExNhiYOgVF5Rp/qq674vlfDiXSDLEF20cIyE6KCpE=";
   };
 
-  pnpmDeps = pnpm_9.fetchDeps {
+  pnpmDeps = pnpm_10.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-rtXTAHZUeitQFTa1Tw6l4el+xWD2hLT+2wu2LXW80cE=";
-  };
+    hash = "sha256-azWaqxgKl6bPnHs5yI/FalHd7KHlIiT0eR5s23Hf9q4="; };
 
   nativeBuildInputs =
     [
-      pnpm_9.configHook
+      pnpm_10.configHook
       python3 # required to build sqlite3 bindings
       node-gyp # required to build sqlite3 bindings
       makeWrapper
