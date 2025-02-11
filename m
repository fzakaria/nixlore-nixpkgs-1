From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] botan3: 3.6.1 -> 3.7.1
Date: Tue, 11 Feb 2025 07:19:03 +0000
Message-ID: <381091.patch.102b1b06f343@nixpkgs.nixlore.dev>
In-Reply-To: <381091@nixpkgs.nixlore.dev>
References: <381091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381091/commits/102b1b06f34307f43fed54b7fb09ef7f79942d95
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/libraries/botan/default.nix | 39 ++++++++++++++++++--
 1 file changed, 36 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
index 3de632e7b2be..75c9466cd404 100644
--- a/pkgs/development/libraries/botan/default.nix
+++ b/pkgs/development/libraries/botan/default.nix
@@ -8,9 +8,22 @@
   zlib,
   jitterentropy,
   darwin,
+  esdm,
+  tpm2-tss,
   static ? stdenv.hostPlatform.isStatic, # generates static libraries *only*
+
+  # build ESDM RNG plugin
+  with_esdm ? false,
+  # useful, but have to disable tests for now, as /dev/tpmrm0 is not accessible
+  with_tpm2 ? false,
+  # only allow BSI approved algorithms, FFI and SHAKE for XMSS
+  with_bsi_policy ? false,
+  # only allow NIST approved algorithms
+  with_nist_policy ? false,
 }:
 
+assert (!with_bsi_policy && !with_nist_policy) || (with_bsi_policy != with_nist_policy);
+
 let
   common =
     {
@@ -58,8 +71,14 @@ let
             Security
           ]
         )
+        ++ lib.optionals (stdenv.hostPlatform.isLinux && with_tpm2) [
+          tpm2-tss
+        ]
         ++ lib.optionals (lib.versionAtLeast version "3.6.0") [
           jitterentropy
+        ]
+        ++ lib.optionals (lib.versionAtLeast version "3.7.0" && with_esdm) [
+          esdm
         ];
 
       buildTargets =
@@ -84,8 +103,22 @@ let
         ++ lib.optionals stdenv.cc.isClang [
           "--cc=clang"
         ]
+        ++ lib.optionals (stdenv.hostPlatform.isLinux && with_tpm2) [
+          "--with-tpm2"
+        ]
         ++ lib.optionals (lib.versionAtLeast version "3.6.0") [
           "--enable-modules=jitter_rng"
+        ]
+        ++ lib.optionals (lib.versionAtLeast version "3.7.0" && with_esdm) [
+          "--enable-modules=esdm_rng"
+        ]
+        ++ lib.optionals (lib.versionAtLeast version "3.7.0" && with_bsi_policy) [
+          "--module-policy=bsi"
+          "--enable-module=ffi"
+          "--enable-module=shake"
+        ]
+        ++ lib.optionals (lib.versionAtLeast version "3.7.0" && with_nist_policy) [
+          "--module-policy=nist"
         ];
 
       configurePhase = ''
@@ -105,7 +138,7 @@ let
         ln -s botan-*.pc botan.pc || true
       '';
 
-      doCheck = true;
+      doCheck = !with_tpm2 && !with_bsi_policy;
 
       meta = with lib; {
         description = "Cryptographic algorithms library";
@@ -122,8 +155,8 @@ let
 in
 {
   botan3 = common {
-    version = "3.6.1";
-    hash = "sha256-fLhXXYjSMsdxdHadf54ku0REQWBYWYbuvWbnScuakIk=";
+    version = "3.7.1";
+    hash = "sha256-/AYgRjRhyq6o5g8GcR1+Q3o60e69beSsKcFLvZAczRs=";
   };
 
   botan2 = common {
