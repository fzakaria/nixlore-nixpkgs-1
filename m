From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aioboto3: 12.3.0 -> 13.1.1
Date: Fri, 09 Aug 2024 13:12:56 +0000
Message-ID: <333447.patch.e78542079655@nixpkgs.nixlore.dev>
In-Reply-To: <333447@nixpkgs.nixlore.dev>
References: <333447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333447/commits/e785420796555d92ab89edb2c55d31919ee1d613
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/terrycain/aioboto3/compare/refs/tags/v12.3.0...v13.1.1

Changelog: https://github.com/terrycain/aioboto3/blob/refs/tags/v13.1.1/CHANGELOG.rst
---
 .../python-modules/aioboto3/default.nix          | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aioboto3/default.nix b/pkgs/development/python-modules/aioboto3/default.nix
index 592e8087349f..ce5194a937eb 100644
--- a/pkgs/development/python-modules/aioboto3/default.nix
+++ b/pkgs/development/python-modules/aioboto3/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "aioboto3";
-  version = "12.3.0";
+  version = "13.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -27,31 +27,33 @@ buildPythonPackage rec {
     owner = "terrycain";
     repo = "aioboto3";
     rev = "refs/tags/v${version}";
-    hash = "sha256-GDuxy/V+j0LRJ2lbcRHMEAga+pdCbYIWhEt3ItrHMB4=";
+    hash = "sha256-g86RKQxTcfG1CIH3gfgn9Vl9JxUkeC1ztmLk4q/MVn0=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
     poetry-dynamic-versioning
   ];
 
   pythonRelaxDeps = [ "aiobotocore" ];
 
-  propagatedBuildInputs = [ aiobotocore ] ++ aiobotocore.optional-dependencies.boto3;
+  dependencies = [
+    aiobotocore
+    aiofiles
+  ] ++ aiobotocore.optional-dependencies.boto3;
 
-  passthru.optional-dependencies = {
+  optional-dependencies = {
     chalice = [ chalice ];
     s3cse = [ cryptography ];
   };
 
   nativeCheckInputs = [
-    aiofiles
     dill
     moto
     pytest-asyncio
     pytestCheckHook
     requests
-  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "aioboto3" ];
 
