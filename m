From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] opencv3: cuda: add a libstdc++ integration test
Date: Thu, 02 Nov 2023 18:42:47 +0000
Message-ID: <265070.patch.c7dbb3ccc979@nixpkgs.nixlore.dev>
In-Reply-To: <265070@nixpkgs.nixlore.dev>
References: <265070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265070/commits/c7dbb3ccc9795a85f9bda642f783754deae7c111
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/3.x.nix            |  7 ++++++-
 pkgs/development/libraries/opencv/4.x.nix            |  2 +-
 pkgs/development/libraries/opencv/libstdcxx-test.nix | 10 +++++-----
 3 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
index 037192d871e7..33bb5bfae26d 100644
--- a/pkgs/development/libraries/opencv/3.x.nix
+++ b/pkgs/development/libraries/opencv/3.x.nix
@@ -1,6 +1,7 @@
 { lib, stdenv
 , fetchFromGitHub
 , fetchpatch
+, callPackage
 , cmake, pkg-config, unzip, zlib, pcre, hdf5
 , glog, boost, gflags, protobuf3_21
 , config
@@ -289,7 +290,11 @@ stdenv.mkDerivation {
 
   hardeningDisable = [ "bindnow" "relro" ];
 
-  passthru = lib.optionalAttrs enablePython { pythonPath = []; };
+  passthru = lib.optionalAttrs enablePython { pythonPath = []; } // {
+    tests = lib.optionalAttrs enableCuda {
+      no-libstdcxx-errors = callPackage ./libstdcxx-test.nix { attrName = "opencv3"; };
+    };
+  };
 
   meta = with lib; {
     description = "Open Computer Vision Library with more than 500 algorithms";
diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 87b116f92eb0..21fcfc432d78 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -495,7 +495,7 @@ effectiveStdenv.mkDerivation {
       };
     }
     // lib.optionalAttrs (enableCuda) {
-      no-libstdcxx-errors = callPackage ./libstdcxx-test.nix { };
+      no-libstdcxx-errors = callPackage ./libstdcxx-test.nix { attrName = "opencv4"; };
     };
   } // lib.optionalAttrs enablePython { pythonPath = [ ]; };
 
diff --git a/pkgs/development/libraries/opencv/libstdcxx-test.nix b/pkgs/development/libraries/opencv/libstdcxx-test.nix
index aab1101883c2..d8cc483da9a8 100644
--- a/pkgs/development/libraries/opencv/libstdcxx-test.nix
+++ b/pkgs/development/libraries/opencv/libstdcxx-test.nix
@@ -1,11 +1,11 @@
-{ python3Packages, runCommand }:
+{ python3Packages, runCommand, attrName }:
 
-runCommand "${python3Packages.opencv4.pname}-libstdcxx-test"
+runCommand "${python3Packages.${attrName}.name}-libstdcxx-test"
 {
   nativeBuildInputs = [
-    (python3Packages.python.withPackages (ps: with ps; [
-      (opencv4.override { enableCuda = true; })
-      scikit-image
+    (python3Packages.python.withPackages (ps: [
+      (ps.${attrName}.override { enableCuda = true; })
+      ps.scikit-image
     ]))
   ];
 } ''
