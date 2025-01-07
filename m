From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.dominate: disable failing tests on Python 3.13
Date: Tue, 07 Jan 2025 08:01:37 +0000
Message-ID: <371716.patch.b7f6784d7caa@nixpkgs.nixlore.dev>
In-Reply-To: <371716@nixpkgs.nixlore.dev>
References: <371716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371716/commits/b7f6784d7caa111a69550457fb2d74c9817dea2b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dominate/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/dominate/default.nix b/pkgs/development/python-modules/dominate/default.nix
index ddb1af0b3071..e2bc2e06b6e8 100644
--- a/pkgs/development/python-modules/dominate/default.nix
+++ b/pkgs/development/python-modules/dominate/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   setuptools,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
 }:
 
@@ -25,6 +26,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dominate" ];
 
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.13") [
+    # Tests are failing, https://github.com/Knio/dominate/issues/213
+    "tests/test_svg.py"
+  ];
+
   meta = with lib; {
     description = "Library for creating and manipulating HTML documents using an elegant DOM API";
     homepage = "https://github.com/Knio/dominate/";
