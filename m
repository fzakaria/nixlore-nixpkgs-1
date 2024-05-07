From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/clash-verge: format & cleanup
Date: Tue, 07 May 2024 15:34:56 +0000
Message-ID: <309868.patch.43eb5934f9e7@nixpkgs.nixlore.dev>
In-Reply-To: <309868@nixpkgs.nixlore.dev>
References: <309868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309868/commits/43eb5934f9e791b0f1a6dcef8de88cdb0c48d7d8
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/clash-verge.nix | 52 ++++++++++++++------------
 1 file changed, 29 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
index 1101174316df..70d8921e7631 100644
--- a/nixos/modules/programs/clash-verge.nix
+++ b/nixos/modules/programs/clash-verge.nix
@@ -1,37 +1,43 @@
-{ config, lib, pkgs, ... }:
-
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.clash-verge;
+in
 {
   options.programs.clash-verge = {
     enable = lib.mkEnableOption "Clash Verge";
-    package = lib.mkPackageOption pkgs "clash-verge" {};
+    package = lib.mkPackageOption pkgs "clash-verge" { };
     autoStart = lib.mkEnableOption "Clash Verge auto launch";
     tunMode = lib.mkEnableOption "Clash Verge TUN mode";
     serviceMode = lib.mkEnableOption "Clash Verge service mode, exclusive to `clash-verge-rev`";
   };
 
-  config =
-    let
-      cfg = config.programs.clash-verge;
-    in
-    lib.mkIf cfg.enable {
-
-      environment.systemPackages = [
-        cfg.package
-        (lib.mkIf cfg.autoStart (pkgs.makeAutostartItem {
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages =
+      [ cfg.package ]
+      ++ lib.optional cfg.autoStart (
+        pkgs.makeAutostartItem {
           name = "clash-verge";
           package = cfg.package;
-        }))
-      ];
+        }
+      );
 
-      security.wrappers.clash-verge = lib.mkIf cfg.tunMode {
-        owner = "root";
-        group = "root";
-        capabilities = "cap_net_bind_service,cap_net_admin=+ep";
-        source = "${lib.getExe cfg.package}";
-      };
-
-      systemd.packages = lib.mkIf cfg.serviceMode [cfg.package];
+    security.wrappers.clash-verge = lib.mkIf cfg.tunMode {
+      owner = "root";
+      group = "root";
+      capabilities = "cap_net_bind_service,cap_net_admin=+ep";
+      source = "${lib.getExe cfg.package}";
     };
 
-  meta.maintainers = with lib.maintainers; [ zendo Guanran928 ];
+    systemd.packages = lib.mkIf cfg.serviceMode [ cfg.package ];
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    zendo
+    Guanran928
+  ];
 }
