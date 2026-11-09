From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.cadwyn: 8.2.0 -> 9.1.0
Date: Mon, 09 Nov 2026 22:47:52 +0000
Message-ID: <585749.patch.e756dd22df3f@nixpkgs.nixlore.dev>
In-Reply-To: <585749@nixpkgs.nixlore.dev>
References: <585749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585749/commits/e756dd22df3f468a17a382611a0cee4b3154453f
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zmievsa/cadwyn/releases/tag/9.1.0

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)
---
 .../python-modules/cadwyn/default.nix         | 29 ++++++++++++-------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/cadwyn/default.nix b/pkgs/development/python-modules/cadwyn/default.nix
index 6a1a0d023c74..0a983cec6d6b 100644
--- a/pkgs/development/python-modules/cadwyn/default.nix
+++ b/pkgs/development/python-modules/cadwyn/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
   hatchling,
   pytestCheckHook,
   # runtime dependencies
+  cadwyn-core,
   fastapi,
   jinja2,
   pydantic,
@@ -16,6 +16,7 @@
   fastapi-pagination,
   httpx,
   inline-snapshot,
+  packaging,
   pydantic-settings,
   pytest-fixture-classes,
   python-multipart,
@@ -24,24 +25,17 @@
   svcs,
   typer,
   uvicorn,
-  pythonAtLeast,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "cadwyn";
-  version = "8.2.0";
   pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "zmievsa";
-    repo = "cadwyn";
-    tag = finalAttrs.version;
-    hash = "sha256-DPUDgrM4OPv3XU/EJynxP7P1M3M7R+2loVBUlEzQI+A=";
-  };
+  inherit (cadwyn-core) version src;
 
   build-system = [ hatchling ];
 
   dependencies = [
+    cadwyn-core
     fastapi
     jinja2
     pydantic
@@ -57,6 +51,7 @@ buildPythonPackage (finalAttrs: {
     fastapi-pagination
     httpx
     inline-snapshot
+    packaging
     pydantic-settings
     pytest-fixture-classes
     pytestCheckHook
@@ -73,6 +68,20 @@ buildPythonPackage (finalAttrs: {
     "test__cadwyn_console_script__run_from_directory_with_user_modules__should_import_them_from_that_directory"
     "test__render_module__from_app_directory__should_print_module_schemas_in_that_version"
     "test__render_model__from_app_directory__should_print_schema_in_that_version"
+
+    # These tests spawn a subprocess and hide installed packages by checking
+    # sysconfig.get_path("purelib"), which does not work when each dependency
+    # lives in its own Nix store path.
+    "test__import__without_fastapi_and_its_dependencies__should_succeed"
+    "test__generate_versioned_models__without_fastapi_and_its_dependencies__should_generate_the_models"
+    "test__migrate_request__without_fastapi_and_its_dependencies__should_migrate_the_request_without_headers"
+    "test__migrate_response__without_fastapi_and_its_dependencies__should_migrate_the_response_without_headers"
+    "test__migrate_request_and_response__with_headers_without_starlette__should_raise_cadwyn_error"
+    "test__migrations__that_use_headers_without_starlette__should_raise_cadwyn_error"
+    "test__migrations__that_copy_the_request_without_starlette__should_work"
+
+    # Deferred generic models keep a mock serializer with pydantic 2.13.4
+    "test__generate_versioned_models__bare_generic_whose_nested_models_share_a_qualname__should_validate_old_model"
   ];
 
   meta = {
