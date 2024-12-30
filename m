From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolibarr: 20.0.2 -> 20.0.3
Date: Mon, 30 Dec 2024 19:43:24 +0000
Message-ID: <369471.patch.16be4c71b319@nixpkgs.nixlore.dev>
In-Reply-To: <369471@nixpkgs.nixlore.dev>
References: <369471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369471/commits/16be4c71b3197766690dae658605d588f0fd94a2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4250791eaf2576be0aa55d539dec2fc993465c72)
---
 pkgs/by-name/do/dolibarr/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index c37380bf178f..7b9f19afd249 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -6,15 +6,15 @@
   stateDir ? "/var/lib/dolibarr",
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dolibarr";
-  version = "20.0.2";
+  version = "20.0.3";
 
   src = fetchFromGitHub {
     owner = "Dolibarr";
     repo = "dolibarr";
-    tag = version;
-    hash = "sha256-5OEZpBxTYXhO27ea/GBmJI9uDLRDgMNc9ehQ7mvvSrY=";
+    tag = finalAttrs.version;
+    hash = "sha256-JqCDFdOkVQb9zH/ZCm7LsQktYDXXaB+0lS3HWqxE3YM=";
   };
 
   dontBuild = true;
@@ -40,9 +40,9 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Enterprise resource planning (ERP) and customer relationship manager (CRM) server";
-    changelog = "https://github.com/Dolibarr/dolibarr/releases/tag/${src.tag}";
+    changelog = "https://github.com/Dolibarr/dolibarr/releases/tag/${finalAttrs.version}";
     homepage = "https://dolibarr.org/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
