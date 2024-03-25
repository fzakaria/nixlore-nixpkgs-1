From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] Avoid top-level `with ...;` in pkgs/development/tools/check-jsonschema/default.nix
Date: Mon, 25 Mar 2024 21:35:12 +0000
Message-ID: <299022.patch.0daba0f365be@nixpkgs.nixlore.dev>
In-Reply-To: <299022@nixpkgs.nixlore.dev>
References: <299022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299022/commits/0daba0f365beab57e64d8f4e118f0d3c20e12df7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/check-jsonschema/default.nix        | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/check-jsonschema/default.nix b/pkgs/development/tools/check-jsonschema/default.nix
index 06a0abbf5562..54c75aa6174e 100644
--- a/pkgs/development/tools/check-jsonschema/default.nix
+++ b/pkgs/development/tools/check-jsonschema/default.nix
@@ -1,6 +1,22 @@
 { lib, fetchFromGitHub, python3 }:
 
-with python3.pkgs;
+let
+  inherit (lib) licenses maintainers;
+
+  inherit (python3.pkgs)
+    buildPythonApplication
+    click
+    jsonschema
+    pytestCheckHook
+    pytest-xdist
+    pythonOlder
+    regress
+    requests
+    responses
+    ruamel-yaml
+    setuptools
+    ;
+in
 
 buildPythonApplication rec {
   pname = "check-jsonschema";
@@ -39,7 +55,7 @@ buildPythonApplication rec {
     "test_schemaloader_yaml_data"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "A jsonschema CLI and pre-commit hook";
     mainProgram = "check-jsonschema";
     homepage = "https://github.com/python-jsonschema/check-jsonschema";
