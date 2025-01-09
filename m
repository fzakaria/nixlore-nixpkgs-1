From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.env-canada: 0.7.2 -> 0.8.0
Date: Thu, 09 Jan 2025 10:21:21 +0000
Message-ID: <372331.patch.4bc4a96aa56a@nixpkgs.nixlore.dev>
In-Reply-To: <372331@nixpkgs.nixlore.dev>
References: <372331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372331/commits/4bc4a96aa56aa011e4e02398ab556fadf8c99c2a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: michaeldavie/env_canada@refs/tags/v0.7.2...v0.8.0

Changelog: https://github.com/michaeldavie/env_canada/blob/v0.8.0/CHANGELOG.md
---
 .../development/python-modules/env-canada/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/env-canada/default.nix b/pkgs/development/python-modules/env-canada/default.nix
index 50698a923abb..617ecdb8d7f9 100644
--- a/pkgs/development/python-modules/env-canada/default.nix
+++ b/pkgs/development/python-modules/env-canada/default.nix
@@ -2,11 +2,11 @@
   lib,
   aiohttp,
   buildPythonPackage,
-  defusedxml,
   fetchFromGitHub,
   geopy,
   imageio,
   lxml,
+  numpy,
   pandas,
   pillow,
   pytestCheckHook,
@@ -18,26 +18,26 @@
 
 buildPythonPackage rec {
   pname = "env-canada";
-  version = "0.7.2";
+  version = "0.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "michaeldavie";
     repo = "env_canada";
     tag = "v${version}";
-    hash = "sha256-3SVpzWii9/ViJ7mbrqzKmN5FkOOYTeYdhJll6q/IseU=";
+    hash = "sha256-4PztYdQmMH2n3dlV8arJ2UFGp08nkIK80L460UdNhV8=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
-    defusedxml
     geopy
     imageio
     lxml
+    numpy
     pandas
     pillow
     python-dateutil
@@ -57,6 +57,7 @@ buildPythonPackage rec {
     "test_get_loop"
     "test_get_ec_sites"
     "test_ecradar"
+    "test_historical_number_values"
   ];
 
   pythonImportsCheck = [ "env_canada" ];
