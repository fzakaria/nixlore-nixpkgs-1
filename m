From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mwxml: 0.3.5 -> 0.3.6
Date: Tue, 11 Mar 2025 09:40:13 +0000
Message-ID: <388938.patch.9f3487c87cbb@nixpkgs.nixlore.dev>
In-Reply-To: <388938@nixpkgs.nixlore.dev>
References: <388938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388938/commits/9f3487c87cbbd1af928fe4371089bfd71f71824c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mwxml/default.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mwxml/default.nix b/pkgs/development/python-modules/mwxml/default.nix
index 1e0da024fd61..e48f938344d6 100644
--- a/pkgs/development/python-modules/mwxml/default.nix
+++ b/pkgs/development/python-modules/mwxml/default.nix
@@ -3,21 +3,27 @@
   stdenv,
   buildPythonPackage,
   fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   jsonschema,
   mwcli,
   mwtypes,
+
+  # tests
   pytestCheckHook,
-  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "mwxml";
-  version = "0.3.5";
+  version = "0.3.6";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-K/5c6BfX2Jo/jcKhCa3hCQ8PtWzqSFZ8xFqe1R/CSEs=";
+    hash = "sha256-WlMYHTAhUq0D7FE/8Yaongx+H8xQx4MwRSoIcsqmOTU=";
   };
 
   build-system = [ setuptools ];
@@ -28,10 +34,10 @@ buildPythonPackage rec {
     mwtypes
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
   pythonImportsCheck = [ "mwxml" ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # AttributeError: Can't get local object 'map.<locals>.process_path'
     "test_complex_error_handler"
