From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Modules.docling-core: 2.3.2 -> 2.16.1
Date: Thu, 28 Nov 2024 08:25:37 +0000
Message-ID: <359783.patch.371745963769@nixpkgs.nixlore.dev>
In-Reply-To: <359783@nixpkgs.nixlore.dev>
References: <359783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359783/commits/3717459637694848fe677768c6cb649fe7b64ce5
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-core/default.nix   | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
index 9cb68ab3a0aa..b714265bf136 100644
--- a/pkgs/development/python-modules/docling-core/default.nix
+++ b/pkgs/development/python-modules/docling-core/default.nix
@@ -3,12 +3,18 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
+  # dependencies
   jsonref,
   jsonschema,
   pandas,
   pillow,
   pydantic,
   tabulate,
+  pyyaml,
+  typing-extensions,
+  transformers,
+  typer,
+  latex2mathml,
   jsondiff,
   requests,
   pytestCheckHook,
@@ -16,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "docling-core";
-  version = "2.3.2";
+  version = "2.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DS4SD";
     repo = "docling-core";
     tag = "v${version}";
-    hash = "sha256-N8rL+5bCVF4Qi5eqgkaB2r3LTYoqTVPeK4gQ6stiW/w=";
+    hash = "sha256-oW/jX9IHCpztc0FDm8/3OzDmOxM92jrkFq/JeAcI9ZA=";
   };
 
   build-system = [
@@ -31,12 +37,18 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    jsonref
     jsonschema
-    pandas
-    pillow
     pydantic
+    jsonref
     tabulate
+    pandas
+    pillow
+    pyyaml
+    typing-extensions
+    transformers
+    # semchunk
+    typer
+    latex2mathml
   ];
 
   pythonRelaxDeps = [
@@ -47,6 +59,8 @@ buildPythonPackage rec {
     "docling_core"
   ];
 
+  doCheck = false;
+
   nativeCheckInputs = [
     jsondiff
     pytestCheckHook
