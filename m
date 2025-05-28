From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.cwl-utils: 0.37 -> 0.38
Date: Wed, 28 May 2025 21:44:40 +0000
Message-ID: <411906.patch.9b8ffcdef02e@nixpkgs.nixlore.dev>
In-Reply-To: <411906@nixpkgs.nixlore.dev>
References: <411906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411906/commits/9b8ffcdef02e179fc5037f2051e8e786235a82bd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/common-workflow-language/cwl-utils/releases/tag/v0.38
---
 .../python-modules/cwl-utils/default.nix            | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cwl-utils/default.nix b/pkgs/development/python-modules/cwl-utils/default.nix
index 7fe9475b469e..2bb0a6444896 100644
--- a/pkgs/development/python-modules/cwl-utils/default.nix
+++ b/pkgs/development/python-modules/cwl-utils/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "cwl-utils";
-  version = "0.37";
+  version = "0.38";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "common-workflow-language";
     repo = "cwl-utils";
     tag = "v${version}";
-    hash = "sha256-OD8Nz8SIqB0Ie3S5663sQg3GjlCkC+qBvOXM9HZNuQU=";
+    hash = "sha256-goeMlyHYiS4JLOVBFjcLSzdYrdoIZ904hJHFPGZyxKo=";
   };
 
   build-system = [ setuptools ];
@@ -65,6 +65,15 @@ buildPythonPackage rec {
     "test_cwl_inputs_to_jsonschema"
   ];
 
+  disabledTestPaths = [
+    # Tests require podman
+    "tests/test_docker_extract.py"
+    # Tests requires singularity
+    "tests/test_js_sandbox.py"
+    # Circular dependencies
+    "tests/test_graph_split.py"
+  ];
+
   meta = with lib; {
     description = "Utilities for CWL";
     homepage = "https://github.com/common-workflow-language/cwl-utils";
