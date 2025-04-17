From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sou: switch to passthru version test
Date: Thu, 17 Apr 2025 20:53:37 +0000
Message-ID: <399584.patch.c20a55598ab3@nixpkgs.nixlore.dev>
In-Reply-To: <399584@nixpkgs.nixlore.dev>
References: <399584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399584/commits/c20a55598ab332713addaf293cd7ba2df58a177d
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requires $HOME to be set
---
 pkgs/by-name/so/sou/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/so/sou/package.nix b/pkgs/by-name/so/sou/package.nix
index 0ee536e93a07..56fd4f5d0e32 100644
--- a/pkgs/by-name/so/sou/package.nix
+++ b/pkgs/by-name/so/sou/package.nix
@@ -3,7 +3,8 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
-  versionCheckHook,
+  testers,
+  sou,
 }:
 
 buildGoModule (finalAttrs: {
@@ -25,13 +26,16 @@ buildGoModule (finalAttrs: {
     "-X=main.version=${finalAttrs.version}"
   ];
 
-  doInstallCheck = true;
-  nativeInstallCheck = [ versionCheckHook ];
-
   # Some of the tests use localhost networking
   __darwinAllowLocalNetworking = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      command = "HOME=$TMPDIR sou --version";
+      package = sou;
+    };
+  };
 
   meta = {
     description = "Tool for exploring files in container image layers";
