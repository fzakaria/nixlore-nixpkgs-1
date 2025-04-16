From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-vet: refactor
Date: Wed, 16 Apr 2025 17:55:03 +0000
Message-ID: <399274.patch.6441a16a246f@nixpkgs.nixlore.dev>
In-Reply-To: <399274@nixpkgs.nixlore.dev>
References: <399274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399274/commits/6441a16a246fb3dccc925a0b7790982d620e5042
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-vet/default.nix          | 24 +++++++------------
 pkgs/top-level/all-packages.nix               |  4 +---
 2 files changed, 10 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-vet/default.nix b/pkgs/development/tools/rust/cargo-vet/default.nix
index 6ab35add1fff..25bde7e2bbd2 100644
--- a/pkgs/development/tools/rust/cargo-vet/default.nix
+++ b/pkgs/development/tools/rust/cargo-vet/default.nix
@@ -2,43 +2,37 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  stdenv,
-  Security,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-vet";
   version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "mozilla";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-HSEhFCcdC79OA8MP73De+iLIjcr1XMHxfJ9a1Q3JJYI=";
+    repo = "cargo-vet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HSEhFCcdC79OA8MP73De+iLIjcr1XMHxfJ9a1Q3JJYI=";
   };
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-+X6DLxWPWMcGzJMVZAj3C5P5MyywIb4ml0Jsyo9/uAE=";
 
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-
   # the test_project tests require internet access
-  checkFlags = [
-    "--skip=test_project"
-  ];
+  checkFlags = [ "--skip=test_project" ];
 
-  meta = with lib; {
+  meta = {
     description = "Tool to help projects ensure that third-party Rust dependencies have been audited by a trusted source";
     mainProgram = "cargo-vet";
     homepage = "https://mozilla.github.io/cargo-vet";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20 # or
       mit
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       figsoda
       jk
       matthiasbeyer
     ];
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index efd4f3ec464f..f4f11184c279 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7009,9 +7009,7 @@ with pkgs;
   cargo-udeps = callPackage ../development/tools/rust/cargo-udeps {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
   };
-  cargo-vet = callPackage ../development/tools/rust/cargo-vet {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  cargo-vet = callPackage ../development/tools/rust/cargo-vet { };
   cargo-watch = callPackage ../development/tools/rust/cargo-watch {
     inherit (darwin.apple_sdk.frameworks) Foundation Cocoa;
   };
