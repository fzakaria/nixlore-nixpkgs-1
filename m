From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.betamax: refactor
Date: Fri, 03 May 2024 08:12:55 +0000
Message-ID: <308743.patch.f40bae5131c0@nixpkgs.nixlore.dev>
In-Reply-To: <308743@nixpkgs.nixlore.dev>
References: <308743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308743/commits/f40bae5131c04ddc2b33b4ee3c66e1795373ef7d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
- add pythonImportsCheck
- enable tests
---
 .../python-modules/betamax/default.nix        | 30 +++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/betamax/default.nix b/pkgs/development/python-modules/betamax/default.nix
index dab6fcd1d4f2..a65c4d330715 100644
--- a/pkgs/development/python-modules/betamax/default.nix
+++ b/pkgs/development/python-modules/betamax/default.nix
@@ -2,26 +2,46 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pytestCheckHook,
+  pythonOlder,
   requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "betamax";
   version = "0.9.0";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-gjFuFnm8aHnjyDMY0Ba1S3ySJf8IxEYt5IE+IgONX5Q=";
   };
 
-  propagatedBuildInputs = [ requests ];
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "betamax" ];
 
-  doCheck = false;
+  disabledTestPaths = [
+    # Tests require network access
+    "tests/integration/test_hooks.py"
+    "tests/integration/test_placeholders.py"
+    "tests/integration/test_record_modes.py"
+    "tests/integration/test_unicode.py"
+    "tests/regression/test_gzip_compression.py"
+    "tests/regression/test_requests_2_11_body_matcher.py"
+  ];
 
   meta = with lib; {
-    homepage = "https://betamax.readthedocs.org/en/latest/";
-    description = "VCR imitation for requests";
+    description = "A VCR imitation for requests";
+    homepage = "https://betamax.readthedocs.org/";
+    changelog = "https://github.com/betamaxpy/betamax/blob/${version}/HISTORY.rst";
     license = licenses.asl20;
     maintainers = with maintainers; [ pSub ];
   };
