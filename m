From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.hypothesis-auto: relax dependencies
Date: Sat, 12 Oct 2024 09:38:34 +0000
Message-ID: <348060.patch.d9984214d81e@nixpkgs.nixlore.dev>
In-Reply-To: <348060@nixpkgs.nixlore.dev>
References: <348060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348060/commits/d9984214d81e7b535f2240147d1f41404c2b5c75
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hypothesis-auto/default.nix   | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesis-auto/default.nix b/pkgs/development/python-modules/hypothesis-auto/default.nix
index eca2ca101457..7dcaf5cd0578 100644
--- a/pkgs/development/python-modules/hypothesis-auto/default.nix
+++ b/pkgs/development/python-modules/hypothesis-auto/default.nix
@@ -5,7 +5,6 @@
   hypothesis,
   poetry-core,
   pydantic,
-  pytest,
   pytestCheckHook,
   pythonOlder,
 }:
@@ -13,7 +12,7 @@
 buildPythonPackage rec {
   pname = "hypothesis-auto";
   version = "1.1.5";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
@@ -23,12 +22,16 @@ buildPythonPackage rec {
     hash = "sha256-U0vcOB9jXmUV5v2IwybVu2arY1FpPnKkP7m2kbD1kRw=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  pythonRelaxDeps = [
+    "hypothesis"
+    "pydantic"
+  ];
 
-  propagatedBuildInputs = [
-    pydantic
+  build-system = [ poetry-core ];
+
+  dependencies = [
     hypothesis
-    pytest
+    pydantic
   ];
 
   pythonImportsCheck = [ "hypothesis_auto" ];
@@ -38,6 +41,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Enables fully automatic tests for type annotated functions";
     homepage = "https://github.com/timothycrosley/hypothesis-auto/";
+    changelog = "https://github.com/timothycrosley/hypothesis-auto/blob/master/CHANGELOG.md";
     license = licenses.mit;
     maintainers = [ ];
   };
