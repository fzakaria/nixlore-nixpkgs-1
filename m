From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python312Packages.baize: init at 0.22.2
Date: Fri, 08 Nov 2024 22:49:09 +0000
Message-ID: <354627.patch.195c2b5a51e7@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/195c2b5a51e75db4b7d5d70801bd8bbc9b2da003
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/baize/default.nix          | 45 +++++++++----------
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 22 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/baize/default.nix b/pkgs/development/python-modules/baize/default.nix
index d0fec79bc5a6..b3ac8bc5e564 100644
--- a/pkgs/development/python-modules/baize/default.nix
+++ b/pkgs/development/python-modules/baize/default.nix
@@ -1,18 +1,13 @@
 {
   buildPythonPackage,
+  fetchFromGitHub,
+  httpx,
   lib,
-  fetchPypi,
-  pytestCheckHook,
   pdm-pep517,
-  pytest-httpx,
+  pytest-asyncio,
+  pytestCheckHook,
   setuptools,
   starlette,
-  anyio,
-  pytest-asyncio,
-  pytest-tornasync,
-  pytest-trio,
-  pytest-twisted,
-  twisted,
 }:
 
 buildPythonPackage rec {
@@ -20,9 +15,11 @@ buildPythonPackage rec {
   version = "0.22.2";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-J+l8NsSTpCh7Uws+Zp45LXkLEBBurqOsOr8Iik/9smY=";
+  src = fetchFromGitHub {
+    owner = "abersheeran";
+    repo = "baize";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-vsYt1q8QEDmEXjd8dlzHr85Fz3YAjPowS+oBWYGbG1o=";
   };
 
   build-system = [
@@ -30,31 +27,29 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  dependencies = [
-    starlette
-  ];
+  pythonImportsCheck = [ "baize" ];
 
   nativeCheckInputs = [
-    pytestCheckHook
-    pytest-httpx
-    anyio
+    httpx
     pytest-asyncio
-    pytest-tornasync
-    pytest-trio
-    pytest-twisted
-    twisted
+    pytestCheckHook
+    starlette
   ];
 
   disabledTests = [
-    # https://github.com/abersheeran/baize/issues/67
+    # test relies on last modified date, which is set to 1970-01-01 in the sandbox
     "test_files"
+    # starlette.testclient.WebSocketDenialResponse
     "test_request_response"
   ];
 
   meta = {
     description = "Powerful and exquisite WSGI/ASGI framework/toolkit";
-    maintainers = with lib.maintainers; [ bot-wxt1221 ];
-    homepage = "https://baize.aber.sh/";
+    homepage = "https://github.com/abersheeran/baize";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      dotlambda
+      bot-wxt1221
+    ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 757e598e1717..1845dc7402a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1402,6 +1402,8 @@ self: super: with self; {
     enablePython = true;
   });
 
+  baize = callPackage ../development/python-modules/baize { };
+
   bambi = callPackage ../development/python-modules/bambi { };
 
   pad4pi = callPackage ../development/python-modules/pad4pi { };
@@ -1456,8 +1458,6 @@ self: super: with self; {
 
   bagit = callPackage ../development/python-modules/bagit { };
 
-  baize = callPackage ../development/python-modules/baize { };
-
   banal = callPackage ../development/python-modules/banal { };
 
   bandcamp-api = callPackage ../development/python-modules/bandcamp-api { };
