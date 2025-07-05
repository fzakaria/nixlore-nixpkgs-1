From: "jason" <jason@whydoesnothing.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/cloud-ddns: add service module
Date: Sat, 05 Jul 2025 18:08:21 +0000
Message-ID: <422757.patch.037701508613@nixpkgs.nixlore.dev>
In-Reply-To: <422757@nixpkgs.nixlore.dev>
References: <422757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422757/commits/03770150861357ee62fdecd4e57871412a6b7300
X-GitHub-Login: jason-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/cloud-ddns: add service module

Update nixos/modules/services/networking/cloud-ddns.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update nixos/modules/services/networking/cloud-ddns.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update nixos/modules/services/networking/cloud-ddns.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update nixos/modules/services/networking/cloud-ddns.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

nixos/cloud-ddns: add service module
---
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/cloud-ddns.nix        | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 nixos/modules/services/networking/cloud-ddns.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1877ccb20044..6f82d7afdf0f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1091,6 +1091,7 @@
   ./services/networking/chisel-server.nix
   ./services/networking/cjdns.nix
   ./services/networking/clatd.nix
+  ./services/networking/cloud-ddns.nix
   ./services/networking/cloudflare-dyndns.nix
   ./services/networking/cloudflare-warp.nix
   ./services/networking/cloudflared.nix
diff --git a/nixos/modules/services/networking/cloud-ddns.nix b/nixos/modules/services/networking/cloud-ddns.nix
new file mode 100644
index 000000000000..30d1059f67fc
--- /dev/null
+++ b/nixos/modules/services/networking/cloud-ddns.nix
@@ -0,0 +1,45 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.cloud-ddns;
+in
+{
+  options.services.cloud-ddns = {
+    enable = lib.mkEnableOption "cloud-ddns, a simple DDNS server for Cloud API DNS updates";
+
+    package = lib.mkPackageOption pkgs "cloud-ddns" { };
+
+    ipAddr = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = "IP address to bind to.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8080;
+      description = "Port to bind to.";
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.cloud-ddns = {
+      description = "Cloud DDNS service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} ${cfg.ipAddr} ${toString cfg.port}";
+        Restart = "always";
+      };
+    };
+  };
+  meta.maintainers = with lib.maintainers; [
+    jason-m
+  ];
+}
