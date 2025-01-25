From: =?utf-8?q?Joshua_Kobsch=C3=A4tzki?= <kobschaetzki@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squid: add config validation
Date: Sat, 25 Jan 2025 17:37:35 +0000
Message-ID: <376759.patch.bb1993232d1a@nixpkgs.nixlore.dev>
In-Reply-To: <376759@nixpkgs.nixlore.dev>
References: <376759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376759/commits/bb1993232d1a03128793a625305291ff18f800da
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by NGINX config validation with pkgs.writers
---
 nixos/modules/services/networking/squid.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/squid.nix b/nixos/modules/services/networking/squid.nix
index 4865718b24f7..7bcbc0ec151f 100644
--- a/nixos/modules/services/networking/squid.nix
+++ b/nixos/modules/services/networking/squid.nix
@@ -6,8 +6,19 @@ let
 
   cfg = config.services.squid;
 
-
-  squidConfig = pkgs.writeText "squid.conf"
+  configWriter =
+    if cfg.validateConfig then
+      (
+        content:
+        pkgs.writers.makeScriptWriter {
+          check = "${cfg.package}/bin/squid -k parse -f";
+          interpreter = "${cfg.package}/bin/squid";
+        } "squid.conf" content
+      )
+    else
+      (content: pkgs.writeText "squid.conf" content);
+
+  squidConfig = configWriter
     (if cfg.configText != null then cfg.configText else
     ''
     #
@@ -111,6 +122,12 @@ in
         description = "Whether to run squid web proxy.";
       };
 
+      validateConfig = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Validate config syntax.";
+      };
+
       package = mkPackageOption pkgs "squid" { };
 
       proxyAddress = mkOption {
