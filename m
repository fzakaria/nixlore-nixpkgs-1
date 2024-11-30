From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] bottom: move to versionCheckHook
Date: Sat, 30 Nov 2024 21:56:29 +0000
Message-ID: <360568.patch.cf269ecc0a04@nixpkgs.nixlore.dev>
In-Reply-To: <360568@nixpkgs.nixlore.dev>
References: <360568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360568/commits/cf269ecc0a04709d02ca6d568d6228feebb9ebd5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottom/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bo/bottom/package.nix b/pkgs/by-name/bo/bottom/package.nix
index 3fc07d6b2411..33b91c6db5d2 100644
--- a/pkgs/by-name/bo/bottom/package.nix
+++ b/pkgs/by-name/bo/bottom/package.nix
@@ -6,9 +6,8 @@
   installShellFiles,
   stdenv,
   apple-sdk_11,
-  bottom,
+  versionCheckHook,
   nix-update-script,
-  testers,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -46,13 +45,16 @@ rustPlatform.buildRustPackage rec {
     HOME=$(mktemp -d)
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/btm";
+
   BTM_GENERATE = true;
 
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = bottom;
-    };
   };
 
   meta = {
