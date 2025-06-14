From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-nextbusnext: 2.2.0 -> 2.3.0
Date: Sat, 14 Jun 2025 02:58:56 +0000
Message-ID: <416578.patch.f849fbac81f6@nixpkgs.nixlore.dev>
In-Reply-To: <416578@nixpkgs.nixlore.dev>
References: <416578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416578/commits/f849fbac81f6c2f245c52af20c92c0307f0ff0ee
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ViViDboarder/py_nextbus/compare/refs/tags/v2.2.0...refs/tags/v2.3.0

Changelog: https://github.com/ViViDboarder/py_nextbusnext/releases/tag/v2.3.0
---
 .../python-modules/py-nextbusnext/default.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/py-nextbusnext/default.nix b/pkgs/development/python-modules/py-nextbusnext/default.nix
index f5a792367aa3..145062b09ff4 100644
--- a/pkgs/development/python-modules/py-nextbusnext/default.nix
+++ b/pkgs/development/python-modules/py-nextbusnext/default.nix
@@ -2,23 +2,21 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  pytestCheckHook,
   requests,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "py-nextbusnext";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "ViViDboarder";
     repo = "py_nextbus";
     tag = "v${version}";
-    hash = "sha256-UA5/OjmgWU9vd9NGjH2qUUELsOpFayEVaO7hB91yQ74=";
+    hash = "sha256-zTOP2wj1ZseXYbWGNgehIkgZQkV4u74yjI0mhn35e4E=";
   };
 
   build-system = [ setuptools ];
@@ -27,10 +25,17 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "py_nextbus" ];
 
-  # upstream has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # tests access the internet
+    "acceptance/client_test.py"
+  ];
 
   meta = with lib; {
+    changelog = "https://github.com/ViViDboarder/py_nextbusnext/releases/tag/${src.tag}";
     description = "Minimalistic Python client for the NextBus public API";
     homepage = "https://github.com/ViViDboarder/py_nextbus";
     license = licenses.mit;
