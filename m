From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] distribution: use finalAttrs
Date: Fri, 11 Apr 2025 11:06:53 +0000
Message-ID: <397910.patch.1a31e44df943@nixpkgs.nixlore.dev>
In-Reply-To: <397910@nixpkgs.nixlore.dev>
References: <397910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397910/commits/1a31e44df9431d5852e8753ac61fef3a9abd5319
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/di/distribution/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/di/distribution/package.nix b/pkgs/by-name/di/distribution/package.nix
index d82f377ccc4f..0acf92585bf5 100644
--- a/pkgs/by-name/di/distribution/package.nix
+++ b/pkgs/by-name/di/distribution/package.nix
@@ -7,14 +7,14 @@
   distribution,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "distribution";
   version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "distribution";
     repo = "distribution";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-myezQTEdH7kkpCoAeZMf5OBxT4Bz8Qx6vCnwim230RY=";
   };
 
@@ -30,7 +30,7 @@ buildGoModule rec {
   passthru = {
     tests.version = testers.testVersion {
       package = distribution;
-      version = "v${version}";
+      version = "v${finalAttrs.version}";
     };
     updateScript = nix-update-script { };
   };
@@ -50,4 +50,4 @@ buildGoModule rec {
     mainProgram = "registry";
     platforms = platforms.unix;
   };
-}
+})
