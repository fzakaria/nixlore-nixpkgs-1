From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.qcodes-contrib-drivers: 0.22.0 -> 0.23.0
Date: Fri, 04 Apr 2025 08:34:15 +0000
Message-ID: <395964.patch.d3780887fa0c@nixpkgs.nixlore.dev>
In-Reply-To: <395964@nixpkgs.nixlore.dev>
References: <395964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395964/commits/d3780887fa0c2d81bd73ba5d055ecc41f5765085
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/QCoDeS/Qcodes_contrib_drivers/compare/refs/tags/v0.22.0...v0.23.0

Changelog: https://github.com/QCoDeS/Qcodes_contrib_drivers/releases/tag/v0.23.0
---
 .../qcodes-contrib-drivers/default.nix        | 44 +++++++++----------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
index 9f4bd2cf0de6..ef5048090a7a 100644
--- a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
+++ b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
@@ -1,65 +1,65 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
-  fetchpatch2,
+
+  # build-system
   setuptools,
   versioningit,
+
+  # dependencies
+  autobahn,
   cffi,
-  qcodes,
   packaging,
   pandas,
-  pytestCheckHook,
+  qcodes,
+  python-dotenv,
+
+  # tests
   pytest-mock,
+  pytestCheckHook,
   pyvisa-sim,
-  stdenv,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "qcodes-contrib-drivers";
-  version = "0.22.0";
+  version = "0.23.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "QCoDeS";
     repo = "Qcodes_contrib_drivers";
     tag = "v${version}";
-    sha256 = "sha256-/W5oC5iqYifMR3/s7aSQ2yTJNmkemkc0KVxIU0Es3zY=";
+    hash = "sha256-m2idBaQl2OVhrY5hcLTeXY6BycGf0ufa/ySgxaU2L/4=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "numpy-v2-compat.patch";
-      url = "https://github.com/QCoDeS/Qcodes_contrib_drivers/commit/fc792779dbc0b023bdccfe8877dac192d75a88db.patch?full_index=1";
-      hash = "sha256-G+/IVG9a4mOFudpqEpI+Q/+WwF6lm2nRKjODCdzWHe0=";
-    })
-  ];
-
   build-system = [
     setuptools
     versioningit
   ];
 
   dependencies = [
+    autobahn
     cffi
-    qcodes
     packaging
     pandas
+    qcodes
+    python-dotenv
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     pytest-mock
+    pytestCheckHook
     pyvisa-sim
+    writableTmpDirAsHomeHook
   ];
 
   pythonImportsCheck = [ "qcodes_contrib_drivers" ];
 
   disabledTests =
-    lib.optionals (stdenv.hostPlatform.isDarwin) [
+    lib.optionals stdenv.hostPlatform.isDarwin [
       # At index 13 diff: 'sour6:volt 0.29000000000000004' != 'sour6:volt 0.29'
       "test_stability_diagram_external"
     ]
@@ -68,10 +68,6 @@ buildPythonPackage rec {
       "test_stability_diagram_external"
     ];
 
-  postInstall = ''
-    export HOME="$TMPDIR"
-  '';
-
   meta = {
     description = "User contributed drivers for QCoDeS";
     homepage = "https://github.com/QCoDeS/Qcodes_contrib_drivers";
