From: "Ole" <106068315+MrGBear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] summon: use versionCheckHook
Date: Fri, 11 Dec 2026 12:17:36 +0000
Message-ID: <600764.patch.2b604a61630a@nixpkgs.nixlore.dev>
In-Reply-To: <600764@nixpkgs.nixlore.dev>
References: <600764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600764/commits/2b604a61630a68b06d3f6b3318b6d7c1d9edd6bd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fead8c59e70ec985ee0f3210632826e6fc308d4e)
---
 pkgs/by-name/su/summon/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/summon/package.nix b/pkgs/by-name/su/summon/package.nix
index 1b6aadb12c2a..e1b216033bde 100644
--- a/pkgs/by-name/su/summon/package.nix
+++ b/pkgs/by-name/su/summon/package.nix
@@ -2,7 +2,7 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
-  testers,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -31,9 +31,8 @@ buildGoModule (finalAttrs: {
     mv $out/bin/cmd $out/bin/summon
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "CLI that provides on-demand secrets access for common DevOps tools";
