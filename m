From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.crownstone-cloud: refactor
Date: Tue, 21 May 2024 12:12:15 +0000
Message-ID: <313381.patch.baeeded2c6de@nixpkgs.nixlore.dev>
In-Reply-To: <313381@nixpkgs.nixlore.dev>
References: <313381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313381/commits/baeeded2c6de36a9d47615455d583ffb3eeda1ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crownstone-cloud/default.nix   | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/crownstone-cloud/default.nix b/pkgs/development/python-modules/crownstone-cloud/default.nix
index 9ceabd797ec7..851cbdb39613 100644
--- a/pkgs/development/python-modules/crownstone-cloud/default.nix
+++ b/pkgs/development/python-modules/crownstone-cloud/default.nix
@@ -5,12 +5,13 @@
 , certifi
 , pythonOlder
 , pytestCheckHook
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "crownstone-cloud";
   version = "1.4.11";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -20,7 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-s84pK52uMupxQfdMldV14V3nj+yVku1Vw13CRX4o08U=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     aiohttp
     certifi
   ];
@@ -29,10 +34,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  postPatch = ''
-    sed -i '/codecov/d' requirements.txt
-  '';
-
   pythonImportsCheck = [
     "crownstone_cloud"
   ];
@@ -40,7 +41,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python module for communicating with Crownstone Cloud and devices";
     homepage = "https://github.com/Crownstone-Community/crownstone-lib-python-cloud";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
