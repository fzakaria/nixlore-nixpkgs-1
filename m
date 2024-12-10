From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.yte: 1.5.4 -> 1.5.5
Date: Tue, 10 Dec 2024 12:21:52 +0000
Message-ID: <363891.patch.a89ad69cd90c@nixpkgs.nixlore.dev>
In-Reply-To: <363891@nixpkgs.nixlore.dev>
References: <363891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363891/commits/a89ad69cd90cf6ba863670bc1b73f36796fdf3f2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/koesterlab/yte/compare/refs/tags/v1.5.4...v1.5.5

Changelog: https://github.com/yte-template-engine/yte/blob/v1.5.5/CHANGELOG.md
---
 .../development/python-modules/yte/default.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/yte/default.nix b/pkgs/development/python-modules/yte/default.nix
index a269cdd69176..3afdf2d243c5 100644
--- a/pkgs/development/python-modules/yte/default.nix
+++ b/pkgs/development/python-modules/yte/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   dpath,
   fetchFromGitHub,
+  numpy,
   plac,
   poetry-core,
   pytestCheckHook,
@@ -12,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "yte";
-  version = "1.5.4";
+  version = "1.5.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,18 +22,21 @@ buildPythonPackage rec {
     owner = "koesterlab";
     repo = "yte";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Rm3EKxRZCdYErkyWK9+fF2W7C+v5/MXD/LkehmB6UNQ=";
+    hash = "sha256-vHrYWdyWBqonCBWg1X+lTVlOHS30/yYqZ9sVK3/2n5o=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     dpath
     plac
     pyyaml
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    numpy
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "yte" ];
 
@@ -45,10 +49,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "YAML template engine with Python expressions";
-    mainProgram = "yte";
     homepage = "https://github.com/koesterlab/yte";
     changelog = "https://github.com/yte-template-engine/yte/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "yte";
   };
 }
