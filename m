From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] orthanc: add `passthru.framework`
Date: Wed, 19 Mar 2025 19:36:05 +0000
Message-ID: <391361.patch.1c5f4c0428ea@nixpkgs.nixlore.dev>
In-Reply-To: <391361@nixpkgs.nixlore.dev>
References: <391361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391361/commits/1c5f4c0428ea80ff3a743742ed9f40cecc5a2add
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orthanc/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orthanc/package.nix b/pkgs/by-name/or/orthanc/package.nix
index 32e252a470fd..31ec189162b5 100644
--- a/pkgs/by-name/or/orthanc/package.nix
+++ b/pkgs/by-name/or/orthanc/package.nix
@@ -23,6 +23,7 @@
   unzip,
   versionCheckHook,
   nixosTests,
+  orthanc-framework,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -120,8 +121,11 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.tests = {
-    inherit (nixosTests) orthanc;
+  passthru = {
+    framework = orthanc-framework;
+    tests = {
+      inherit (nixosTests) orthanc;
+    };
   };
 
   meta = {
