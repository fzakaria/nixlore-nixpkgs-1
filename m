From: "SumitKumar-17" <sumitkumar@kgpian.iitkgp.ac.in>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_wasmer:_5.0.4_=E2=86=92_6.0.0?=
Date: Sat, 10 May 2025 04:54:40 +0000
Message-ID: <405782.patch.df41b486d0dd@nixpkgs.nixlore.dev>
In-Reply-To: <405782@nixpkgs.nixlore.dev>
References: <405782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405782/commits/df41b486d0ddf4649c9531ab08d2ff725faea589
X-GitHub-Login: SumitKumar-17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #403981

.

.

.
---
 .../interpreters/wasmer/default.nix           | 28 +++++++++++++++++--
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
index 9f1dbfd3f2cd..81dbcb6b8656 100644
--- a/pkgs/development/interpreters/wasmer/default.nix
+++ b/pkgs/development/interpreters/wasmer/default.nix
@@ -5,26 +5,32 @@
   llvmPackages,
   libffi,
   libxml2,
+  makeWrapper,
+  bash,
+  make,
   withLLVM ? true,
   withSinglepass ? true,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "wasmer";
-  version = "5.0.4";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "wasmerio";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-rP0qvSb9PxsTMAq0hpB+zdSTHvridyCVdukLUYxdao8=";
+    hash = "sha256-Qx5bHCzdh3RqB5r93sa01mPyxN2EQWPWcIXJs1MrUHs=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-Fympp2A04viibo4U79FiBSJIeGDUWS34OOwebCks6S0=";
+  cargoHash = "sha256-/Kcd9vZu5QstIEjDYaJ/ddXUIXL1F8Omi+Bm4jtOKcg=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
+    makeWrapper
+    bash
+    make
   ];
 
   buildInputs = lib.optionals withLLVM [
@@ -57,6 +63,22 @@ rustPlatform.buildRustPackage rec {
   # Tests are failing due to `Cannot allocate memory` and other reasons
   doCheck = false;
 
+  postBuild = ''
+    # Prepare and build the Wasmer C-API
+    sed -i 's|SHELL=/usr/bin/env bash|SHELL=${bash}/bin/bash|' Makefile
+    make build-capi
+    make package-capi
+  '';
+
+  postInstall = ''
+    # Install the C-API headers, libs, etc.
+    cp -r package/* $out/
+
+    # Ensure the CLI can locate its assets
+    makeWrapper "$out/bin/wasmer" \
+      --set WASMER_DIR "$out"
+  '';
+
   meta = {
     description = "Universal WebAssembly Runtime";
     mainProgram = "wasmer";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43ecd33124f6..22ec2aad3808 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16751,6 +16751,7 @@ with pkgs;
 
   wasmer = callPackage ../development/interpreters/wasmer {
     llvmPackages = llvmPackages_18;
+    make = pkgs.make;
   };
 
   wavm = callPackage ../development/interpreters/wavm {
