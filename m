From: "Fang-Pen Lin" <hello@fangpenlin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beanhub-cli: 1.4.1 -> 2.1.1
Date: Sun, 19 Jan 2025 20:36:49 +0000
Message-ID: <375145.patch.016500167803@nixpkgs.nixlore.dev>
In-Reply-To: <375145@nixpkgs.nixlore.dev>
References: <375145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375145/commits/0165001678030e6f737e9f97c4ac841965d949b8
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beanhub-cli/default.nix    | 55 +++++++++++++++----
 1 file changed, 44 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
index f2a1300a1b5c..1bfa128b34b5 100644
--- a/pkgs/development/python-modules/beanhub-cli/default.nix
+++ b/pkgs/development/python-modules/beanhub-cli/default.nix
@@ -4,28 +4,42 @@
   buildPythonPackage,
   pythonOlder,
   pytestCheckHook,
+
+  # dependencies
   beancount-black,
   beancount-parser,
   beanhub-forms,
   beanhub-import,
   click,
   fastapi,
-  httpx,
   jinja2,
   poetry-core,
-  pydantic,
-  pydantic-core,
   pydantic-settings,
-  pytz,
+  pydantic,
   pyyaml,
   rich,
   starlette-wtf,
   uvicorn,
+
+  # optional-dependencies
+  attrs,
+  cryptography,
+  httpx,
+  pynacl,
+  python-dateutil,
+  tomli-w,
+  tomli,
+
+  # tests
+  pytest,
+  pytest-asyncio,
+  pytest-httpx,
+  pytest-mock,
 }:
 
 buildPythonPackage rec {
   pname = "beanhub-cli";
-  version = "1.4.1";
+  version = "2.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -34,7 +48,7 @@ buildPythonPackage rec {
     owner = "LaunchPlatform";
     repo = "beanhub-cli";
     tag = version;
-    hash = "sha256-ZPRQLdNDp/LOXmxU9H6fh9raPPiDsTiEW3j8ncgt8sY=";
+    hash = "sha256-mGLg6Kgur2LAcujFzO/rkSPAC2t3wR5CO2AeOO0+bFI=";
   };
 
   build-system = [ poetry-core ];
@@ -48,19 +62,38 @@ buildPythonPackage rec {
     fastapi
     jinja2
     pydantic
-    pydantic-core
     pydantic-settings
-    pytz
     pyyaml
     rich
     starlette-wtf
     uvicorn
-  ];
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  optional-dependencies = rec {
+    login = [
+      attrs
+      httpx
+      python-dateutil
+      tomli
+      tomli-w
+    ];
+    connect = [
+      attrs
+      cryptography
+      httpx
+      pynacl
+      python-dateutil
+      tomli
+      tomli-w
+    ];
+  };
 
   nativeCheckInputs = [
+    pytest-asyncio
+    pytest-httpx
+    pytest-mock
     pytestCheckHook
-    httpx
-  ];
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "beanhub_cli" ];
 
