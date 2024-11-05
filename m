From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix Ceph Mon
Date: Tue, 05 Nov 2024 06:30:58 +0000
Message-ID: <353763.patch.3a59719bbde6@nixpkgs.nixlore.dev>
In-Reply-To: <353763@nixpkgs.nixlore.dev>
References: <353763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353763/commits/3a59719bbde67b1e9206fc6f75c059e5654b2a2d
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add possibility to set : "mon.node1" = { "public_addr" = "10.10.10.1"; };
---
 nixos/modules/services/network-filesystems/ceph.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
index 5961731dbf44..2e011367ee59 100644
--- a/nixos/modules/services/network-filesystems/ceph.nix
+++ b/nixos/modules/services/network-filesystems/ceph.nix
@@ -230,8 +230,15 @@ in
       };
       package = lib.mkPackageOption pkgs "ceph" { };
       extraConfig = lib.mkOption {
-        type = with lib.types; attrsOf str;
+        type = with lib.types; attrsOf (attrsOf str);
         default = {};
+        example = lib.literalExpression ''
+          {
+            # This would create a section for a mon daemon named node1 and related
+            # configuration for it
+            "mon.node1" = { "public_addr" = "10.10.10.1"; };
+          };
+        '';
         description = ''
           Extra configuration to add to the monitor section.
         '';
