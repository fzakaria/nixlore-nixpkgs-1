From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/49] python312Packages.yalexs: 8.4.1 -> 8.6.3
Date: Sun, 01 Sep 2024 02:37:33 +0000
Message-ID: <338722.patch.5d1a5af57a65@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/5d1a5af57a652faa3e0594d840fbfe5e27d65680
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/yalexs/compare/refs/tags/v8.4.1...v8.6.3

Changelog: https://github.com/bdraco/yalexs/blob/v8.6.3/CHANGELOG.md
---
 .../python-modules/yalexs/default.nix         | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/yalexs/default.nix b/pkgs/development/python-modules/yalexs/default.nix
index e785273c0b2b..b29576d5f691 100644
--- a/pkgs/development/python-modules/yalexs/default.nix
+++ b/pkgs/development/python-modules/yalexs/default.nix
@@ -12,7 +12,10 @@
   pyjwt,
   pytestCheckHook,
   python-dateutil,
+  python-socketio,
   pythonOlder,
+  pytest-asyncio,
+  pytest-cov-stub,
   requests-mock,
   requests,
   typing-extensions,
@@ -20,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "yalexs";
-  version = "8.4.1";
+  version = "8.6.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -29,16 +32,13 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = "yalexs";
     rev = "refs/tags/v${version}";
-    hash = "sha256-2n/+3VkKtwNlDgxoraIrx/ZUZ9TydybWIkLDTdbMd1w=";
+    hash = "sha256-z01q+sUuj9BvcN56+c3vti8xUnWhYGuV/BTXhvcTl30=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "-v -Wdefault --cov=yalexs --cov-report=term-missing:skip-covered" ""
-  '';
-
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [ "aiohttp" ];
+
   dependencies = [
     aiofiles
     aiohttp
@@ -46,17 +46,17 @@ buildPythonPackage rec {
     freenub
     pyjwt
     python-dateutil
+    python-socketio
     requests
     typing-extensions
-  ];
-
-  # aiounittest is not supported on 3.12
-  doCheck = pythonOlder "3.12";
+  ] ++ python-socketio.optional-dependencies.asyncio_client;
 
   nativeCheckInputs = [
     aioresponses
     aiounittest
     pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
     requests-mock
   ];
 
@@ -65,7 +65,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python API for Yale Access (formerly August) Smart Lock and Doorbell";
     homepage = "https://github.com/bdraco/yalexs";
-    changelog = "https://github.com/bdraco/yalexs/releases/tag/v${version}";
+    changelog = "https://github.com/bdraco/yalexs/blob/${src.rev}/CHANGELOG.md";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
   };
