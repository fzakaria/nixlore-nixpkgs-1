From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pysmi: refactor
Date: Sat, 07 Sep 2024 16:46:50 +0000
Message-ID: <340338.patch.e51a1871e3ae@nixpkgs.nixlore.dev>
In-Reply-To: <340338@nixpkgs.nixlore.dev>
References: <340338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340338/commits/e51a1871e3ae178df0a269c22faf60f2028f7195
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysmi/default.nix          | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pysmi/default.nix b/pkgs/development/python-modules/pysmi/default.nix
index 4d516cf6458d..69aac0ffc10f 100644
--- a/pkgs/development/python-modules/pysmi/default.nix
+++ b/pkgs/development/python-modules/pysmi/default.nix
@@ -2,19 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-
-  # build-system
-  poetry-core,
-
-  # dependencies
-  ply,
   jinja2,
-  requests,
-
-  # tests
+  ply,
+  poetry-core,
   pysmi,
   pysnmp,
   pytestCheckHook,
+  pythonOlder,
+  requests,
 }:
 
 buildPythonPackage rec {
@@ -22,6 +17,8 @@ buildPythonPackage rec {
   pname = "pysmi";
   pyproject = true;
 
+  disabled = pythonOlder "3.8";
+
   src = fetchFromGitHub {
     owner = "lextudio";
     repo = "pysmi";
@@ -37,14 +34,14 @@ buildPythonPackage rec {
     requests
   ];
 
-  # Tests require pysnmp, which in turn requires pysmi => infinite recursion
-  doCheck = false;
-
   nativeCheckInputs = [
     pysnmp
     pytestCheckHook
   ];
 
+  # Tests require pysnmp, which in turn requires pysmi => infinite recursion
+  doCheck = false;
+
   pythonImportsCheck = [ "pysmi" ];
 
   passthru.tests.pytest = pysmi.overridePythonAttrs { doCheck = true; };
