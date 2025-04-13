From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/48] cargo-auditable: 0.6.2 -> 0.6.5
Date: Sun, 13 Apr 2025 18:27:59 +0000
Message-ID: <398415.patch.529d2793d3df@nixpkgs.nixlore.dev>
In-Reply-To: <398415@nixpkgs.nixlore.dev>
References: <398415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398415/commits/529d2793d3dff9f4d3d9111aec2b3d6a468e2e4f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rust-secure-code/cargo-auditable/compare/v0.6.2...v0.6.5

Changelog: https://github.com/rust-secure-code/cargo-auditable/blob/v0.6.5/cargo-auditable/CHANGELOG.md
(cherry picked from commit 6c61c502464af20f9a9847fc76b07d0971fb5812)
---
 .../compilers/rust/cargo-auditable.nix        | 66 +++++++------------
 1 file changed, 23 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/compilers/rust/cargo-auditable.nix b/pkgs/development/compilers/rust/cargo-auditable.nix
index e05827031933..77185f267b5b 100644
--- a/pkgs/development/compilers/rust/cargo-auditable.nix
+++ b/pkgs/development/compilers/rust/cargo-auditable.nix
@@ -1,44 +1,30 @@
-{
-  lib,
-  buildPackages,
-  fetchFromGitHub,
-  fetchpatch,
-  makeRustPlatform,
-  installShellFiles,
-  stdenv,
-}:
+{ lib, buildPackages, fetchFromGitHub, makeRustPlatform, installShellFiles, stdenv }:
 
 let
   args = rec {
     pname = "cargo-auditable";
-    version = "0.6.2";
+    version = "0.6.5";
 
     src = fetchFromGitHub {
       owner = "rust-secure-code";
       repo = pname;
       rev = "v${version}";
-      sha256 = "sha256-ERIzx9Fveanq7/aWcB2sviTxIahvSu0sTwgpGf/aYE8=";
+      sha256 = "sha256-zjv2/qZM0vRyz45DeKRtPHaamv2iLtjpSedVTEXeDr8=";
     };
 
-    patches = [
-      (fetchpatch {
-        name = "rust-1.77-tests.patch";
-        url = "https://github.com/rust-secure-code/cargo-auditable/commit/5317a27244fc428335c4e7a1d066ae0f65f0d496.patch";
-        hash = "sha256-UblGseiSC/2eE4rcnTgYzxAMrutHFSdxKTHqKj1mX5o=";
-      })
-    ];
+    cargoHash = "sha256-uNoqWT3gVslGEPcyrfFeOquvSlLzZbPO4yM1YJeD8N4=";
 
-    cargoHash = "sha256-4o3ctun/8VcBRuj+j0Yaawdkyn6Z6LPp+FTyhPxQWU8=";
+    checkFlags = [
+      # requires wasm32-unknown-unknown target
+      "--skip=test_wasm"
+    ];
 
     meta = with lib; {
       description = "Tool to make production Rust binaries auditable";
       mainProgram = "cargo-auditable";
       homepage = "https://github.com/rust-secure-code/cargo-auditable";
       changelog = "https://github.com/rust-secure-code/cargo-auditable/blob/v${version}/cargo-auditable/CHANGELOG.md";
-      license = with licenses; [
-        mit # or
-        asl20
-      ];
+      license = with licenses; [ mit /* or */ asl20 ];
       maintainers = with maintainers; [ figsoda ];
       broken = stdenv.hostPlatform != stdenv.buildPlatform;
     };
@@ -51,27 +37,21 @@ let
     };
   };
 
-  bootstrap = rustPlatform.buildRustPackage (
-    args
-    // {
-      auditable = false;
-    }
-  );
+  bootstrap = rustPlatform.buildRustPackage (args // {
+    auditable = false;
+  });
 in
 
-rustPlatform.buildRustPackage.override { cargo-auditable = bootstrap; } (
-  args
-  // {
-    nativeBuildInputs = [
-      installShellFiles
-    ];
+rustPlatform.buildRustPackage.override { cargo-auditable = bootstrap; } (args // {
+  nativeBuildInputs = [
+    installShellFiles
+  ];
 
-    postInstall = ''
-      installManPage cargo-auditable/cargo-auditable.1
-    '';
+  postInstall = ''
+    installManPage cargo-auditable/cargo-auditable.1
+  '';
 
-    passthru = {
-      inherit bootstrap;
-    };
-  }
-)
+  passthru = {
+    inherit bootstrap;
+  };
+})
