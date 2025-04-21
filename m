From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] secretscanner: build with vectorscan instead of hyperscan
Date: Mon, 21 Apr 2025 05:19:43 +0000
Message-ID: <400460.patch.a8e2ff4683df@nixpkgs.nixlore.dev>
In-Reply-To: <400460@nixpkgs.nixlore.dev>
References: <400460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400460/commits/a8e2ff4683df34fa2901aa93a1cbacadd4092ede
X-GitHub-Login: armadilloT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/310772 for context.

This brings us aarch64-linux support for free.
---
 pkgs/by-name/se/secretscanner/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/secretscanner/package.nix b/pkgs/by-name/se/secretscanner/package.nix
index 356ecd9102f3..be6f24c530ff 100644
--- a/pkgs/by-name/se/secretscanner/package.nix
+++ b/pkgs/by-name/se/secretscanner/package.nix
@@ -2,11 +2,11 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  hyperscan,
   pkg-config,
   protobuf,
   protoc-gen-go,
   protoc-gen-go-grpc,
+  vectorscan,
 }:
 
 buildGoModule rec {
@@ -35,7 +35,7 @@ buildGoModule rec {
   ];
 
   buildInputs = [
-    hyperscan
+    vectorscan
   ];
 
   preBuild = ''
@@ -52,7 +52,10 @@ buildGoModule rec {
     mainProgram = "secretscanner";
     homepage = "https://github.com/deepfence/SecretScanner";
     changelog = "https://github.com/deepfence/SecretScanner/releases/tag/v${version}";
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
   };
