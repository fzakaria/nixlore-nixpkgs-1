From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.sfepy: 2023.1 -> 2024.1
Date: Tue, 21 May 2024 06:33:02 +0000
Message-ID: <313314.patch.8615e6e9973a@nixpkgs.nixlore.dev>
In-Reply-To: <313314@nixpkgs.nixlore.dev>
References: <313314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313314/commits/8615e6e9973a0d8225a08d90c9db298f910749c3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sfepy/default.nix          | 39 ++++++++++++-------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
index 2ef05896f797..1e7153b8927e 100644
--- a/pkgs/development/python-modules/sfepy/default.nix
+++ b/pkgs/development/python-modules/sfepy/default.nix
@@ -1,12 +1,18 @@
 { lib
 , buildPythonPackage
+, pythonOlder
 , fetchFromGitHub
+, cmake
+, cython_0
+, ninja
+, oldest-supported-numpy
+, setuptools
+, scikit-build
 , numpy
 , scipy
 , matplotlib
 , pyparsing
 , tables
-, cython_0
 , python
 , sympy
 , meshio
@@ -15,35 +21,42 @@
 , openssh
 , pyvista
 , pytest
-, pythonOlder
 , stdenv
 }:
 
 buildPythonPackage rec {
   pname = "sfepy";
-  version = "2023.1";
-  format = "setuptools";
+  version = "2024.1";
+  pyproject = true;
+
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "sfepy";
     repo = "sfepy";
     rev = "release_${version}";
-    hash = "sha256-PuU6DL9zftHltpYI9VZQzKGIP8l9UUU8GVChrHtpNM0=";
+    hash = "sha256-r2Qx9uJmVS4ugJxrIxg2UscnYu1Qr4hEkcz66NyWGmA=";
   };
 
-  propagatedBuildInputs = [
-    numpy
+  build-system = [
+    cmake
     cython_0
+    ninja
+    oldest-supported-numpy
+    setuptools
+    scikit-build
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  dependencies = [
+    numpy
     scipy
     matplotlib
     pyparsing
     tables
     sympy
     meshio
-    mpi4py
-    psutil
-    openssh
     pyvista
   ];
 
@@ -72,11 +85,11 @@ buildPythonPackage rec {
     ${python.interpreter} -c "import sfepy; sfepy.test()"
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://sfepy.org/";
     description = "Simple Finite Elements in Python";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ wd15 ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ wd15 ];
     broken = stdenv.isDarwin;
   };
 }
