From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] castxml: refactor
Date: Thu, 16 May 2024 03:14:57 +0000
Message-ID: <312110.patch.b19032d19e28@nixpkgs.nixlore.dev>
In-Reply-To: <312110@nixpkgs.nixlore.dev>
References: <312110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312110/commits/b19032d19e28af8394864bc62d18d8ce8c0ffb7a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- split outputs
- remove propagatedBuildInputs
---
 pkgs/by-name/ca/castxml/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ca/castxml/package.nix b/pkgs/by-name/ca/castxml/package.nix
index 2b0a255bbdc8..f5ef27b077ef 100644
--- a/pkgs/by-name/ca/castxml/package.nix
+++ b/pkgs/by-name/ca/castxml/package.nix
@@ -1,10 +1,11 @@
 {
+  lib,
   cmake,
   fetchFromGitHub,
-  lib,
   libffi,
   libxml2,
   llvmPackages,
+  ninja,
   python3,
   stdenv,
   zlib,
@@ -30,11 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    ninja
     (lib.getDev llvm)
-  ]
-  ++ lib.optionals (withManual || withHTML) [
-    sphinx
-  ];
+  ] ++ lib.optionals (withManual || withHTML) [ sphinx ];
 
   buildInputs = [
     libclang
@@ -43,8 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  propagatedBuildInputs = [
-    libclang
+  outputs = [
+    "out"
+    "doc"
+    "man"
   ];
 
   cmakeFlags = [
