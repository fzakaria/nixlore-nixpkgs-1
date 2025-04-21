From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.quaternion: 2024.0.3 -> 2024.0.8
Date: Mon, 21 Apr 2025 17:26:29 +0000
Message-ID: <400573.patch.a7c2d9a5660d@nixpkgs.nixlore.dev>
In-Reply-To: <400573@nixpkgs.nixlore.dev>
References: <400573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400573/commits/a7c2d9a5660d9128700cf9bf146c1d3199f254f8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/moble/quaternion/compare/refs/tags/v2024.0.3...refs/tags/v2024.0.8
---
 .../python-modules/quaternion/default.nix     | 45 ++++++++++++++-----
 1 file changed, 33 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/quaternion/default.nix b/pkgs/development/python-modules/quaternion/default.nix
index 924b439047f5..eca00ec9788a 100644
--- a/pkgs/development/python-modules/quaternion/default.nix
+++ b/pkgs/development/python-modules/quaternion/default.nix
@@ -2,33 +2,54 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  oldest-supported-numpy,
+
+  # build-system
+  hatchling,
+  numpy,
+  setuptools,
+
+  # dependencies
   scipy,
-  numba,
+
+  # tests
+  pytest-cov-stub,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "quaternion";
-  version = "2024.0.3";
-  format = "pyproject";
+  version = "2024.0.8";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moble";
-    repo = pname;
+    repo = "quaternion";
     tag = "v${version}";
-    hash = "sha256-3UVqeiGcdsjQQpVRhcDBf1N0XJw+Xe/Pp+4lmGzl8ws=";
+    hash = "sha256-Le9i7oFPcBuZw/oNwCxz3svzKg9zREk4peIJadTiJ/M=";
   };
 
-  propagatedBuildInputs = [
-    oldest-supported-numpy
-    numba
+  build-system = [
+    hatchling
+    numpy
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
     scipy
   ];
 
-  meta = with lib; {
+  pythonImportsCheck = [ "quaternion" ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  meta = {
     description = "Package add built-in support for quaternions to numpy";
     homepage = "https://github.com/moble/quaternion";
-    license = licenses.mit;
-    maintainers = [ maintainers.ocfox ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ocfox ];
   };
 }
