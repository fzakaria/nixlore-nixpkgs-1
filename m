From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python312Packages.pyopencl: support Darwin platform
Date: Tue, 22 Apr 2025 01:04:08 +0000
Message-ID: <400707.patch.b362e0e3eaa2@nixpkgs.nixlore.dev>
In-Reply-To: <400707@nixpkgs.nixlore.dev>
References: <400707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400707/commits/b362e0e3eaa24fd0616ca8973550157eb421c2e1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopencl/default.nix        | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 741ba71c3037..189102d67931 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -28,10 +28,6 @@
   pocl,
 }:
 
-let
-  os-specific-buildInputs =
-    if stdenv.hostPlatform.isDarwin then [ darwin.apple_sdk.frameworks.OpenCL ] else [ ocl-icd ];
-in
 buildPythonPackage rec {
   pname = "pyopencl";
   version = "2025.1";
@@ -57,8 +53,9 @@ buildPythonPackage rec {
 
   buildInputs = [
     opencl-headers
+    ocl-icd
     pybind11
-  ] ++ os-specific-buildInputs;
+  ];
 
   dependencies = [
     numpy
@@ -73,6 +70,12 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ] ++ pytools.optional-dependencies.siphash;
 
+  env = {
+    CL_INC_DIR = "${opencl-headers}/include";
+    CL_LIB_DIR = "${ocl-icd}/lib";
+    CL_LIBNAME = "${ocl-icd}/lib/libOpenCL${stdenv.hostPlatform.extensions.sharedLibrary}";
+  };
+
   preCheck = ''
     rm -rf pyopencl
   '';
@@ -92,10 +95,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/inducer/pyopencl/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
-    badPlatforms = [
-      # ld: symbol(s) not found for architecture arm64/x86_64
-      lib.systems.inspect.patterns.isDarwin
-    ];
   };
 }
