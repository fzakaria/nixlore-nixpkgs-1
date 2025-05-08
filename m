From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rstcheck: cleanup dependencies, expose sphinx extra
Date: Thu, 08 May 2025 02:15:28 +0000
Message-ID: <405113.patch.839d9c797412@nixpkgs.nixlore.dev>
In-Reply-To: <405113@nixpkgs.nixlore.dev>
References: <405113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405113/commits/839d9c7974129098ec1bed1066e304b93dec2271
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rstcheck/default.nix        | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
index 96c5bcea3ecc..e188bd30c836 100644
--- a/pkgs/development/python-modules/rstcheck/default.nix
+++ b/pkgs/development/python-modules/rstcheck/default.nix
@@ -1,17 +1,14 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
-  docutils,
   fetchFromGitHub,
   setuptools,
   setuptools-scm,
-  pydantic,
   pytestCheckHook,
   pythonOlder,
   rstcheck-core,
+  sphinx,
   typer,
-  types-docutils,
 }:
 
 buildPythonPackage rec {
@@ -34,20 +31,15 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    docutils
     rstcheck-core
-    types-docutils
-    pydantic
     typer
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies = {
+    sphinx = [ sphinx ];
+  };
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Disabled until https://github.com/rstcheck/rstcheck-core/issues/19 is resolved.
-    "test_error_without_config_file_macos"
-    "test_file_1_is_bad_without_config_macos"
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "rstcheck" ];
 
