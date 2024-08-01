From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvino: 2024.2.0 -> 2024.4.1
Date: Thu, 01 Aug 2024 02:09:42 +0000
Message-ID: <331423.patch.b23d20e724b6@nixpkgs.nixlore.dev>
In-Reply-To: <331423@nixpkgs.nixlore.dev>
References: <331423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331423/commits/b23d20e724b6c1f61dcefc419375b7fffc980883
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino/releases/tag/2024.3.0
https://github.com/openvinotoolkit/openvino/releases/tag/2024.4.0
https://github.com/openvinotoolkit/openvino/releases/tag/2024.4.1
---
 pkgs/development/libraries/openvino/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openvino/default.nix b/pkgs/development/libraries/openvino/default.nix
index 98129c5944d1..21372f8aea4c 100644
--- a/pkgs/development/libraries/openvino/default.nix
+++ b/pkgs/development/libraries/openvino/default.nix
@@ -18,6 +18,7 @@
 
 # runtime
 , flatbuffers
+, gflags
 , level-zero
 , libusb1
 , libxml2
@@ -48,6 +49,7 @@ let
 
   python = python3Packages.python.withPackages (ps: with ps; [
     cython
+    distutils
     pybind11
     setuptools
     sphinx
@@ -58,14 +60,14 @@ in
 
 stdenv.mkDerivation rec {
   pname = "openvino";
-  version = "2024.2.0";
+  version = "2024.4.1";
 
   src = fetchFromGitHub {
     owner = "openvinotoolkit";
     repo = "openvino";
     rev = "refs/tags/${version}";
     fetchSubmodules = true;
-    hash = "sha256-HiKKvmqgbwW625An+Su0EOHqVrP18yvG2aOzrS0jWr4=";
+    hash = "sha256-v0PPGFUHCGNWdlTff40Ol2NvaYglb/+L/zZAQujk6lk=";
   };
 
   outputs = [
@@ -117,6 +119,7 @@ stdenv.mkDerivation rec {
 
     # features
     (cmakeBool "ENABLE_INTEL_CPU" stdenv.hostPlatform.isx86_64)
+    (cmakeBool "ENABLE_INTEL_NPU" false) # undefined reference to `std::ios_base_library_init()@GLIBCXX_3.4.32'
     (cmakeBool "ENABLE_JS" false)
     (cmakeBool "ENABLE_LTO" true)
     (cmakeBool "ENABLE_ONEDNN_FOR_GPU" false)
@@ -138,6 +141,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     flatbuffers
+    gflags
     level-zero
     libusb1
     libxml2
