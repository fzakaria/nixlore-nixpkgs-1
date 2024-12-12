From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.zamg: enable tests
Date: Thu, 12 Dec 2024 04:19:50 +0000
Message-ID: <364458.patch.31b74a2bb3c6@nixpkgs.nixlore.dev>
In-Reply-To: <364458@nixpkgs.nixlore.dev>
References: <364458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364458/commits/31b74a2bb3c6d1939d4d53c576498381ddd9646b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zamg/default.nix            | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zamg/default.nix b/pkgs/development/python-modules/zamg/default.nix
index 0902bf080700..1d87e72268f8 100644
--- a/pkgs/development/python-modules/zamg/default.nix
+++ b/pkgs/development/python-modules/zamg/default.nix
@@ -1,9 +1,13 @@
 {
   lib,
   aiohttp,
+  aresponses,
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
   pythonOlder,
 }:
 
@@ -25,11 +29,21 @@ buildPythonPackage rec {
 
   dependencies = [ aiohttp ];
 
-  # Module has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    aresponses
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "zamg" ];
 
+  disabledTests = [
+    # Tests are outdated
+    "test_update_fail_3"
+    "test_properties_fail_2"
+  ];
+
   meta = with lib; {
     description = "Library to read weather data from ZAMG Austria";
     homepage = "https://github.com/killer0071234/python-zamg";
