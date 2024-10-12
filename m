From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/58] python312Packages.hypothesis-auto: relax dependencies
Date: Sat, 12 Oct 2024 17:24:48 +0000
Message-ID: <348119.patch.74a74a5add45@nixpkgs.nixlore.dev>
In-Reply-To: <348119@nixpkgs.nixlore.dev>
References: <348119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348119/commits/74a74a5add455d129487f415bf656e33478f7702
X-GitHub-Login: thtrf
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
