From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] phpPackages.psalm: fix `versionCheckHook` syntax
Date: Mon, 24 Mar 2025 21:37:39 +0000
Message-ID: <392877.patch.aacdcb01b561@nixpkgs.nixlore.dev>
In-Reply-To: <392877@nixpkgs.nixlore.dev>
References: <392877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392877/commits/aacdcb01b561d7f0be606c5cc9378884d5f8687e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f1b0ebc775d4144f6c5c7e6b3903b31dfb8cb2c)
---
 pkgs/development/php-packages/psalm/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
index dc6fd8ed6ef7..6d55d1cc98b3 100644
--- a/pkgs/development/php-packages/psalm/default.nix
+++ b/pkgs/development/php-packages/psalm/default.nix
@@ -33,11 +33,9 @@ php.buildComposerProject2 (finalAttrs: {
   '';
   vendorHash = "sha256-QObqXzazypumDnFtfNiFSZdpZ7PbsBZZBUsS3fseZok=";
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgramArg = "--version";
   doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
 
   meta = {
     broken = lib.versionOlder php.version "8.2";
