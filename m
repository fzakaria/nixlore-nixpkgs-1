From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python313Packages.thefuzz: refactor
Date: Thu, 20 Mar 2025 15:25:22 +0000
Message-ID: <391588.patch.41bf52b63c34@nixpkgs.nixlore.dev>
In-Reply-To: <391588@nixpkgs.nixlore.dev>
References: <391588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391588/commits/41bf52b63c34d074c4b398ca3567051cac01b811
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/thefuzz/default.nix         | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/thefuzz/default.nix b/pkgs/development/python-modules/thefuzz/default.nix
index d307d5912b03..2f4613da9e00 100644
--- a/pkgs/development/python-modules/thefuzz/default.nix
+++ b/pkgs/development/python-modules/thefuzz/default.nix
@@ -6,12 +6,13 @@
   pytestCheckHook,
   hypothesis,
   levenshtein,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "thefuzz";
   version = "0.22.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -20,20 +21,27 @@ buildPythonPackage rec {
     hash = "sha256-cTgDmn7PVA2jI3kthZLvmQKx1563jBR9TyBmTeefNoA=";
   };
 
-  propagatedBuildInputs = [ levenshtein ];
-
   # Skip linting
   postPatch = ''
-    substituteInPlace test_thefuzz.py --replace "import pycodestyle" ""
+    substituteInPlace test_thefuzz.py \
+      --replace-fail "import pycodestyle" ""
   '';
 
-  pythonImportsCheck = [ "thefuzz" ];
+  build-system = [ setuptools ];
+
+  dependencies = [ levenshtein ];
 
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
   ];
 
+  optional-dependencies = {
+    speedup = [ ];
+  };
+
+  pythonImportsCheck = [ "thefuzz" ];
+
   disabledTests = [
     # Skip linting
     "test_pep8_conformance"
