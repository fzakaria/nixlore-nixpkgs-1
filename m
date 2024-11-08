From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python312Packages.a2wsgi: fix tests
Date: Fri, 08 Nov 2024 22:49:10 +0000
Message-ID: <354627.patch.435f5fc0a799@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/435f5fc0a7990255acaf681c24528009414baa6a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/a2wsgi/default.nix            | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/a2wsgi/default.nix b/pkgs/development/python-modules/a2wsgi/default.nix
index e9a90937760d..08460911bbec 100644
--- a/pkgs/development/python-modules/a2wsgi/default.nix
+++ b/pkgs/development/python-modules/a2wsgi/default.nix
@@ -2,13 +2,12 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  asgiref,
+  baize,
   httpx,
   pdm-backend,
   pytest-asyncio,
   pytestCheckHook,
   starlette,
-  baize,
 }:
 
 buildPythonPackage rec {
@@ -21,18 +20,19 @@ buildPythonPackage rec {
     hash = "sha256-zkYv9+HarAvFcYPG+ADwmnHCp6mN3VzeyhSePqvzM44=";
   };
 
-  nativeBuildInputs = [ pdm-backend ];
+  build-system = [ pdm-backend ];
+
+  dependencies = [
+    starlette
+    baize
+  ];
 
   nativeCheckInputs = [
-    asgiref
+    baize
     httpx
     pytest-asyncio
     pytestCheckHook
-  ];
-
-  dependencies = [
     starlette
-    baize
   ];
 
   meta = {
