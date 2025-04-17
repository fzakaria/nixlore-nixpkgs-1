From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] az-pim-cli: switch to passthru version test
Date: Thu, 17 Apr 2025 20:53:36 +0000
Message-ID: <399584.patch.1ceddee80fc0@nixpkgs.nixlore.dev>
In-Reply-To: <399584@nixpkgs.nixlore.dev>
References: <399584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399584/commits/1ceddee80fc0a44f0e4cd3c069d5e86166959277
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--version requires $HOME to be set
---
 pkgs/by-name/az/az-pim-cli/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/az/az-pim-cli/package.nix b/pkgs/by-name/az/az-pim-cli/package.nix
index 8878135ed3e8..e595583cde3b 100644
--- a/pkgs/by-name/az/az-pim-cli/package.nix
+++ b/pkgs/by-name/az/az-pim-cli/package.nix
@@ -5,8 +5,9 @@
   installShellFiles,
   stdenv,
   buildPackages,
-  versionCheckHook,
   nix-update-script,
+  testers,
+  az-pim-cli,
 }:
 buildGoModule (finalAttrs: {
   pname = "az-pim-cli";
@@ -37,11 +38,13 @@ buildGoModule (finalAttrs: {
     ''
   );
 
-  doInstallCheck = true;
-  nativeInstallCheck = [ versionCheckHook ];
-  versionCheckProgramArg = "version";
-
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      command = "HOME=$TMPDIR az-pim-cli --version";
+      package = az-pim-cli;
+    };
+  };
 
   meta = {
     description = "List and activate Azure Entra ID Privileged Identity Management roles from the CLI";
