From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.betamax-matchers: refactor
Date: Sun, 11 Aug 2024 16:08:47 +0000
Message-ID: <333938.patch.afff35d4250e@nixpkgs.nixlore.dev>
In-Reply-To: <333938@nixpkgs.nixlore.dev>
References: <333938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333938/commits/afff35d4250eac71e4f6133db194b6f179410ab2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enabel tests
- disable on unsupported Python releases
- add pythonImportsCheck
- add changelog to meta
---
 .../betamax-matchers/default.nix              | 30 ++++++++++++++-----
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/betamax-matchers/default.nix b/pkgs/development/python-modules/betamax-matchers/default.nix
index 210d463b2378..b1ac71b6cc21 100644
--- a/pkgs/development/python-modules/betamax-matchers/default.nix
+++ b/pkgs/development/python-modules/betamax-matchers/default.nix
@@ -1,29 +1,43 @@
 {
   lib,
-  buildPythonPackage,
-  fetchPypi,
   betamax,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pythonOlder,
   requests-toolbelt,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "betamax-matchers";
   version = "0.4.0";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "07qpwjyq2i2aqhz5iwghnj4pqr2ys5n45v1vmpcfx9r5mhwrsq43";
+  src = fetchFromGitHub {
+    owner = "betamaxpy";
+    repo = "betamax_matchers";
+    rev = "refs/tags/${version}";
+    hash = "sha256-BV9DOfZLDAZIr2E75l988QxFWWvazBL9VttxGFIez1M=";
   };
 
-  buildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     betamax
     requests-toolbelt
   ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "betamax_matchers" ];
+
   meta = with lib; {
+    description = "A group of experimental matchers for Betamax";
     homepage = "https://github.com/sigmavirus24/betamax_matchers";
-    description = "Group of experimental matchers for Betamax";
+    changelog = "https://github.com/betamaxpy/betamax_matchers/blob/${version}/HISTORY.rst";
     license = licenses.asl20;
     maintainers = with maintainers; [ pSub ];
   };
