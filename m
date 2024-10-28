From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.azure-mgmt-resource: 23.1.1 -> 23.2.0
Date: Mon, 28 Oct 2024 15:47:06 +0000
Message-ID: <351923.patch.0e68835e06e3@nixpkgs.nixlore.dev>
In-Reply-To: <351923@nixpkgs.nixlore.dev>
References: <351923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351923/commits/0e68835e06e3cd5fdee34f0ef7076cc2120e7848
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-resource_23.2.0/sdk/resources/azure-mgmt-resource/CHANGELOG.md
---
 .../azure-mgmt-resource/default.nix              | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-resource/default.nix b/pkgs/development/python-modules/azure-mgmt-resource/default.nix
index abbf8d344348..f23f351452b3 100644
--- a/pkgs/development/python-modules/azure-mgmt-resource/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-resource/default.nix
@@ -4,21 +4,23 @@
   fetchPypi,
   azure-mgmt-core,
   azure-mgmt-common,
-  msrest,
+  isodate,
   pythonOlder,
   setuptools,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "azure-mgmt-resource";
-  version = "23.1.1";
+  version = "23.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ILawBrVE/bGWB/P2o4EQViXgu2D78wNvOYhcRkbTND4=";
+    pname = "azure_mgmt_resource";
+    inherit version;
+    hash = "sha256-dHt1DfevI6sw5T0/NiR6sMFt4eJn1maxpQd8OaQpJSk=";
   };
 
   build-system = [ setuptools ];
@@ -26,7 +28,8 @@ buildPythonPackage rec {
   dependencies = [
     azure-mgmt-common
     azure-mgmt-core
-    msrest
+    isodate
+    typing-extensions
   ];
 
   # Module has no tests
@@ -38,7 +41,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Microsoft Azure SDK for Python";
-    homepage = "https://github.com/Azure/azure-sdk-for-python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/resources/azure-mgmt-resource";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-resource_${version}/sdk/resources/azure-mgmt-resource/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [
       olcai
