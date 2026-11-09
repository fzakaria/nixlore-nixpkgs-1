From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.cadwyn: 7.3.0 -> 8.2.0
Date: Mon, 09 Nov 2026 22:47:45 +0000
Message-ID: <585749.patch.2f9c335f44e5@nixpkgs.nixlore.dev>
In-Reply-To: <585749@nixpkgs.nixlore.dev>
References: <585749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585749/commits/2f9c335f44e5bc0c1b95d802e860066ade4f96d8
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 .../python-modules/cadwyn/default.nix         | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cadwyn/default.nix b/pkgs/development/python-modules/cadwyn/default.nix
index 8411e8cc3b47..6a1a0d023c74 100644
--- a/pkgs/development/python-modules/cadwyn/default.nix
+++ b/pkgs/development/python-modules/cadwyn/default.nix
@@ -6,7 +6,6 @@
   pytestCheckHook,
   # runtime dependencies
   fastapi,
-  issubclass,
   jinja2,
   pydantic,
   starlette,
@@ -14,11 +13,14 @@
   typing-inspection,
   # test dependencies
   dirty-equals,
+  fastapi-pagination,
   httpx,
   inline-snapshot,
   pydantic-settings,
   pytest-fixture-classes,
   python-multipart,
+  sqlalchemy,
+  sqlmodel,
   svcs,
   typer,
   uvicorn,
@@ -27,21 +29,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cadwyn";
-  version = "7.3.0";
+  version = "8.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zmievsa";
     repo = "cadwyn";
     tag = finalAttrs.version;
-    hash = "sha256-Ilk+iTvgb/gCn6BOLwbD5YY1FStkQckEz62iyQcM5aw=";
+    hash = "sha256-DPUDgrM4OPv3XU/EJynxP7P1M3M7R+2loVBUlEzQI+A=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
     fastapi
-    issubclass
     jinja2
     pydantic
     starlette
@@ -53,17 +54,27 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     dirty-equals
+    fastapi-pagination
     httpx
     inline-snapshot
     pydantic-settings
     pytest-fixture-classes
     pytestCheckHook
     python-multipart
+    sqlalchemy
+    sqlmodel
     svcs
     typer
     uvicorn
   ];
 
+  disabledTests = [
+    # Tries to find cadwyn executable in sys.executable.parent which does not exist during checkPhase
+    "test__cadwyn_console_script__run_from_directory_with_user_modules__should_import_them_from_that_directory"
+    "test__render_module__from_app_directory__should_print_module_schemas_in_that_version"
+    "test__render_model__from_app_directory__should_print_schema_in_that_version"
+  ];
+
   meta = {
     description = "Production-ready community-driven modern Stripe-like API versioning in FastAPI";
     homepage = "https://github.com/zmievsa/cadwyn";
