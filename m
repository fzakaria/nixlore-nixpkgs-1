From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wasmtime: cleanup
Date: Thu, 17 Apr 2025 09:09:40 +0000
Message-ID: <399424.patch.271061c86353@nixpkgs.nixlore.dev>
In-Reply-To: <399424@nixpkgs.nixlore.dev>
References: <399424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399424/commits/271061c86353be15b6bc5d380f36a3fd5dc602c4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 13229df9d819..d8a2e04ab4a1 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -1,13 +1,12 @@
 {
   lib,
+  stdenv,
   rustPlatform,
-  cmake,
   fetchFromGitHub,
-  stdenv,
+  cmake,
+  versionCheckHook,
+  nix-update-script,
 }:
-let
-  inherit (stdenv.targetPlatform.rust) cargoShortTarget;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasmtime";
   version = "31.0.0";
@@ -50,6 +49,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       !isAarch64;
 
   postInstall =
+    let
+      inherit (stdenv.targetPlatform.rust) cargoShortTarget;
+    in
     ''
       # move libs from out to dev
       install -d -m 0755 $dev/lib
@@ -72,6 +74,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
         $dev/lib/libwasmtime.dylib
     '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Standalone JIT-style runtime for WebAssembly, using Cranelift";
     homepage = "https://wasmtime.dev/";
