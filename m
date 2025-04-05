From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pytado: 0.18.6 -> 0.19.2
Date: Sat, 05 Apr 2025 11:06:36 +0000
Message-ID: <396293.patch.fd165cd2c996@nixpkgs.nixlore.dev>
In-Reply-To: <396293@nixpkgs.nixlore.dev>
References: <396293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396293/commits/fd165cd2c996069f41fddcd038e37a8f3e6803d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wmalgadey/PyTado/compare/refs/tags/0.18.6...0.19.2

Changelog: https://github.com/wmalgadey/PyTado/releases/tag/0.19.2
---
 .../python-modules/python-tado/default.nix           | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-tado/default.nix b/pkgs/development/python-modules/python-tado/default.nix
index 09d6995bd9b1..a86650750b2c 100644
--- a/pkgs/development/python-modules/python-tado/default.nix
+++ b/pkgs/development/python-modules/python-tado/default.nix
@@ -2,18 +2,19 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  poetry-core,
   pytest-cov-stub,
   pytest-mock,
+  pytest-socket,
   pytestCheckHook,
   pythonOlder,
   requests,
   responses,
-  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "python-tado";
-  version = "0.18.6";
+  version = "0.19.2";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -22,16 +23,17 @@ buildPythonPackage rec {
     owner = "wmalgadey";
     repo = "PyTado";
     tag = version;
-    hash = "sha256-pDT159TY1PEG3TLoIaNy5VVpIklclgOvFy4W5HKy7uM=";
+    hash = "sha256-me62VPjKU+vh0vo4Fl86sEse1QZYD2zDpxchSiUcxTY=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ poetry-core ];
 
   dependencies = [ requests ];
 
   nativeCheckInputs = [
     pytest-cov-stub
     pytest-mock
+    pytest-socket
     pytestCheckHook
     responses
   ];
@@ -50,7 +52,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "PyTado" ];
 
   meta = with lib; {
-    description = "Python binding for Tado web API. Pythonize your central heating!";
+    description = "Python binding for Tado web API";
     homepage = "https://github.com/wmalgadey/PyTado";
     changelog = "https://github.com/wmalgadey/PyTado/releases/tag/${src.tag}";
     license = licenses.gpl3Plus;
