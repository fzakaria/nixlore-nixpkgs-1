From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python312Packages.fastapi: 0.115.3 -> 0.115.4
Date: Fri, 08 Nov 2024 22:48:53 +0000
Message-ID: <354627.patch.5c8e9946fd57@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/5c8e9946fd5764947dda45d03ca3a4fe00192d90
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fastapi/fastapi/releases/tag/0.115.4
---
 .../python-modules/fastapi/default.nix        | 73 ++++++++++++-------
 1 file changed, 45 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index e9ed6eb2e2ea..bc7457623413 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -8,12 +8,12 @@
   pdm-backend,
 
   # dependencies
-  fastapi-cli,
   starlette,
   pydantic,
   typing-extensions,
 
   # tests
+  anyio,
   dirty-equals,
   flask,
   inline-snapshot,
@@ -25,10 +25,11 @@
   trio,
 
   # optional-dependencies
+  fastapi-cli,
   httpx,
   jinja2,
-  python-multipart,
   itsdangerous,
+  python-multipart,
   pyyaml,
   ujson,
   orjson,
@@ -40,7 +41,7 @@
 
 buildPythonPackage rec {
   pname = "fastapi";
-  version = "0.115.3";
+  version = "0.115.4";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -49,7 +50,7 @@ buildPythonPackage rec {
     owner = "tiangolo";
     repo = "fastapi";
     rev = "refs/tags/${version}";
-    hash = "sha256-JIaPgZVbz887liVwd3YtubJm+L4tFCM9Jcn9/smjiKo=";
+    hash = "sha256-jnVk2mdp07YDyC9aReCOIMt/IaJLeNFO8XMkS0y/bgU=";
   };
 
   build-system = [ pdm-backend ];
@@ -60,41 +61,57 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    fastapi-cli
     starlette
     pydantic
     typing-extensions
   ];
 
-  optional-dependencies.all =
-    [
+  optional-dependencies = {
+    all =
+      [
+        fastapi-cli
+        httpx
+        jinja2
+        python-multipart
+        itsdangerous
+        pyyaml
+        ujson
+        orjson
+        email-validator
+        uvicorn
+      ]
+      ++ lib.optionals (lib.versionAtLeast pydantic.version "2") [
+        pydantic-settings
+        pydantic-extra-types
+      ]
+      ++ fastapi-cli.optional-dependencies.standard
+      ++ uvicorn.optional-dependencies.standard;
+    standard = [
+      fastapi-cli
       httpx
       jinja2
       python-multipart
-      itsdangerous
-      pyyaml
-      ujson
-      orjson
       email-validator
       uvicorn
+    ] ++ fastapi-cli.optional-dependencies.standard ++ uvicorn.optional-dependencies.standard;
+  };
+
+  nativeCheckInputs =
+    [
+      anyio
+      dirty-equals
+      flask
+      inline-snapshot
+      passlib
+      pyjwt
+      pytestCheckHook
+      pytest-asyncio
+      trio
+      sqlalchemy
     ]
-    ++ lib.optionals (lib.versionAtLeast pydantic.version "2") [
-      pydantic-settings
-      pydantic-extra-types
-    ]
-    ++ uvicorn.optional-dependencies.standard;
-
-  nativeCheckInputs = [
-    dirty-equals
-    flask
-    inline-snapshot
-    passlib
-    pyjwt
-    pytestCheckHook
-    pytest-asyncio
-    trio
-    sqlalchemy
-  ] ++ optional-dependencies.all;
+    ++ anyio.optional-dependencies.trio
+    ++ passlib.optional-dependencies.bcrypt
+    ++ optional-dependencies.all;
 
   pytestFlagsArray = [
     # ignoring deprecation warnings to avoid test failure from
