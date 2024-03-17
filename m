From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] thrift: reformat with nixfmt-rfc-style
Date: Sun, 17 Mar 2024 21:59:39 +0000
Message-ID: <296770.patch.3117ffff8439@nixpkgs.nixlore.dev>
In-Reply-To: <296770@nixpkgs.nixlore.dev>
References: <296770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296770/commits/3117ffff84398f51794b5fe0d0c59cd5cc49d29f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thrift/package.nix | 121 +++++++++++++++--------------
 1 file changed, 63 insertions(+), 58 deletions(-)

diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
index c638b6bd3d1e..5ed4f8e89e98 100644
--- a/pkgs/by-name/th/thrift/package.nix
+++ b/pkgs/by-name/th/thrift/package.nix
@@ -1,20 +1,21 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, boost
-, zlib
-, libevent
-, openssl
-, python3
-, cmake
-, pkg-config
-, bison
-, pkgsBuildHost
-, flex
-, glibcLocales
-, nix-update-script
-, testers
-, static ? stdenv.hostPlatform.isStatic
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  zlib,
+  libevent,
+  openssl,
+  python3,
+  cmake,
+  pkg-config,
+  bison,
+  pkgsBuildHost,
+  flex,
+  glibcLocales,
+  nix-update-script,
+  testers,
+  static ? stdenv.hostPlatform.isStatic,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Workaround to make the Python wrapper not drop this package:
   # pythonFull.buildEnv.override { extraLibs = [ thrift ]; }
-  pythonPath = [];
+  pythonPath = [ ];
 
   nativeBuildInputs = [
     bison
@@ -46,9 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]))
   ];
 
-  buildInputs = [
-    boost
-  ];
+  buildInputs = [ boost ];
 
   propagatedBuildInputs = [
     libevent
@@ -75,46 +74,49 @@ stdenv.mkDerivation (finalAttrs: {
     export PY_PREFIX=$out
   '';
 
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_JAVASCRIPT" false)
-    (lib.cmakeBool "BUILD_NODEJS" false)
-    (lib.cmakeBool "WITH_STATIC_LIB" static)
-    (lib.cmakeBool "Boost_USE_STATIC_LIBS" static)
-    (lib.cmakeBool "OPENSSL_USE_STATIC_LIBS" static)
-  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "-DTHRIFT_COMPILER=${pkgsBuildHost.thrift}/bin/thrift"
-  ];
+  cmakeFlags =
+    [
+      (lib.cmakeBool "BUILD_JAVASCRIPT" false)
+      (lib.cmakeBool "BUILD_NODEJS" false)
+      (lib.cmakeBool "WITH_STATIC_LIB" static)
+      (lib.cmakeBool "Boost_USE_STATIC_LIBS" static)
+      (lib.cmakeBool "OPENSSL_USE_STATIC_LIBS" static)
+    ]
+    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      "-DTHRIFT_COMPILER=${pkgsBuildHost.thrift}/bin/thrift"
+    ];
 
-  nativeCheckInputs = [
-    glibcLocales
-  ];
+  nativeCheckInputs = [ glibcLocales ];
 
   checkPhase =
     let
-      disabledTests = [
-        "PythonTestSSLSocket"
-        "PythonThriftTNonblockingServer"
-        "python_test"
-      ] ++ lib.optionals stdenv.isDarwin [
-        # Tests that hang up in the Darwin sandbox
-        "SecurityTest"
-        "SecurityFromBufferTest"
-
-        # fails on hydra, passes locally
-        "concurrency_test"
-
-        # Tests that fail in the Darwin sandbox when trying to use network
-        "UnitTests"
-        "TInterruptTest"
-        "TServerIntegrationTest"
-        "processor"
-        "TNonblockingServerTest"
-        "TNonblockingSSLServerTest"
-        "StressTest"
-        "StressTestConcurrent"
-        "StressTestNonBlocking"
-      ];
-    in ''
+      disabledTests =
+        [
+          "PythonTestSSLSocket"
+          "PythonThriftTNonblockingServer"
+          "python_test"
+        ]
+        ++ lib.optionals stdenv.isDarwin [
+          # Tests that hang up in the Darwin sandbox
+          "SecurityTest"
+          "SecurityFromBufferTest"
+
+          # fails on hydra, passes locally
+          "concurrency_test"
+
+          # Tests that fail in the Darwin sandbox when trying to use network
+          "UnitTests"
+          "TInterruptTest"
+          "TServerIntegrationTest"
+          "processor"
+          "TNonblockingServerTest"
+          "TNonblockingSSLServerTest"
+          "StressTest"
+          "StressTestConcurrent"
+          "StressTestNonBlocking"
+        ];
+    in
+    ''
       runHook preCheck
 
       export LD_LIBRARY_PATH=$PWD/lib
@@ -141,6 +143,9 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/apache/thrift/blob/v${finalAttrs.version}/CHANGES.md";
     license = licenses.asl20;
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ bjornfor anthonyroussel ];
+    maintainers = with maintainers; [
+      bjornfor
+      anthonyroussel
+    ];
   };
 })
