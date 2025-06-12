From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyyaml-ft: 7.0.1 -> 8.0.0
Date: Thu, 12 Jun 2025 18:54:40 +0000
Message-ID: <416218.patch.0ccb0d6d3307@nixpkgs.nixlore.dev>
In-Reply-To: <416218@nixpkgs.nixlore.dev>
References: <416218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416218/commits/0ccb0d6d3307ab35c0848a5998ceb138cf008b72
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Quansight-Labs/pyyaml-ft/compare/refs/tags/v7.0.1...refs/tags/v8.0.0

Changelog: https://github.com/Quansight-Labs/pyyaml-ft/blob/v8.0.0/CHANGES
---
 pkgs/development/python-modules/pyyaml-ft/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyyaml-ft/default.nix b/pkgs/development/python-modules/pyyaml-ft/default.nix
index 433f95f4db6e..65061acf48ec 100644
--- a/pkgs/development/python-modules/pyyaml-ft/default.nix
+++ b/pkgs/development/python-modules/pyyaml-ft/default.nix
@@ -1,6 +1,6 @@
 {
   buildPythonPackage,
-  cython,
+  cython_3_1,
   fetchFromGitHub,
   lib,
   libyaml,
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pyyaml-ft";
-  version = "7.0.1";
+  version = "8.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -20,17 +20,17 @@ buildPythonPackage rec {
     owner = "Quansight-Labs";
     repo = "pyyaml-ft";
     tag = "v${version}";
-    hash = "sha256-hmHozVmqQuS+NqRN2SSEqNCemyKcBM19elhka4GykE0=";
+    hash = "sha256-GiXYpcAccKgROw144eOPY0gS0xW+3K/jRUl+JnBEaO8=";
   };
 
   build-system = [
-    cython
+    cython_3_1
     setuptools
   ];
 
   buildInputs = [ libyaml ];
 
-  pythonImportsCheck = [ "yaml" ];
+  pythonImportsCheck = [ "yaml_ft" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
