From: "Bill Gates" <me@theholytachanka.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added mindustry server module
Date: Sun, 14 Jul 2024 15:22:27 +0000
Message-ID: <327137.patch.5ec4e655d602@nixpkgs.nixlore.dev>
In-Reply-To: <327137@nixpkgs.nixlore.dev>
References: <327137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327137/commits/5ec4e655d6022fc378358ea56e936f4d19b4b853
X-GitHub-Login: ilovethensa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/mindustry.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 nixos/modules/misc/mindustry.nix

diff --git a/nixos/modules/misc/mindustry.nix b/nixos/modules/misc/mindustry.nix
new file mode 100644
index 000000000000..2f9d8785064d
--- /dev/null
+++ b/nixos/modules/misc/mindustry.nix
@@ -0,0 +1,41 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+with lib; let
+  cfg = config.services.mindustry-server;
+in {
+  options = {
+    services.mindustry-server = {
+      enable = mkEnableOption "Mindustry server";
+
+      package = mkPackageOption pkgs "mindustry-server" {};
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Open ports in the firewall for the mindustry server";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.mindustry = {
+      enable = true;
+      description = "Mindustry server";
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${pkgs.mindustry-server}/bin/mindustry-server host";
+        ExecStop = "pkill server-release.jar";
+      };
+      wantedBy = ["network.target"];
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [6567];
+      allowedUDPPorts = [6567];
+    };
+  };
+}
