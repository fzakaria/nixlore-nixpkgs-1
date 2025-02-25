From: "Benjamin Manuel" <ben@benmanuel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanata: fix darwin build
Date: Tue, 25 Feb 2025 04:29:24 +0000
Message-ID: <384944.patch.9e23d798aada@nixpkgs.nixlore.dev>
In-Reply-To: <384944@nixpkgs.nixlore.dev>
References: <384944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384944/commits/9e23d798aada60880b81dcbf7ca5520972d73f1c
X-GitHub-Login: bmanuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanata/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
index 1e8991465c1c..a59d4557a756 100644
--- a/pkgs/by-name/ka/kanata/package.nix
+++ b/pkgs/by-name/ka/kanata/package.nix
@@ -1,16 +1,15 @@
 {
   stdenv,
   lib,
-  darwin,
+  apple-sdk_13,
+  darwinMinVersionHook,
   rustPlatform,
   fetchFromGitHub,
-  jq,
-  moreutils,
   versionCheckHook,
   nix-update-script,
+  writeShellScriptBin,
   withCmd ? false,
 }:
-
 rustPlatform.buildRustPackage rec {
   pname = "kanata";
   version = "1.8.0";
@@ -25,7 +24,16 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-/r4u7pM7asCvG3LkbuP1Y63WVls1uZtV/L3cSOzUXr4=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.IOKit ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_13
+    (darwinMinVersionHook "13.0")
+  ];
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    (writeShellScriptBin "sw_vers" ''
+      echo 'ProductVersion: 13.0'
+    '')
+  ];
 
   buildFeatures = lib.optional withCmd "cmd";
 
@@ -52,6 +60,5 @@ rustPlatform.buildRustPackage rec {
     ];
     platforms = platforms.unix;
     mainProgram = "kanata";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
