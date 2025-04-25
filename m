From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gz-utils: make use of gz-cmake's propagated dependencies
Date: Fri, 25 Apr 2025 14:14:33 +0000
Message-ID: <401775.patch.491dbdd35077@nixpkgs.nixlore.dev>
In-Reply-To: <401775@nixpkgs.nixlore.dev>
References: <401775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401775/commits/491dbdd35077c070236e7a496d37946cd136d8c8
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-utils/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
index 1cea15d62385..44cf73344f0b 100644
--- a/pkgs/by-name/gz/gz-utils/package.nix
+++ b/pkgs/by-name/gz/gz-utils/package.nix
@@ -5,15 +5,11 @@
 
   # nativeBuildInputs
   cmake,
-  gz-cmake,
 
   # buildInputs
   cli11,
+  gz-cmake, # and checkInputs
   spdlog,
-
-  # checkInputs
-  python3,
-  gtest,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "gz-utils";
@@ -36,10 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    gz-cmake
   ];
 
+  # Use `gz-cmake`'s `propagatedNativeBuildInputs` during building
+  # by passing it in `buildInputs`.
   buildInputs = [
+    (gz-cmake.override { withDocs = true; })
     cli11
     spdlog
   ];
@@ -51,9 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "GZ_UTILS_VENDOR_CLI11" false)
   ];
 
+  # Use gz-cmake's `propagatedNativeBuildInputs` for tests
+  # by passing `gz-cmake` in `checkInputs`
   checkInputs = [
-    python3
-    gtest
+    (gz-cmake.override {
+      withTests = finalAttrs.doCheck;
+    })
   ];
 
   doCheck = true;
