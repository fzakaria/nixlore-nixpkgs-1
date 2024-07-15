From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] clippy-sarif: testers.testVersion -> versionCheckHook
Date: Mon, 15 Jul 2024 18:41:45 +0000
Message-ID: <327451.patch.0ee138df823f@nixpkgs.nixlore.dev>
In-Reply-To: <327451@nixpkgs.nixlore.dev>
References: <327451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327451/commits/0ee138df823fc200f18cbdcce22affb5396107e7
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this results in less ugly recursion
---
 pkgs/by-name/cl/clippy-sarif/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clippy-sarif/package.nix b/pkgs/by-name/cl/clippy-sarif/package.nix
index 819dd6177dac..6b4a1aa1afdd 100644
--- a/pkgs/by-name/cl/clippy-sarif/package.nix
+++ b/pkgs/by-name/cl/clippy-sarif/package.nix
@@ -3,9 +3,8 @@
   fetchCrate,
   rustPlatform,
   clippy,
-  clippy-sarif,
   nix-update-script,
-  testers,
+  versionCheckHook,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "clippy-sarif";
@@ -18,8 +17,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-O0bLgj7rWwbEswVMfexsBGgJyObxseOohYht21Y6HpU=";
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
-    tests.version = testers.testVersion { package = clippy-sarif; };
     updateScript = nix-update-script { };
   };
 
