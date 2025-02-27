From: "Alexandru Scvortov" <code@scvalex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] translatelocally: add buildArch flag
Date: Thu, 27 Feb 2025 13:31:08 +0000
Message-ID: <385549.patch.ebfb53692bfd@nixpkgs.nixlore.dev>
In-Reply-To: <385549@nixpkgs.nixlore.dev>
References: <385549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385549/commits/ebfb53692bfd7c8876e3a261392a23c7864fc80b
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/translatelocally/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tr/translatelocally/package.nix b/pkgs/by-name/tr/translatelocally/package.nix
index 4249331b2b08..3ade4781eca9 100644
--- a/pkgs/by-name/tr/translatelocally/package.nix
+++ b/pkgs/by-name/tr/translatelocally/package.nix
@@ -12,6 +12,7 @@
   runCommand,
   translatelocally,
   translatelocally-models,
+  buildArch ? "x86-64",
 }:
 
 let
@@ -65,6 +66,10 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DBLAS_LIBRARIES=-lblas"
     "-DCBLAS_LIBRARIES=-lcblas"
+
+    # See the following for context:
+    # https://github.com/NixOS/nixpkgs/pull/385549
+    (lib.optionalString stdenv.hostPlatform.isx86_64 "-DBUILD_ARCH=${buildArch}")
   ];
 
   passthru.tests = {
