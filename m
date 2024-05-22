From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.pytest-examples: refactor
Date: Wed, 22 May 2024 11:07:31 +0000
Message-ID: <313645.patch.b6c6f8c7f25a@nixpkgs.nixlore.dev>
In-Reply-To: <313645@nixpkgs.nixlore.dev>
References: <313645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313645/commits/b6c6f8c7f25a02d704455d9037c63a263b2e3673
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-examples/default.nix         | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
index 03df14e8c7b9..e757cc12f8b2 100644
--- a/pkgs/development/python-modules/pytest-examples/default.nix
+++ b/pkgs/development/python-modules/pytest-examples/default.nix
@@ -14,7 +14,7 @@
 buildPythonPackage rec {
   pname = "pytest-examples";
   version = "0.0.10";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -26,6 +26,7 @@ buildPythonPackage rec {
   };
 
   patches = [
+    # Fix deprecation warnings in Python 3.12, https://github.com/pydantic/pytest-examples/pull/22
     (fetchpatch {
       url = "https://github.com/pydantic/pytest-examples/commit/551ba911713c2859caabc91b664723dd6bc800c5.patch";
       hash = "sha256-Y3OU4fNyLADhBQGwX2jY0gagVV2q2dcn3kJRLUyCtZI=";
@@ -46,8 +47,11 @@ buildPythonPackage rec {
     "ruff"
   ];
 
-  nativeBuildInputs = [
+  build-system = [
     hatchling
+  ];
+
+  nativeBuildInputs = [
     pythonRelaxDepsHook
   ];
 
@@ -55,7 +59,7 @@ buildPythonPackage rec {
     pytest
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     black
   ];
 
