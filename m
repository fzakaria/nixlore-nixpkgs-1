From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] argc: add passthru.tests.cross
Date: Sun, 21 Apr 2024 12:47:10 +0000
Message-ID: <305729.patch.c0eb246672df@nixpkgs.nixlore.dev>
In-Reply-To: <305729@nixpkgs.nixlore.dev>
References: <305729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305729/commits/c0eb246672df563360e8b5b5c1c506639e165367
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argc/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
index dc7d565d93e1..8c286ebff9e6 100644
--- a/pkgs/by-name/ar/argc/package.nix
+++ b/pkgs/by-name/ar/argc/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPackages,
+  pkgsCross,
   rustPlatform,
   stdenv,
   fetchFromGitHub,
@@ -36,6 +37,20 @@ rustPlatform.buildRustPackage rec {
 
   disallowedReferences = lib.optional (!canExecuteHost) buildPackages.argc;
 
+  passthru = {
+    tests = {
+      cross =
+        (
+          if stdenv.hostPlatform.isDarwin then
+            if stdenv.hostPlatform.isAarch64 then pkgsCross.x86_64-darwin else pkgsCross.aarch64-darwin
+          else if stdenv.hostPlatform.isAarch64 then
+            pkgsCross.gnu64
+          else
+            pkgsCross.aarch64-multiplatform
+        ).argc;
+    };
+  };
+
   meta = with lib; {
     description = "Command-line options, arguments and sub-commands parser for bash";
     mainProgram = "argc";
