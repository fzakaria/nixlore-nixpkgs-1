From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] azure-cli: 2.68.0 -> 2.69.0
Date: Tue, 11 Feb 2025 09:23:59 +0000
Message-ID: <381115.patch.fd4b29eac604@nixpkgs.nixlore.dev>
In-Reply-To: <381115@nixpkgs.nixlore.dev>
References: <381115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381115/commits/fd4b29eac6043ac23e924182acf39b0877e73b80
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/package.nix         |  6 ++---
 pkgs/by-name/az/azure-cli/python-packages.nix | 25 +++++++------------
 2 files changed, 11 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index b4d6294758e3..12b2b9949b2d 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -26,14 +26,14 @@
 }:
 
 let
-  version = "2.68.0";
+  version = "2.69.0";
 
   src = fetchFromGitHub {
     name = "azure-cli-${version}-src";
     owner = "Azure";
     repo = "azure-cli";
     rev = "azure-cli-${version}";
-    hash = "sha256-WJkuLZUWNzbjAmOPilOK6jnjmax/3ct+ZVWQB3ho/BI=";
+    hash = "sha256-bn6x01fVfn/jNWAN3q2oI3CHt5h575lV9YZp0pgBUxg=";
   };
 
   # put packages that needs to be overridden in the py package scope
@@ -175,7 +175,6 @@ py.pkgs.toPythonApplication (
         azure-mgmt-iothub
         azure-mgmt-iothubprovisioningservices
         azure-mgmt-keyvault
-        azure-mgmt-kusto
         azure-mgmt-loganalytics
         azure-mgmt-managedservices
         azure-mgmt-managementgroups
@@ -329,7 +328,6 @@ py.pkgs.toPythonApplication (
       "azure.mgmt.iothub"
       "azure.mgmt.iothubprovisioningservices"
       "azure.mgmt.keyvault"
-      "azure.mgmt.kusto"
       "azure.mgmt.loganalytics"
       "azure.mgmt.managedservices"
       "azure.mgmt.managementgroups"
diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
index 6f3aeeb3aa56..d99d18df6495 100644
--- a/pkgs/by-name/az/azure-cli/python-packages.nix
+++ b/pkgs/by-name/az/azure-cli/python-packages.nix
@@ -117,10 +117,15 @@ let
         meta.downloadPage = "https://github.com/Azure/azure-cli/blob/azure-cli-${version}/src/azure-cli-telemetry/";
       };
 
-      # AttributeError: type object 'WorkspacesOperations' has no attribute 'begin_delete'
-      azure-mgmt-batchai =
-        overrideAzureMgmtPackage super.azure-mgmt-batchai "7.0.0b1" "zip"
-          "sha256-mT6vvjWbq0RWQidugR229E8JeVEiobPD3XA/nDM3I6Y=";
+      # Error loading command module 'batch': No module named 'azure.batch._model_base'
+      azure-batch = super.azure-batch.overridePythonAttrs (attrs: rec {
+        version = "15.0.0b1";
+        src = fetchPypi {
+          pname = "azure_batch"; # Different from src.pname in the original package.
+          inherit version;
+          hash = "sha256-373dFY/63lIZPj5NhsmW6nI2/9JpWkNzT65eBal04u0=";
+        };
+      });
 
       azure-mgmt-billing =
         (overrideAzureMgmtPackage super.azure-mgmt-billing "6.0.0" "zip"
@@ -173,18 +178,6 @@ let
         overrideAzureMgmtPackage super.azure-mgmt-hdinsight "9.0.0b3" "tar.gz"
           "sha256-clSeCP8+7T1uI4Nec+zhzDK980C9+JGeeJFsNSwgD2Q=";
 
-      # ValueError: The operation 'azure.mgmt.kusto.operations#ClustersOperations.delete' is invalid.
-      azure-mgmt-kusto =
-        (overrideAzureMgmtPackage super.azure-mgmt-kusto "0.3.0" "zip"
-          "sha256-nri3eB/UQQ7p4gfNDDmDuvnlhBS1tKGISdCYVuNrrN4="
-        ).overridePythonAttrs
-          (attrs: {
-            propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [
-              self.msrest
-              self.msrestazure
-            ];
-          });
-
       # ValueError: The operation 'azure.mgmt.media.operations#MediaservicesOperations.create_or_update' is invalid.
       azure-mgmt-media =
         overrideAzureMgmtPackage super.azure-mgmt-media "9.0.0" "zip"
