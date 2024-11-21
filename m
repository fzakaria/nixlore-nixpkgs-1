From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.azure-mgmt-extendedlocation: 1.1.0 -> 2.0.0
Date: Thu, 21 Nov 2024 10:28:52 +0000
Message-ID: <357861.patch.c1452c0a854a@nixpkgs.nixlore.dev>
In-Reply-To: <357861@nixpkgs.nixlore.dev>
References: <357861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357861/commits/c1452c0a854ad0583839a0a670cbc2b854a1032a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/tree/azure-mgmt-extendedlocation_2.0.0/sdk/extendedlocation/azure-mgmt-extendedlocation
---
 .../azure-mgmt-extendedlocation/default.nix     | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-extendedlocation/default.nix b/pkgs/development/python-modules/azure-mgmt-extendedlocation/default.nix
index b24b2e0d3c92..94e4a143e6b6 100644
--- a/pkgs/development/python-modules/azure-mgmt-extendedlocation/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-extendedlocation/default.nix
@@ -4,22 +4,23 @@
   azure-mgmt-core,
   buildPythonPackage,
   fetchPypi,
-  msrest,
+  isodate,
   pythonOlder,
   setuptools,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "azure-mgmt-extendedlocation";
-  version = "1.1.0";
+  version = "2.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
-    inherit pname version;
-    extension = "zip";
-    hash = "sha256-jRo6EFP8Dg3i9U8HLfjED9QFfWbdg+X3o9PSf4eus9o=";
+    pname = "azure_mgmt_extendedlocation";
+    inherit version;
+    hash = "sha256-O1wdLwoh8V6bF29EAgbHAqH3f6S5ffHKQAH5kavPfNE=";
   };
 
   build-system = [ setuptools ];
@@ -27,9 +28,13 @@ buildPythonPackage rec {
   dependencies = [
     azure-common
     azure-mgmt-core
-    msrest
+    isodate
+    typing-extensions
   ];
 
+  # Tests are only available in mono repo
+  doCheck = false;
+
   pythonImportsCheck = [ "azure.mgmt.extendedlocation" ];
 
   meta = with lib; {
