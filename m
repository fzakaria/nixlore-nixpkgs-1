From: "Fang-Pen Lin" <hello@fangpenlin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beanhub-cli: 2.1.1 -> 3.0.1
Date: Fri, 04 Jul 2025 00:48:36 +0000
Message-ID: <422249.patch.4a327c24e761@nixpkgs.nixlore.dev>
In-Reply-To: <422249@nixpkgs.nixlore.dev>
References: <422249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422249/commits/4a327c24e7613ced5d0b8cb5adf4737e94f8d23e
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beanhub-cli/default.nix    | 45 ++++++++-----------
 1 file changed, 19 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
index 178476f284b9..0258b68d7ebc 100644
--- a/pkgs/development/python-modules/beanhub-cli/default.nix
+++ b/pkgs/development/python-modules/beanhub-cli/default.nix
@@ -4,16 +4,18 @@
   buildPythonPackage,
   pythonOlder,
   pytestCheckHook,
+  versionCheckHook,
 
   # dependencies
   beancount-black,
   beancount-parser,
   beanhub-forms,
   beanhub-import,
+  beanhub-inbox,
   click,
   fastapi,
+  hatchling,
   jinja2,
-  poetry-core,
   pydantic-settings,
   pydantic,
   pyyaml,
@@ -31,10 +33,11 @@
   tomli,
 
   # tests
-  pytest,
   pytest-asyncio,
+  pytest-factoryboy,
   pytest-httpx,
   pytest-mock,
+  pytest,
 }:
 
 buildPythonPackage rec {
@@ -55,51 +58,41 @@ buildPythonPackage rec {
     "rich"
   ];
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
+    attrs
     beancount-black
     beancount-parser
     beanhub-forms
     beanhub-import
+    beanhub-inbox
     click
+    cryptography
     fastapi
+    httpx
     jinja2
     pydantic
     pydantic-settings
+    pynacl
+    python-dateutil
     pyyaml
     rich
     starlette-wtf
+    tomli
+    tomli-w
     uvicorn
-  ]
-  ++ lib.flatten (lib.attrValues optional-dependencies);
-
-  optional-dependencies = {
-    login = [
-      attrs
-      httpx
-      python-dateutil
-      tomli
-      tomli-w
-    ];
-    connect = [
-      attrs
-      cryptography
-      httpx
-      pynacl
-      python-dateutil
-      tomli
-      tomli-w
-    ];
-  };
+  ];
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-factoryboy
     pytest-httpx
     pytest-mock
     pytestCheckHook
-  ]
-  ++ lib.flatten (lib.attrValues optional-dependencies);
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
 
   pythonImportsCheck = [ "beanhub_cli" ];
 
