From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ncdu: remove `tests.version`
Date: Sun, 01 Jun 2025 01:23:51 +0000
Message-ID: <412795.patch.d187db0cdcca@nixpkgs.nixlore.dev>
In-Reply-To: <412795@nixpkgs.nixlore.dev>
References: <412795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412795/commits/d187db0cdcca4964236a9278e412d550e21597ee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb6138d3584a1b75671f6a8c65306298f331733f)
---
 pkgs/by-name/nc/ncdu/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
index 533536a468bc..fd13387c8f12 100644
--- a/pkgs/by-name/nc/ncdu/package.nix
+++ b/pkgs/by-name/nc/ncdu/package.nix
@@ -8,7 +8,6 @@
   zstd,
   installShellFiles,
   versionCheckHook,
-  testers,
   pie ? stdenv.hostPlatform.isDarwin,
 }:
 
@@ -42,10 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-  };
-
   meta = {
     homepage = "https://dev.yorhel.nl/ncdu";
     description = "Disk usage analyzer with an ncurses interface";
