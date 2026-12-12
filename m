From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.memray: 1.19.3 -> 1.21.0
Date: Sat, 12 Dec 2026 11:42:29 +0000
Message-ID: <601275.patch.426f25766bd1@nixpkgs.nixlore.dev>
In-Reply-To: <601275@nixpkgs.nixlore.dev>
References: <601275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601275/commits/426f25766bd16f613ded047917c861f6ccce4049
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/memray/default.nix         | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/memray/default.nix b/pkgs/development/python-modules/memray/default.nix
index 74d6c9404381..ff1d83e8d300 100644
--- a/pkgs/development/python-modules/memray/default.nix
+++ b/pkgs/development/python-modules/memray/default.nix
@@ -1,12 +1,13 @@
 {
   lib,
   buildPythonPackage,
+  cmake,
   cython,
-  distutils,
   fetchFromGitHub,
   greenlet,
   ipython,
   jinja2,
+  ninja,
   pkg-config,
   pkgconfig,
   pkgs,
@@ -15,34 +16,37 @@
   pytestCheckHook,
   pythonOlder,
   rich,
-  setuptools,
+  scikit-build-core,
   stdenv,
   textual,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "memray";
-  version = "1.19.3";
+  version = "1.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bloomberg";
     repo = "memray";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A9XbVpuW/MlMNdFq5bbpg90GFh5c1aEWQOvGAOXyUgc=";
+    hash = "sha256-epA2LqHwmOX6Rqi7xAvpSmgdC6OqgYBdf41iS/3yWEg=";
   };
 
   build-system = [
-    distutils
-    setuptools
+    cmake
+    cython
+    ninja
+    scikit-build-core
   ];
 
+  dontUseCmakeConfigure = true;
+
   __darwinAllowLocalNetworking = true;
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    cython
     pkgs.libunwind
     pkgs.lz4
   ]
@@ -84,6 +88,10 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # Very time-consuming and some tests fails (performance-related?)
     "tests/integration/test_main.py"
+    # Try to compile native C extensions via setup.py at test time, which
+    # requires a build environment not available in the Nix sandbox
+    "tests/integration/test_extensions.py"
+    "tests/integration/test_native_tracking.py"
   ];
 
   meta = {
