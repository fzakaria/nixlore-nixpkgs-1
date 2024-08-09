From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] azure-common: fix unsupported attribute
Date: Fri, 09 Aug 2024 17:55:25 +0000
Message-ID: <333508.patch.85fcdad66cf5@nixpkgs.nixlore.dev>
In-Reply-To: <333508@nixpkgs.nixlore.dev>
References: <333508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333508/commits/85fcdad66cf53a416426660ed47ab2979c85828c
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-common.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
index 430e076d354a..b2cf5c943693 100644
--- a/nixos/modules/virtualisation/azure-common.nix
+++ b/nixos/modules/virtualisation/azure-common.nix
@@ -12,9 +12,10 @@ in
     };
   };
 
-  imports = [ ../profiles/headless.nix ];
-
-  require = [ ./azure-agent.nix ];
+  imports = [ 
+    ../profiles/headless.nix 
+    ./azure-agent.nix
+  ];
 
   config = let
     mlxDrivers = [ "mlx4_en" "mlx4_core" "mlx5_core" ];
