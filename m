From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] botan: snake_case -> camelCase
Date: Sun, 18 May 2025 13:38:46 +0000
Message-ID: <408391.patch.d7f29ba96111@nixpkgs.nixlore.dev>
In-Reply-To: <408391@nixpkgs.nixlore.dev>
References: <408391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408391/commits/d7f29ba961119035328190f72dd6f7b896cd43ae
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs uses camelCase unless the package natively uses another casing
format. Thus switch to camelCase to keep it consistent with Nixpkgs
standards.
---
 pkgs/development/libraries/botan/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
index 80daccdbe4dc..f64656f79876 100644
--- a/pkgs/development/libraries/botan/default.nix
+++ b/pkgs/development/libraries/botan/default.nix
@@ -14,9 +14,9 @@
   static ? stdenv.hostPlatform.isStatic, # generates static libraries *only*
 
   # build ESDM RNG plugin
-  with_esdm ? false,
+  withEsdm ? false,
   # useful, but have to disable tests for now, as /dev/tpmrm0 is not accessible
-  with_tpm2 ? false,
+  withTpm2 ? false,
   policy ? null,
 }:
 
@@ -69,13 +69,13 @@ let
           bzip2
           zlib
         ]
-        ++ lib.optionals (stdenv.hostPlatform.isLinux && with_tpm2) [
+        ++ lib.optionals (stdenv.hostPlatform.isLinux && withTpm2) [
           tpm2-tss
         ]
         ++ lib.optionals (lib.versionAtLeast version "3.6.0") [
           jitterentropy
         ]
-        ++ lib.optionals (lib.versionAtLeast version "3.7.0" && with_esdm) [
+        ++ lib.optionals (lib.versionAtLeast version "3.7.0" && withEsdm) [
           esdm
         ];
 
@@ -101,13 +101,13 @@ let
         ++ lib.optionals stdenv.cc.isClang [
           "--cc=clang"
         ]
-        ++ lib.optionals (stdenv.hostPlatform.isLinux && with_tpm2) [
+        ++ lib.optionals (stdenv.hostPlatform.isLinux && withTpm2) [
           "--with-tpm2"
         ]
         ++ lib.optionals (lib.versionAtLeast version "3.6.0") [
           "--enable-modules=jitter_rng"
         ]
-        ++ lib.optionals (lib.versionAtLeast version "3.7.0" && with_esdm) [
+        ++ lib.optionals (lib.versionAtLeast version "3.7.0" && withEsdm) [
           "--enable-modules=esdm_rng"
         ]
         ++ lib.optionals (lib.versionAtLeast version "3.8.0" && policy != null) [
