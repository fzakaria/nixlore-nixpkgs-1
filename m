From: "Philipp Arras" <c@philipp-arras.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nanobind: 2.0.0 -> 2.1.0
Date: Mon, 26 Aug 2024 06:37:40 +0000
Message-ID: <337405.patch.3f4ecf8adcf1@nixpkgs.nixlore.dev>
In-Reply-To: <337405@nixpkgs.nixlore.dev>
References: <337405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337405/commits/3f4ecf8adcf1d9da54e50ebcc7c84d722d2131c8
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nanobind/default.nix       | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
index b02f229ec136..66df98f351bc 100644
--- a/pkgs/development/python-modules/nanobind/default.nix
+++ b/pkgs/development/python-modules/nanobind/default.nix
@@ -1,31 +1,37 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
   cmake,
-  eigen,
   ninja,
-  scikit-build,
+  pathspec,
+  scikit-build-core,
+
+  # dependencies
+  eigen,
+
+  # tests
   pytestCheckHook,
   numpy,
   scipy,
   torch,
+  tensorflow-bin,
   jax,
   jaxlib,
-  tensorflow,
-  setuptools,
 }:
 buildPythonPackage rec {
   pname = "nanobind";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wjakob";
     repo = "nanobind";
     rev = "refs/tags/v${version}";
-    hash = "sha256-yDFrhSIWywWw7ri5aHRPigi9ujDeazpJa4AVrkLx5BI=";
+    hash = "sha256-AO/EHx2TlXidalhPb+xuUchaek4ki7fDExu2foBgUp0=";
     fetchSubmodules = true;
   };
 
@@ -34,11 +40,11 @@ buildPythonPackage rec {
   build-system = [
     cmake
     ninja
-    scikit-build
-    setuptools
+    pathspec
+    scikit-build-core
   ];
 
-  buildInputs = [ eigen ];
+  dependencies = [ eigen ];
   dontUseCmakeBuildDir = true;
 
   preCheck = ''
@@ -51,7 +57,7 @@ buildPythonPackage rec {
     numpy
     scipy
     torch
-    tensorflow
+    tensorflow-bin
     jax
     jaxlib
   ];
