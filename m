From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.biopandas: 0.4.1 -> 0.5.0
Date: Tue, 21 May 2024 00:31:01 +0000
Message-ID: <313266.patch.d487914932a9@nixpkgs.nixlore.dev>
In-Reply-To: <313266@nixpkgs.nixlore.dev>
References: <313266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313266/commits/d487914932a906c67481cbb9c83f16122eed146e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/BioPandas/biopandas/compare/refs/tags/v0.4.1...v0.5.0

Changelog:
https://github.com/BioPandas/biopandas/releases/tag/refs/tags/v0.5.0
---
 .../python-modules/biopandas/default.nix      | 34 ++++++++++++-------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/biopandas/default.nix b/pkgs/development/python-modules/biopandas/default.nix
index a828d92c19c3..b947164f1d88 100644
--- a/pkgs/development/python-modules/biopandas/default.nix
+++ b/pkgs/development/python-modules/biopandas/default.nix
@@ -2,46 +2,54 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   looseversion,
   mmtf-python,
-  nose,
   numpy,
   pandas,
+  pynose,
+  pytestCheckHook,
   pythonRelaxDepsHook,
 }:
 
 buildPythonPackage rec {
   pname = "biopandas";
-  version = "0.4.1";
-  format = "setuptools";
+  version = "0.5.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BioPandas";
     repo = "biopandas";
     rev = "refs/tags/v${version}";
-    hash = "sha256-PRdemBo+bB2xJWmF2NylFTfNwEEo67i6XSaeDAFmQ/c=";
+    hash = "sha256-1c78baBBsDyvAWrNx5mZI/Q75wyXv0DAwAdWm3EwX/I=";
   };
 
   nativeBuildInputs = [ pythonRelaxDepsHook ];
 
   pythonRelaxDeps = [ "looseversion" ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     numpy
     pandas
     mmtf-python
     looseversion
   ];
 
-  nativeCheckInputs = [ nose ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    nosetests
+  nativeCheckInputs = [
+    pynose
+    pytestCheckHook
+  ];
 
-    runHook postCheck
-  '';
+  disabledTests = [
+    # require network access
+    "test_mmcif_pdb_conversion"
+    "test_fetch_pdb"
+    "test_write_mmtf_bp"
+    "test_write_mmtf"
+    "test_b_factor_shift"
+  ];
 
   pythonImportsCheck = [ "biopandas" ];
 
