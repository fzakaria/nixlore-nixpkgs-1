From: "Philipp Arras" <c@philipp-arras.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ducc0: 0.36.0 -> 0.37.1
Date: Tue, 11 Mar 2025 09:55:04 +0000
Message-ID: <388941.patch.e8483e5d2f04@nixpkgs.nixlore.dev>
In-Reply-To: <388941@nixpkgs.nixlore.dev>
References: <388941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388941/commits/e8483e5d2f04e8a83de90479203f02084d43e4c3
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ducc0/default.nix          | 47 ++++++++++++-------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
index 02d4dd960128..686c39eb4a3b 100644
--- a/pkgs/development/python-modules/ducc0/default.nix
+++ b/pkgs/development/python-modules/ducc0/default.nix
@@ -2,34 +2,51 @@
   lib,
   buildPythonPackage,
   fetchFromGitLab,
+  cmake,
+  nanobind,
+  ninja,
+  scikit-build-core,
+  setuptools,
   numpy,
-  pybind11,
   pytestCheckHook,
-  pythonOlder,
-  setuptools,
+  scipy,
+  pytest-xdist,
 }:
 
 buildPythonPackage rec {
   pname = "ducc0";
-  version = "0.36.0";
+  version = "0.37.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitLab {
     domain = "gitlab.mpcdf.mpg.de";
     owner = "mtr";
     repo = "ducc";
-    rev = "ducc0_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-S/H3+EykNxqbs8Tca3T95SK3Hzst49hOPkO0ocs80t0=";
+    tag = "ducc0_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    hash = "sha256-aBKbDDUUiHIpVX7NtNJOQAH/hov7Zj5O5bE6J25ck10=";
   };
 
-  buildInputs = [ pybind11 ];
-  propagatedBuildInputs = [ numpy ];
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail '"pybind11>=2.6.0", ' ""
+  '';
+
+  DUCC0_USE_NANOBIND = "";
+  DUCC0_OPTIMIZATION = "portable";
+
+  build-system = [
+    cmake
+    nanobind
+    ninja
+    scikit-build-core
+    setuptools
+  ];
+  dontUseCmakeConfigure = true;
+  dependencies = [ numpy ];
 
   nativeCheckInputs = [
     pytestCheckHook
-    setuptools
+    scipy
+    pytest-xdist
   ];
   pytestFlagsArray = [ "python/test" ];
   pythonImportsCheck = [ "ducc0" ];
@@ -39,12 +56,10 @@ buildPythonPackage rec {
     cp -r ${src}/src/ducc0 $out/include
   '';
 
-  DUCC0_OPTIMIZATION = "portable-strip";
-
-  meta = with lib; {
+  meta = {
     homepage = "https://gitlab.mpcdf.mpg.de/mtr/ducc";
     description = "Efficient algorithms for Fast Fourier transforms and more";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ parras ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ parras ];
   };
 }
