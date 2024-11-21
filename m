From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.azure-servicemanagement-legacy: 0.20.7 -> 0.20.8
Date: Thu, 21 Nov 2024 10:24:01 +0000
Message-ID: <357856.patch.f31a0f3ac17a@nixpkgs.nixlore.dev>
In-Reply-To: <357856@nixpkgs.nixlore.dev>
References: <357856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357856/commits/f31a0f3ac17a57076cdf8ca6e4c0152fede38934
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/azure-servicemanagement-legacy/default.nix b/pkgs/development/python-modules/azure-servicemanagement-legacy/default.nix
index bff86f69ba6b..6db4bc076a03 100644
--- a/pkgs/development/python-modules/azure-servicemanagement-legacy/default.nix
+++ b/pkgs/development/python-modules/azure-servicemanagement-legacy/default.nix
@@ -1,35 +1,41 @@
 {
   lib,
+  azure-common,
   buildPythonPackage,
   fetchPypi,
-  azure-common,
   requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
-  version = "0.20.7";
-  format = "setuptools";
   pname = "azure-servicemanagement-legacy";
+  version = "0.20.8";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit version pname;
-    extension = "zip";
-    sha256 = "1kcibw17qm8c02y28xabm3k1zrawi6g4q8kzc751l5l3vagqnf2x";
+    pname = "azure_servicemanagement_legacy";
+    inherit version;
+    hash = "sha256-42neKpeBjx26GTIzeBTyjTmj5tcNklNQoaBoEDjC+Xc=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     azure-common
     requests
   ];
 
   pythonNamespaces = [ "azure" ];
-  # has no tests
+
+  # Module has no tests
   doCheck = false;
+
   pythonImportsCheck = [ "azure.servicemanagement" ];
 
   meta = with lib; {
     description = "This is the Microsoft Azure Service Management Legacy Client Library";
-    homepage = "https://github.com/Azure/azure-sdk-for-python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/core/azure-servicemanagement-legacy";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-servicemanagement-legacy_${version}/sdk/core/azure-servicemanagement-legacy/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [
       olcai
