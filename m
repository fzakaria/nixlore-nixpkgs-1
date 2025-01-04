From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/40] cargo-crev: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 16:35:31 +0000
Message-ID: <370895.patch.756d00ccfb96@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895/commits/756d00ccfb963491c4eafd60882bc1b1af39860c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-crev/default.nix         | 54 +++++++++++++------
 1 file changed, 37 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-crev/default.nix b/pkgs/development/tools/rust/cargo-crev/default.nix
index 31bc6f219ab4..b9ee51deb2ee 100644
--- a/pkgs/development/tools/rust/cargo-crev/default.nix
+++ b/pkgs/development/tools/rust/cargo-crev/default.nix
@@ -1,15 +1,17 @@
-{ lib, stdenv
-, fetchFromGitHub
-, rustPlatform
-, perl
-, pkg-config
-, SystemConfiguration
-, Security
-, CoreFoundation
-, curl
-, libiconv
-, openssl
-, git
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  perl,
+  pkg-config,
+  SystemConfiguration,
+  Security,
+  CoreFoundation,
+  curl,
+  libiconv,
+  openssl,
+  gitMinimal,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,17 +33,35 @@ rustPlatform.buildRustPackage rec {
     git config --global user.email "nobody@example.com"
   '';
 
-  nativeBuildInputs = [ perl pkg-config ];
+  nativeBuildInputs = [
+    perl
+    pkg-config
+  ];
 
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ SystemConfiguration Security CoreFoundation libiconv curl ];
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      SystemConfiguration
+      Security
+      CoreFoundation
+      libiconv
+      curl
+    ];
 
-  nativeCheckInputs = [ git ];
+  nativeCheckInputs = [ gitMinimal ];
 
   meta = with lib; {
     description = "Cryptographically verifiable code review system for the cargo (Rust) package manager";
     mainProgram = "cargo-crev";
     homepage = "https://github.com/crev-dev/cargo-crev";
-    license = with licenses; [ asl20 mit mpl20 ];
-    maintainers = with maintainers; [ b4dm4n matthiasbeyer ];
+    license = with licenses; [
+      asl20
+      mit
+      mpl20
+    ];
+    maintainers = with maintainers; [
+      b4dm4n
+      matthiasbeyer
+    ];
   };
 }
