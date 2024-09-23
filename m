From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/sing-box: add assertions for deprecated geoip and geosite options
Date: Mon, 23 Sep 2024 14:43:09 +0000
Message-ID: <343976.patch.45d60dfce54b@nixpkgs.nixlore.dev>
In-Reply-To: <343976@nixpkgs.nixlore.dev>
References: <343976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343976/commits/45d60dfce54b963db5a9f5648d06a00ea7152a48
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/sing-box.nix  | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
index f5ab12537e96..104c75c8105c 100644
--- a/nixos/modules/services/networking/sing-box.nix
+++ b/nixos/modules/services/networking/sing-box.nix
@@ -38,6 +38,27 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    assertions =
+      let
+        rules = cfg.settings.route.rules or [ ];
+      in
+      [
+        {
+          assertion = !lib.any (r: r ? source_geoip || r ? geoip) rules;
+          message = ''
+            Deprecated option `services.sing-box.settings.route.rules.*.{source_geoip,geoip}` is set.
+            See https://sing-box.sagernet.org/migration/#migrate-geoip-to-rule-sets for migration instructions.
+          '';
+        }
+        {
+          assertion = !lib.any (r: r ? geosite) rules;
+          message = ''
+            Deprecated option `services.sing-box.settings.route.rules.*.geosite` is set.
+            See https://sing-box.sagernet.org/migration/#migrate-geosite-to-rule-sets for migration instructions.
+          '';
+        }
+      ];
+
     systemd.packages = [ cfg.package ];
 
     systemd.services.sing-box = {
