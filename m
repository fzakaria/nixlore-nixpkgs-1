From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] azure-cli: fix by pinning azure-mgmt-compute
Date: Mon, 14 Apr 2025 09:45:09 +0000
Message-ID: <398528.patch.ffb3badaaed9@nixpkgs.nixlore.dev>
In-Reply-To: <398528@nixpkgs.nixlore.dev>
References: <398528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398528/commits/ffb3badaaed984acb25265290646c7d4d935bd95
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/python-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
index a410f5c47161..1d960579b16e 100644
--- a/pkgs/by-name/az/azure-cli/python-packages.nix
+++ b/pkgs/by-name/az/azure-cli/python-packages.nix
@@ -154,6 +154,11 @@ let
         };
       });
 
+      # ModuleNotFoundError: No module named 'azure.mgmt.compute.v2024_07_01'
+      azure-mgmt-compute =
+        overrideAzureMgmtPackage super.azure-mgmt-compute "33.0.0" "tar.gz"
+          "sha256-o8wP5PCcjh01I8G/uSYg3+JjoKiTsKwToz1wV+nd3dI=";
+
       # ImportError: cannot import name 'ResourceSku' from 'azure.mgmt.eventgrid.models'
       azure-mgmt-eventgrid =
         overrideAzureMgmtPackage super.azure-mgmt-eventgrid "10.2.0b2" "zip"
