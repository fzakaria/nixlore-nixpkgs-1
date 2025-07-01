From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyscf: cleanup
Date: Tue, 01 Jul 2025 01:28:44 +0000
Message-ID: <421373.patch.e6e2ff803ed2@nixpkgs.nixlore.dev>
In-Reply-To: <421373@nixpkgs.nixlore.dev>
References: <421373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421373/commits/e6e2ff803ed2fcf88b85a7d280caf10810a958f5
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyscf/default.nix          | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 919b5201df54..30ad39ab4dde 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -11,13 +11,14 @@
   h5py,
   numpy,
   scipy,
+  setuptools,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pyscf";
   version = "2.9.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyscf";
@@ -27,12 +28,11 @@ buildPythonPackage rec {
   };
 
   # setup.py calls Cmake and passes the arguments in CMAKE_CONFIGURE_ARGS to cmake.
-  build-system = [ cmake ];
-  dontUseCmakeConfigure = true;
-  preConfigure = ''
-    export CMAKE_CONFIGURE_ARGS="-DBUILD_LIBCINT=0 -DBUILD_LIBXC=0 -DBUILD_XCFUN=0"
-    PYSCF_INC_DIR="${libcint}:${libxc}:${xcfun}";
-  '';
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
 
   buildInputs = [
     blas
@@ -41,6 +41,12 @@ buildPythonPackage rec {
     xcfun
   ];
 
+  dontUseCmakeConfigure = true;
+  preConfigure = ''
+    export CMAKE_CONFIGURE_ARGS="-DBUILD_LIBCINT=0 -DBUILD_LIBXC=0 -DBUILD_XCFUN=0"
+    PYSCF_INC_DIR="${libcint}:${libxc}:${xcfun}";
+  '';
+
   dependencies = [
     cppe
     h5py
@@ -99,14 +105,14 @@ buildPythonPackage rec {
     "--ignore-glob=pyscf/grad/test/test_casscf.py"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python-based simulations of chemistry framework";
     homepage = "https://github.com/pyscf/pyscf";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     platforms = [
       "x86_64-linux"
       "x86_64-darwin"
     ];
-    maintainers = [ maintainers.sheepforce ];
+    maintainers = [ lib.maintainers.sheepforce ];
   };
 }
