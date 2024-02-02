From: "jerrita" <je5r1ta@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/miniupnpd: add options for upnp_table_name and upnp_nat_table_name
Date: Fri, 02 Feb 2024 15:07:52 +0000
Message-ID: <285816.patch.d46902fcb2c4@nixpkgs.nixlore.dev>
In-Reply-To: <285816@nixpkgs.nixlore.dev>
References: <285816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285816/commits/d46902fcb2c47b4fcedfc29faf9d4af3a957f8cd
X-GitHub-Login: jerrita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/miniupnpd.nix | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/miniupnpd.nix b/nixos/modules/services/networking/miniupnpd.nix
index 116298dc6b1d..2af52d5e2094 100644
--- a/nixos/modules/services/networking/miniupnpd.nix
+++ b/nixos/modules/services/networking/miniupnpd.nix
@@ -14,8 +14,8 @@ let
     '') cfg.internalIPs}
 
     ${lib.optionalString (firewall == "nftables") ''
-      upnp_table_name=miniupnpd
-      upnp_nat_table_name=miniupnpd
+      upnp_table_name=${cfg.upnpTableName}
+      upnp_nat_table_name=${cfg.upnpNatTableName}
     ''}
 
     ${cfg.appendConfig}
@@ -55,6 +55,22 @@ in
         '';
       };
 
+      upnpTableName = mkOption {
+        default = "miniupnpd";
+        type = types.str;
+        description = lib.mdDoc ''
+          upnp_table_name for nftables.
+        '';
+      };
+
+      upnpNatTableName = mkOption {
+        default = "miniupnpd";
+        type = types.str;
+        description = lib.mdDoc ''
+          upnp_nat_table_name for nftables.
+        '';
+      };
+
       appendConfig = mkOption {
         type = types.lines;
         default = "";
