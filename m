From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.phonopy: 2.34.1 -> 2.37.0
Date: Sun, 16 Feb 2025 18:30:34 +0000
Message-ID: <382633.patch.992464cb6190@nixpkgs.nixlore.dev>
In-Reply-To: <382633@nixpkgs.nixlore.dev>
References: <382633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382633/commits/992464cb61903d0c3f63fe434af5c408c1cedbd5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/phonopy/phonopy/compare/v2.34.1...v2.37.0

Changelog: http://phonopy.github.io/phonopy/changelog.html
---
 .../python-modules/phonopy/default.nix        | 60 ++++++++++---------
 1 file changed, 33 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/phonopy/default.nix b/pkgs/development/python-modules/phonopy/default.nix
index 64abc48992ba..ce91f53e9d72 100644
--- a/pkgs/development/python-modules/phonopy/default.nix
+++ b/pkgs/development/python-modules/phonopy/default.nix
@@ -1,53 +1,59 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+
+  # build-system
+  cmake,
+  nanobind,
+  ninja,
   numpy,
-  pyyaml,
-  matplotlib,
+  scikit-build-core,
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   h5py,
+  matplotlib,
+  pyyaml,
   scipy,
   spglib,
+  symfc,
+
   pytestCheckHook,
-  pythonOlder,
-  setuptools,
-  scikit-build-core,
-  cmake,
-  setuptools-scm,
-  ninja,
-  pkg-config,
-  nanobind,
 }:
 
 buildPythonPackage rec {
   pname = "phonopy";
-  version = "2.34.1";
+  version = "2.37.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-54lKi1zuT/m8pftZc5Oq9advU7hqcrLi/PUX/DL4g2U=";
+  src = fetchFromGitHub {
+    owner = "phonopy";
+    repo = "phonopy";
+    tag = "v${version}";
+    hash = "sha256-Asrgf4sTriEOv4Vovejshl5HXAYQEckxbHvZ7GmSQgg=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-    scikit-build-core
+  build-system = [
+    cmake
     nanobind
-    setuptools-scm
     ninja
-    cmake
+    numpy
+    scikit-build-core
+    setuptools
+    setuptools-scm
   ];
   dontUseCmakeConfigure = true;
 
-  propagatedBuildInputs = [
+  dependencies = [
     h5py
     matplotlib
     numpy
     pyyaml
     scipy
     spglib
+    symfc
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -59,11 +65,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "phonopy" ];
 
-  meta = with lib; {
+  meta = {
     description = "Modulefor phonon calculations at harmonic and quasi-harmonic levels";
     homepage = "https://phonopy.github.io/phonopy/";
-    changelog = "https://github.com/phonopy/phonopy/blob/v${version}/doc/changelog.md";
-    license = licenses.bsd0;
-    maintainers = with maintainers; [ psyanticy ];
+    changelog = "http://phonopy.github.io/phonopy/changelog.html";
+    license = lib.licenses.bsd0;
+    maintainers = with lib.maintainers; [ psyanticy ];
   };
 }
