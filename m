From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nbmake: 1.5.4 -> 1.5.5
Date: Mon, 23 Dec 2024 18:39:05 +0000
Message-ID: <367720.patch.ca32061f9434@nixpkgs.nixlore.dev>
In-Reply-To: <367720@nixpkgs.nixlore.dev>
References: <367720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367720/commits/ca32061f94342879ebdd59e54710aee7c48f9a1a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/treebeardtech/nbmake/compare/refs/tags/v1.5.4...v1.5.5

Changelog: https://github.com/treebeardtech/nbmake/releases/tag/v1.5.5
---
 .../python-modules/nbmake/default.nix         | 29 ++++++++-----------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/nbmake/default.nix b/pkgs/development/python-modules/nbmake/default.nix
index 46ffe613f695..42cd4fec4c5a 100644
--- a/pkgs/development/python-modules/nbmake/default.nix
+++ b/pkgs/development/python-modules/nbmake/default.nix
@@ -1,17 +1,18 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
-  poetry-core,
-  setuptools,
-  wheel,
+
+  # build-system
+  hatchling,
+
+  # dependencies
   ipykernel,
   nbclient,
   nbformat,
   pygments,
-  pytest,
-  pyyaml,
+
+  # tests
   pytest-xdist,
   pytestCheckHook,
   typing-extensions,
@@ -19,22 +20,18 @@
 
 buildPythonPackage rec {
   pname = "nbmake";
-  version = "1.5.4";
+  version = "1.5.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "treebeardtech";
     repo = "nbmake";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-OzjqpipFb5COhqc//Sg6OU65ShPrYe/KtxifToEXveg=";
+    tag = "v${version}";
+    hash = "sha256-Du2sxSl1a5ZVl7ueHWnkTTPtuMUlmALuOuSkoEFIQcE=";
   };
 
   build-system = [
-    poetry-core
-    setuptools
-    wheel
+    hatchling
   ];
 
   dependencies = [
@@ -42,8 +39,6 @@ buildPythonPackage rec {
     nbclient
     nbformat
     pygments
-    pytest
-    pyyaml
   ];
 
   pythonRelaxDeps = [ "nbclient" ];
@@ -69,7 +64,7 @@ buildPythonPackage rec {
   meta = {
     description = "Pytest plugin for testing notebooks";
     homepage = "https://github.com/treebeardtech/nbmake";
-    changelog = "https://github.com/treebeardtech/nbmake/releases/tag/v${version}";
+    changelog = "https://github.com/treebeardtech/nbmake/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
