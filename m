From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.azure-identity: 1.14.0 -> 1.15.0
Date: Mon, 20 Nov 2023 08:48:09 +0000
Message-ID: <268667.patch.b03f48beaf14@nixpkgs.nixlore.dev>
In-Reply-To: <268667@nixpkgs.nixlore.dev>
References: <268667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268667/commits/b03f48beaf1479795f55143b15f52aacbcb38d92
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/blob/azure-identity_1.15.0/sdk/keyvault/azure-mgmt-keyvault/CHANGELOG.md
---
 .../python-modules/azure-identity/default.nix | 28 ++++++-------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/azure-identity/default.nix b/pkgs/development/python-modules/azure-identity/default.nix
index a2cdf1f929c3..624ce81e5bca 100644
--- a/pkgs/development/python-modules/azure-identity/default.nix
+++ b/pkgs/development/python-modules/azure-identity/default.nix
@@ -1,41 +1,30 @@
 { lib
+, azure-common
+, azure-mgmt-core
 , buildPythonPackage
 , fetchPypi
-, azure-common
-, azure-core
-, cryptography
-, mock
+, isodate
 , msal
-, msal-extensions
-, msrest
-, msrestazure
 , pythonOlder
-, six
 }:
 
 buildPythonPackage rec {
   pname = "azure-identity";
-  version = "1.14.0";
+  version = "1.15.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    extension = "zip";
-    hash = "sha256-ckQXmfjFyJv+IQJpZeJmZyp8XQUMLGURnviZ3VNi4rE=";
+    hash = "sha256-TCj8JGt/kmVhDrUmHWWTEYPQGaI9Sw6ZNX+ssubCJ8g=";
   };
 
   propagatedBuildInputs = [
     azure-common
-    azure-core
-    cryptography
-    mock
+    azure-mgmt-core
+    isodate
     msal
-    msal-extensions
-    msrest
-    msrestazure
-    six
   ];
 
   pythonImportsCheck = [
@@ -49,6 +38,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Microsoft Azure Identity Library for Python";
     homepage = "https://github.com/Azure/azure-sdk-for-python";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-identity_${version}/sdk/keyvault/azure-mgmt-keyvault/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ kamadorueda ];
   };
