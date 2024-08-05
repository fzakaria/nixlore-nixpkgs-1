From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] fetch from dpl backend staging
Date: Mon, 05 Aug 2024 04:07:08 +0000
Message-ID: <332392.patch.bcfd8749dccb@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/bcfd8749dccbaca503abd0b7923c981df6735eb1
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 repo/modules/services/openmesh/xnode/admin.nix | 4 ++--
 systems/netboot.nix                            | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/repo/modules/services/openmesh/xnode/admin.nix b/repo/modules/services/openmesh/xnode/admin.nix
index dccf86f83300..6c78b1674a9d 100644
--- a/repo/modules/services/openmesh/xnode/admin.nix
+++ b/repo/modules/services/openmesh/xnode/admin.nix
@@ -14,7 +14,7 @@ in
 
     stateDir = mkOption {
       type = types.str;
-      default = "/var/lib/openmesh-xnode-admin";
+      default = "/var/lib/openmesh-xnode-admin/default.nix";
       description = "State storage directory.";
     };
 
@@ -32,7 +32,7 @@ in
 
     remoteDir = mkOption {
       type = types.str;
-      default = "openmesh.network/xnodes/functions";
+      default = "https://openmesh.network/xnodes/functions";
       description = "The remote repository to pull down a configuration from.";
     };
 
diff --git a/systems/netboot.nix b/systems/netboot.nix
index d5204f16656b..f35a05693654 100644
--- a/systems/netboot.nix
+++ b/systems/netboot.nix
@@ -18,6 +18,7 @@ let
           xnode = {
             admin = {
               enable = true;
+              remoteDir = "https://dpl-backend-staging.up.railway.app/xnodes/functions";
             };
           };
         };
