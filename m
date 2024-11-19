From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] azure-cli: 2.66.0 -> 2.67.0
Date: Tue, 19 Nov 2024 12:12:13 +0000
Message-ID: <357241.patch.9a04a63f7c8c@nixpkgs.nixlore.dev>
In-Reply-To: <357241@nixpkgs.nixlore.dev>
References: <357241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357241/commits/9a04a63f7c8ccc10e857a1b52ed6f6a0dd36ec5a
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/package.nix         |  5 +--
 pkgs/by-name/az/azure-cli/python-packages.nix | 31 +++++++++++++++++--
 2 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index 33b2a2fee37d..82817441cbdb 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -26,14 +26,14 @@
 }:
 
 let
-  version = "2.66.0";
+  version = "2.67.0";
 
   src = fetchFromGitHub {
     name = "azure-cli-${version}-src";
     owner = "Azure";
     repo = "azure-cli";
     rev = "azure-cli-${version}";
-    hash = "sha256-iWDKvtEvH6ZwK+5Zp9P2fgXP+4f4kXH+xXfBkYmsPl0=";
+    hash = "sha256-UrWReU9x7n2GqFt+OO9SLo0uAuwQBXUr4rYtTZfHlfY=";
   };
 
   # put packages that needs to be overridden in the py package scope
@@ -148,6 +148,7 @@ py.pkgs.toPythonApplication (
         azure-mgmt-containerservice
         azure-mgmt-cosmosdb
         azure-mgmt-databoxedge
+        azure-mgmt-datalake-store
         azure-mgmt-datamigration
         azure-mgmt-devtestlabs
         azure-mgmt-dns
diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
index cb8a9cfaa3ef..0f6fe086a369 100644
--- a/pkgs/by-name/az/azure-cli/python-packages.nix
+++ b/pkgs/by-name/az/azure-cli/python-packages.nix
@@ -137,6 +137,26 @@ let
         overrideAzureMgmtPackage super.azure-mgmt-cdn "12.0.0" "zip"
           "sha256-t8PuIYkjS0r1Gs4pJJJ8X9cz8950imQtbVBABnyMnd0=";
 
+      # ImportError: cannot import name 'ConfigMap' from 'azure.mgmt.containerinstance.models'
+      azure-mgmt-containerinstance = super.azure-mgmt-containerinstance.overridePythonAttrs (attrs: rec {
+        version = "10.2.0b1";
+        src = fetchPypi {
+          pname = "azure_mgmt_containerinstance"; # Different from src.pname in the original package.
+          inherit version;
+          hash = "sha256-v0u3e9ZoEnDdCnM6o6fD7N+suo5hbTqMO5jM6cSMx8A=";
+        };
+      });
+
+      # ModuleNotFoundError: No module named 'azure.mgmt.containerservice.v2024_09_01'
+      azure-mgmt-containerservice = super.azure-mgmt-containerservice.overridePythonAttrs (attrs: rec {
+        version = "33.0.0";
+        src = fetchPypi {
+          pname = "azure_mgmt_containerservice"; # Different from src.pname in the original package.
+          inherit version;
+          hash = "sha256-hoWD3NuKSQXeA6hKm3kD12octZrNnDc28CvHQ7UEfJ4=";
+        };
+      });
+
       # ValueError: The operation 'azure.mgmt.devtestlabs.operations#VirtualMachinesOperations.delete' is invalid.
       azure-mgmt-devtestlabs =
         overrideAzureMgmtPackage super.azure-mgmt-devtestlabs "4.0.0" "zip"
@@ -180,9 +200,14 @@ let
           "sha256-05PUV8ouAKq/xhGxVEWIzDop0a7WDTV5mGVSC4sv9P4=";
 
       # ImportError: cannot import name 'AdvancedThreatProtectionName' from 'azure.mgmt.sql.models'
-      azure-mgmt-sql =
-        overrideAzureMgmtPackage super.azure-mgmt-sql "4.0.0b17" "tar.gz"
-          "sha256-i9VNbYJ3TgzURbtYYrXw+ez4ubK7BH39/EIL5kqb9Xg=";
+      azure-mgmt-sql = super.azure-mgmt-sql.overridePythonAttrs (attrs: rec {
+        version = "4.0.0b20";
+        src = fetchPypi {
+          pname = "azure_mgmt_sql"; # Different from src.pname in the original package.
+          inherit version;
+          hash = "sha256-mphqHUet4AhmL8aUoRbrGOjbookCHR3Ex+unpOq7aQM=";
+        };
+      });
 
       # ValueError: The operation 'azure.mgmt.sqlvirtualmachine.operations#SqlVirtualMachinesOperations.begin_create_or_update' is invalid.
       azure-mgmt-sqlvirtualmachine =
