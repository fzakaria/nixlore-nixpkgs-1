From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/34] cargo-crev: use `gitSetupHook`
Date: Tue, 13 May 2025 06:13:37 +0000
Message-ID: <406679.patch.c983c2832a7e@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/c983c2832a7ee2ee1513446a5b021bc71c5c3733
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-crev/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-crev/package.nix b/pkgs/by-name/ca/cargo-crev/package.nix
index 11b1a97c8724..cce283d3fcfe 100644
--- a/pkgs/by-name/ca/cargo-crev/package.nix
+++ b/pkgs/by-name/ca/cargo-crev/package.nix
@@ -9,6 +9,7 @@
   libiconv,
   openssl,
   gitMinimal,
+  gitSetupHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -18,8 +19,8 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "crev-dev";
     repo = "cargo-crev";
-    rev = "v${version}";
-    sha256 = "sha256-tuOFanGmIRQs0whXINplfHNyKBhJ1QGF+bBVxqGX/yU=";
+    tag = "v${version}";
+    hash = "sha256-tuOFanGmIRQs0whXINplfHNyKBhJ1QGF+bBVxqGX/yU=";
   };
 
   useFetchCargoVendor = true;
@@ -27,8 +28,6 @@ rustPlatform.buildRustPackage rec {
 
   preCheck = ''
     export HOME=$(mktemp -d)
-    git config --global user.name "Nixpkgs Test"
-    git config --global user.email "nobody@example.com"
   '';
 
   nativeBuildInputs = [
@@ -43,18 +42,21 @@ rustPlatform.buildRustPackage rec {
       curl
     ];
 
-  nativeCheckInputs = [ gitMinimal ];
+  nativeCheckInputs = [
+    gitMinimal
+    gitSetupHook
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Cryptographically verifiable code review system for the cargo (Rust) package manager";
     mainProgram = "cargo-crev";
     homepage = "https://github.com/crev-dev/cargo-crev";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20
       mit
       mpl20
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       b4dm4n
       matthiasbeyer
     ];
