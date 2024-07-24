From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] python312Packages.pydantic-yaml: 0.11.2 -> 1.3.0
Date: Wed, 24 Jul 2024 14:33:52 +0000
Message-ID: <329667.patch.730a854f9c98@nixpkgs.nixlore.dev>
In-Reply-To: <329667@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667/commits/730a854f9c98d83b9de1d6eec01aa319cf082a60
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NowanIlfideme/pydantic-yaml/compare/refs/tags/v0.11.2...v1.3.0

Changelog: https://github.com/NowanIlfideme/pydantic-yaml/releases/tag/v1.3.0
---
 .../python-modules/pydantic-yaml/default.nix  | 25 ++++++-------------
 1 file changed, 8 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-yaml/default.nix b/pkgs/development/python-modules/pydantic-yaml/default.nix
index 737cbb683474..50f14837476a 100644
--- a/pkgs/development/python-modules/pydantic-yaml/default.nix
+++ b/pkgs/development/python-modules/pydantic-yaml/default.nix
@@ -2,13 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  deprecated,
   importlib-metadata,
-  pydantic_1,
+  pydantic,
   ruamel-yaml,
-  semver,
-  types-deprecated,
-  setuptools,
+  typing-extensions,
   setuptools-scm,
   pytest-mock,
   pytestCheckHook,
@@ -16,8 +13,7 @@
 
 buildPythonPackage rec {
   pname = "pydantic-yaml";
-  # nixpkgs-update: no auto update
-  version = "0.11.2";
+  version = "1.3.0";
 
   pyproject = true;
 
@@ -25,7 +21,7 @@ buildPythonPackage rec {
     owner = "NowanIlfideme";
     repo = "pydantic-yaml";
     rev = "refs/tags/v${version}";
-    hash = "sha256-AeUyVav0/k4Fz69Qizn4hcJKoi/CDR9eUan/nJhWsDY=";
+    hash = "sha256-Kv1nLR91iwShmCgduXA07+a+2EP1nnvaC7fBAn/ufEM=";
   };
 
   postPatch = ''
@@ -33,18 +29,13 @@ buildPythonPackage rec {
       --replace-fail "0.0.0" "${version}"
   '';
 
-  nativeBuildInputs = [
-    setuptools
-    setuptools-scm
-  ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
-    deprecated
+  dependencies = [
     importlib-metadata
-    pydantic_1
+    pydantic
     ruamel-yaml
-    semver
-    types-deprecated
+    typing-extensions
   ];
 
   pythonImportsCheck = [ "pydantic_yaml" ];
