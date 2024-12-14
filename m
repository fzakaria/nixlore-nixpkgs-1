From: "drawnwren" <drawnwren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Nix format again.
Date: Sat, 14 Dec 2024 00:48:43 +0000
Message-ID: <365075.patch.3309f2f3b885@nixpkgs.nixlore.dev>
In-Reply-To: <365075@nixpkgs.nixlore.dev>
References: <365075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365075/commits/3309f2f3b88558947e8f2711e94cc48bdba9b49f
X-GitHub-Login: drawnwren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastapi-cli/default.nix    | 40 ++++++++++++-------
 1 file changed, 25 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-cli/default.nix b/pkgs/development/python-modules/fastapi-cli/default.nix
index bcbe6bcd1214..ceea5997f14e 100644
--- a/pkgs/development/python-modules/fastapi-cli/default.nix
+++ b/pkgs/development/python-modules/fastapi-cli/default.nix
@@ -1,8 +1,16 @@
-{ lib, buildPythonPackage, fetchFromGitHub, pdm-backend, typer, fastapi, uvicorn
-,
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pdm-backend,
+  typer,
+  fastapi,
+  uvicorn,
 
-# checks
-pytestCheckHook, rich, }:
+  # checks
+  pytestCheckHook,
+  rich,
+}:
 
 let
   self = buildPythonPackage rec {
@@ -19,19 +27,22 @@ let
 
     build-system = [ pdm-backend ];
 
-    dependencies = [ typer uvicorn ]
-      ++ ((uvicorn.optional-dependencies or { }).standard or [ ]);
+    dependencies = [
+      typer
+      uvicorn
+    ] ++ ((uvicorn.optional-dependencies or { }).standard or [ ]);
 
     optional-dependencies = {
-      standard = [ uvicorn ]
-        ++ ((uvicorn.optional-dependencies or { }).standard or [ ]);
+      standard = [ uvicorn ] ++ ((uvicorn.optional-dependencies or { }).standard or [ ]);
     };
     doCheck = false;
 
     passthru.tests.pytest = self.overridePythonAttrs { doCheck = true; };
 
-    nativeCheckInputs = [ pytestCheckHook rich ]
-      ++ optional-dependencies.standard;
+    nativeCheckInputs = [
+      pytestCheckHook
+      rich
+    ] ++ optional-dependencies.standard;
 
     # coverage
     disabledTests = [ "test_script" ];
@@ -39,11 +50,9 @@ let
     pythonImportsCheck = [ "fastapi_cli" ];
 
     meta = with lib; {
-      description =
-        "Run and manage FastAPI apps from the command line with FastAPI CLI";
+      description = "Run and manage FastAPI apps from the command line with FastAPI CLI";
       homepage = "https://github.com/tiangolo/fastapi-cli";
-      changelog =
-        "https://github.com/tiangolo/fastapi-cli/releases/tag/${version}";
+      changelog = "https://github.com/tiangolo/fastapi-cli/releases/tag/${version}";
       mainProgram = "fastapi";
       license = licenses.mit;
       maintainers = [ ];
@@ -53,4 +62,5 @@ let
       priority = 10;
     };
   };
-in self
+in
+self
