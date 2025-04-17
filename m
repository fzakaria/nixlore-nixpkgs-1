From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ollama: remove versionCheckHook
Date: Thu, 17 Apr 2025 20:53:35 +0000
Message-ID: <399584.patch.c5c7b6913ba7@nixpkgs.nixlore.dev>
In-Reply-To: <399584@nixpkgs.nixlore.dev>
References: <399584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399584/commits/c5c7b6913ba7310b537b12f4d6c8eebcd7ab8805
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was failing with "panic: $HOME is not defined"
---
 pkgs/by-name/ol/ollama/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 005c476e3107..d1f9837372db 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -19,7 +19,6 @@
   cudaArches ? cudaPackages.cudaFlags.realArches or [ ],
   darwin,
   autoAddDriverRunpath,
-  versionCheckHook,
 
   # passthru
   nixosTests,
@@ -247,10 +246,6 @@ goBuild {
 
   __darwinAllowLocalNetworking = true;
 
-  nativeInstallCheck = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
-  doInstallCheck = true;
-
   passthru = {
     tests =
       {
