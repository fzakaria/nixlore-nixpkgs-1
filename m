From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fbthrift: 2025.02.10.00 -> 2025.04.21.00
Date: Wed, 02 Apr 2025 23:20:49 +0000
Message-ID: <395619.patch.7856babe156c@nixpkgs.nixlore.dev>
In-Reply-To: <395619@nixpkgs.nixlore.dev>
References: <395619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395619/commits/7856babe156cad8086810d8fc233057bcc33616a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/fbthrift/compare/refs/tags/v2025.02.10.00...v2025.04.21.00
---
 pkgs/by-name/fb/fbthrift/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
index c69aeb48bd97..1987f574e7f4 100644
--- a/pkgs/by-name/fb/fbthrift/package.nix
+++ b/pkgs/by-name/fb/fbthrift/package.nix
@@ -3,6 +3,7 @@
   stdenv,
 
   fetchFromGitHub,
+  fetchpatch,
 
   cmake,
   ninja,
@@ -25,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fbthrift";
-  version = "2025.02.10.00";
+  version = "2025.04.21.00";
 
   outputs = [
     # Trying to split this up further into `bin`, `out`, and `dev`
@@ -39,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "fbthrift";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-130BHYUFDo11T9bI7cQ7Y+lTnFSr3WNgJ7IA+3BE9+g=";
+    hash = "sha256-W86jBqq0wC8ZYcE7MQ76rV3axPf7efXieEot6ahonUI=";
   };
 
   patches = [
@@ -48,6 +49,16 @@ stdenv.mkDerivation (finalAttrs: {
     ./remove-cmake-install-rpath.patch
 
     ./glog-0.7.patch
+
+    # Backport upstream build system fixes. Remove on next update.
+    (fetchpatch {
+      url = "https://github.com/facebook/fbthrift/commit/638384afb83e5fae29a6483d20f9443b2342ca0b.patch";
+      hash = "sha256-q0VgaQtwAEgDHZ6btOLSnKfkP2cXstFPxPNdX1wcdCg=";
+    })
+    (fetchpatch {
+      url = "https://github.com/facebook/fbthrift/commit/350955beef40abec1e9d13112c9d2b7f95c29022.patch";
+      hash = "sha256-SaCZ0iczj8He2wujWN08QpizsTsK6OhreroOHY9f0BA=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -65,11 +76,11 @@ stdenv.mkDerivation (finalAttrs: {
     wangle
     zlib
     zstd
-    xxHash
   ];
 
   propagatedBuildInputs = [
     mvfst
+    xxHash
   ];
 
   cmakeFlags =
