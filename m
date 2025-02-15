From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python312Packages.gcsfs: 2024.2.0 -> 2025.2.0
Date: Sat, 15 Feb 2025 02:21:10 +0000
Message-ID: <382202.patch.ab0eef871df3@nixpkgs.nixlore.dev>
In-Reply-To: <382202@nixpkgs.nixlore.dev>
References: <382202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382202/commits/ab0eef871df33db880bd185f4d41670195414243
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fsspec/gcsfs/compare/refs/tags/2024.2.0...2025.2.0

Changelog: https://github.com/fsspec/gcsfs/raw/2025.2.0/docs/source/changelog.rst
---
 .../python-modules/gcsfs/default.nix          | 40 ++++++++++---------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/gcsfs/default.nix b/pkgs/development/python-modules/gcsfs/default.nix
index e1cb3e8cc164..a6d230bbe8d3 100644
--- a/pkgs/development/python-modules/gcsfs/default.nix
+++ b/pkgs/development/python-modules/gcsfs/default.nix
@@ -4,51 +4,57 @@
   fetchFromGitHub,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
   google-auth,
   google-auth-oauthlib,
   google-cloud-storage,
   requests,
   decorator,
   fsspec,
-  ujson,
+  fusepy,
   aiohttp,
   crcmod,
   pytest-timeout,
-  pytest-vcr,
-  vcrpy,
+  pytest-asyncio,
 }:
 
 buildPythonPackage rec {
   pname = "gcsfs";
-  version = "2024.2.0";
-  format = "setuptools";
+  version = "2025.2.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "fsspec";
-    repo = pname;
+    repo = "gcsfs";
     tag = version;
-    hash = "sha256-6O09lP2cWLzeMTBathb3O/tVGZPEHSqujfUPWZIBUJI=";
+    hash = "sha256-1nPhttEmGI8jreMe5hwOZRALJa5QTNOw2McisV+cR54=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     aiohttp
-    crcmod
     decorator
     fsspec
     google-auth
     google-auth-oauthlib
     google-cloud-storage
     requests
-    ujson
   ];
 
+  optional-dependencies = {
+    gcsfuse = [ fusepy ];
+    crc = [ crcmod ];
+  };
+
   nativeCheckInputs = [
-    pytest-vcr
     pytest-timeout
+    pytest-asyncio
     pytestCheckHook
-    vcrpy
   ];
 
   disabledTests = [
@@ -65,15 +71,13 @@ buildPythonPackage rec {
     "gcsfs/tests/test_inventory_report_listing.py"
   ];
 
-  pytestFlagsArray = [ "-x" ];
-
   pythonImportsCheck = [ "gcsfs" ];
 
-  meta = with lib; {
+  meta = {
     description = "Convenient Filesystem interface over GCS";
     homepage = "https://github.com/fsspec/gcsfs";
     changelog = "https://github.com/fsspec/gcsfs/raw/${version}/docs/source/changelog.rst";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ nbren12 ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nbren12 ];
   };
 }
