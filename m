From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python311Packages.gcsfs: 2023.4.0 -> 2024.2.0
Date: Tue, 06 Feb 2024 08:31:36 +0000
Message-ID: <286700.patch.f434150acd50@nixpkgs.nixlore.dev>
In-Reply-To: <286700@nixpkgs.nixlore.dev>
References: <286700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286700/commits/f434150acd50e1c36dbbbe0929fd5506b18b485c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fsspec/gcsfs/compare/refs/tags/2023.4.0...2024.2.0

Changelog: https://github.com/fsspec/gcsfs/raw/2024.2.0/docs/source/changelog.rst
---
 .../python-modules/gcsfs/default.nix          | 40 +++++++++++++------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/gcsfs/default.nix b/pkgs/development/python-modules/gcsfs/default.nix
index 04af8e58ef79..a182ec42de0b 100644
--- a/pkgs/development/python-modules/gcsfs/default.nix
+++ b/pkgs/development/python-modules/gcsfs/default.nix
@@ -1,36 +1,42 @@
 { lib
+, aiohttp
 , buildPythonPackage
+, crcmod
+, decorator
 , fetchFromGitHub
-, pytestCheckHook
-, pythonOlder
+, fsspec
 , google-auth
 , google-auth-oauthlib
 , google-cloud-storage
-, requests
-, decorator
-, fsspec
-, ujson
-, aiohttp
-, crcmod
+, pytest-asyncio
 , pytest-timeout
 , pytest-vcr
+, pytestCheckHook
+, pythonOlder
+, requests
+, setuptools
+, ujson
 , vcrpy
 }:
 
 buildPythonPackage rec {
   pname = "gcsfs";
-  version = "2023.4.0";
-  format = "setuptools";
+  version = "2024.2.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "fsspec";
-    repo = pname;
+    repo = "gcsfs";
     rev = "refs/tags/${version}";
-    hash = "sha256-FHS+g0SuYH9OPiE/+p2SHrsWfzBQ82GM6hTph8koh+o=";
+    hash = "sha256-rmXQVc4sfHbXQ8HC+15gEYPmLvZ82QYKzhhhdrt3LAM=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     aiohttp
     crcmod
@@ -44,19 +50,27 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytest-vcr
+    pytest-asyncio
     pytest-timeout
+    pytest-vcr
     pytestCheckHook
     vcrpy
   ];
 
   disabledTestPaths = [
     # Tests require a running Docker instance
+    "gcsfs/tests/derived/gcsfs_test.py"
     "gcsfs/tests/test_core.py"
+    "gcsfs/tests/test_inventory_report_listing.py"
     "gcsfs/tests/test_mapping.py"
     "gcsfs/tests/test_retry.py"
   ];
 
+  disabledTests = [
+    # Test requires network access
+    "test_credentials_from_raw_token"
+  ];
+
   pytestFlagsArray = [
     "-x"
   ];
