From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.connexion: fix build
Date: Mon, 18 Nov 2024 06:41:26 +0000
Message-ID: <356884.patch.c16019e54dd3@nixpkgs.nixlore.dev>
In-Reply-To: <356884@nixpkgs.nixlore.dev>
References: <356884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356884/commits/c16019e54dd3f239d18845f3efb14352966bb857
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e8f8fd16e9849b0e2c60b5d8d83c645046dab17e)
---
 .../connexion/0001-Part-of-1992.patch         | 25 +++++++++++
 .../python-modules/connexion/default.nix      | 43 ++++++++++++-------
 2 files changed, 52 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/python-modules/connexion/0001-Part-of-1992.patch

diff --git a/pkgs/development/python-modules/connexion/0001-Part-of-1992.patch b/pkgs/development/python-modules/connexion/0001-Part-of-1992.patch
new file mode 100644
index 000000000000..2f1386314cdf
--- /dev/null
+++ b/pkgs/development/python-modules/connexion/0001-Part-of-1992.patch
@@ -0,0 +1,25 @@
+From 10c3d787cc9c7fb31c6cc7074e9ce00dfeb6bb85 Mon Sep 17 00:00:00 2001
+From: wxt <3264117476@qq.com>
+Date: Thu, 14 Nov 2024 16:16:17 +0800
+Subject: [PATCH] Part of 1992
+
+---
+ tests/decorators/test_validation.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/tests/decorators/test_validation.py b/tests/decorators/test_validation.py
+index bece403..d7e0984 100644
+--- a/tests/decorators/test_validation.py
++++ b/tests/decorators/test_validation.py
+@@ -78,7 +78,7 @@ def test_invalid_type(monkeypatch):
+     logger = MagicMock()
+     monkeypatch.setattr("connexion.validators.parameter.logger", logger)
+     result = ParameterValidator.validate_parameter(
+-        "formdata", 20, {"type": "string", "name": "foo"}
++        "formdata", 20, {"name": "foo", "type": "string"}
+     )
+     expected_result = """20 is not of type 'string'
+ 
+-- 
+2.47.0
+
diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
index bd19ae31caa2..b56c8acb2258 100644
--- a/pkgs/development/python-modules/connexion/default.nix
+++ b/pkgs/development/python-modules/connexion/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildPythonPackage,
   pythonOlder,
@@ -46,6 +47,11 @@ buildPythonPackage rec {
     hash = "sha256-rngQDU9kXw/Z+Al0SCVnWN8xnphueTtZ0+xPBR5MbEM=";
   };
 
+  patches = [
+    # A really small Part of https://github.com/spec-first/connexion/pull/1992 Will fix check on newest dependencies
+    ./0001-Part-of-1992.patch
+  ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
@@ -79,26 +85,31 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "connexion" ];
 
-  disabledTests = [
-    "test_build_example"
-    "test_mock_resolver_no_example"
-    # Tests require network access
-    "test_remote_api"
-    # AssertionError
-    "test_headers"
-    # waiter.acquire() deadlock
-    "test_cors_server_error"
-    "test_get_bad_default_response"
-    "test_schema_response"
-    "test_writeonly"
-  ];
+  disabledTests =
+    [
+      "test_build_example"
+      "test_mock_resolver_no_example"
+      # Tests require network access
+      "test_remote_api"
+      # AssertionError
+      "test_headers"
+      # waiter.acquire() deadlock
+      "test_cors_server_error"
+      "test_get_bad_default_response"
+      "test_schema_response"
+      "test_writeonly"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # ImportError: Error while finding loader for '/private/tmp/nix-build-python3.12-connexion-3.1.0.drv-0/source' (<class 'ModuleNotFoundError'>: No module named '/private/tmp/nix-build-python3')
+      "test_lifespan"
+    ];
 
-  meta = with lib; {
+  meta = {
     description = "Swagger/OpenAPI First framework on top of Flask";
     homepage = "https://github.com/spec-first/connexion";
     changelog = "https://github.com/spec-first/connexion/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = [ ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
     mainProgram = "connexion";
   };
 }
