From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/37] azure-cli: 2.71.0 -> 2.72.0
Date: Wed, 07 May 2025 06:45:59 +0000
Message-ID: <404857.patch.42b35e98c168@nixpkgs.nixlore.dev>
In-Reply-To: <404857@nixpkgs.nixlore.dev>
References: <404857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404857/commits/42b35e98c168781a208b31b5095bdb0f336b410a
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/package.nix         | 6 +++---
 pkgs/by-name/az/azure-cli/python-packages.nix | 5 -----
 2 files changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index 8d959f6e5e49..62bdf047b188 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -26,14 +26,14 @@
 }:
 
 let
-  version = "2.71.0";
+  version = "2.72.0";
 
   src = fetchFromGitHub {
     name = "azure-cli-${version}-src";
     owner = "Azure";
     repo = "azure-cli";
-    rev = "azure-cli-${version}";
-    hash = "sha256-vtuDgj3UJCmKxYg0OgG59ezQh7HlscNywz61BHDzJF8=";
+    tag = "azure-cli-${version}";
+    hash = "sha256-LuQhGrAYVgv+OH214A4xz4LV+xwIshNAH8nAlQL4mDc=";
   };
 
   # put packages that needs to be overridden in the py package scope
diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
index 1d960579b16e..a410f5c47161 100644
--- a/pkgs/by-name/az/azure-cli/python-packages.nix
+++ b/pkgs/by-name/az/azure-cli/python-packages.nix
@@ -154,11 +154,6 @@ let
         };
       });
 
-      # ModuleNotFoundError: No module named 'azure.mgmt.compute.v2024_07_01'
-      azure-mgmt-compute =
-        overrideAzureMgmtPackage super.azure-mgmt-compute "33.0.0" "tar.gz"
-          "sha256-o8wP5PCcjh01I8G/uSYg3+JjoKiTsKwToz1wV+nd3dI=";
-
       # ImportError: cannot import name 'ResourceSku' from 'azure.mgmt.eventgrid.models'
       azure-mgmt-eventgrid =
         overrideAzureMgmtPackage super.azure-mgmt-eventgrid "10.2.0b2" "zip"
