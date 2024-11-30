From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] fizz: format with `nixfmt-rfc-style`
Date: Sat, 30 Nov 2024 14:18:41 +0000
Message-ID: <360437.patch.15de9b55e162@nixpkgs.nixlore.dev>
In-Reply-To: <360437@nixpkgs.nixlore.dev>
References: <360437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360437/commits/15de9b55e162abcd8e9e29f0c3babe390163a0d6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 95d28ae657e6cc9eb01abbfc1623138955c798ac)
(cherry picked from commit 342b7edf01254487d60d92db010095856a133d19)
---
 pkgs/development/libraries/fizz/default.nix | 76 ++++++++++++---------
 1 file changed, 42 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/libraries/fizz/default.nix b/pkgs/development/libraries/fizz/default.nix
index d53611cdc29f..481e5ed326a0 100644
--- a/pkgs/development/libraries/fizz/default.nix
+++ b/pkgs/development/libraries/fizz/default.nix
@@ -1,18 +1,19 @@
-{ stdenv
-, fetchFromGitHub
-, cmake
-, libevent
-, double-conversion
-, glog
-, lib
-, zstd
-, gflags
-, libiberty
-, openssl
-, folly
-, libsodium
-, gtest
-, zlib
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libevent,
+  double-conversion,
+  glog,
+  lib,
+  zstd,
+  gflags,
+  libiberty,
+  openssl,
+  folly,
+  libsodium,
+  gtest,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,12 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeDir = "../fizz";
 
-  cmakeFlags = [
-    "-Wno-dev"
-    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.14" # For aligned allocation
-  ];
+  cmakeFlags =
+    [
+      "-Wno-dev"
+      (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.14" # For aligned allocation
+    ];
 
   NIX_LDFLAGS = "-lz";
 
@@ -56,19 +59,21 @@ stdenv.mkDerivation (finalAttrs: {
   checkInputs = [
     gtest
   ];
-  preCheck = let
-    disabledTests = [
-      # these don't work with openssl 3.x probably due to
-      # https://github.com/openssl/openssl/issues/13283
-      "DefaultCertificateVerifierTest.TestVerifySuccess"
-      "DefaultCertificateVerifierTest.TestVerifyWithIntermediates"
+  preCheck =
+    let
+      disabledTests = [
+        # these don't work with openssl 3.x probably due to
+        # https://github.com/openssl/openssl/issues/13283
+        "DefaultCertificateVerifierTest.TestVerifySuccess"
+        "DefaultCertificateVerifierTest.TestVerifyWithIntermediates"
 
-      # timing-related & flaky
-      "SlidingBloomReplayCacheTest.TestTimeBucketing"
-    ];
-  in ''
-    export GTEST_FILTER="-${lib.concatStringsSep ":" disabledTests}"
-  '';
+        # timing-related & flaky
+        "SlidingBloomReplayCacheTest.TestTimeBucketing"
+      ];
+    in
+    ''
+      export GTEST_FILTER="-${lib.concatStringsSep ":" disabledTests}"
+    '';
 
   meta = with lib; {
     description = "C++14 implementation of the TLS-1.3 standard";
@@ -76,6 +81,9 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/facebookincubator/fizz/releases/tag/v${finalAttrs.version}";
     license = licenses.bsd3;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ pierreis kylesferrazza ];
+    maintainers = with maintainers; [
+      pierreis
+      kylesferrazza
+    ];
   };
 })
