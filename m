From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/emulationstation: init module
Date: Sun, 19 Jan 2025 18:09:09 +0000
Message-ID: <375123.patch.42e52c221ff9@nixpkgs.nixlore.dev>
In-Reply-To: <375123@nixpkgs.nixlore.dev>
References: <375123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375123/commits/42e52c221ff9b045af82e6451d17fcb4735a6f2a
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/emulationstation.nix | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 nixos/modules/services/x11/desktop-managers/emulationstation.nix

diff --git a/nixos/modules/services/x11/desktop-managers/emulationstation.nix b/nixos/modules/services/x11/desktop-managers/emulationstation.nix
new file mode 100644
index 000000000000..46e5baee6121
--- /dev/null
+++ b/nixos/modules/services/x11/desktop-managers/emulationstation.nix
@@ -0,0 +1,48 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+  cfg = config.services.xserver.desktopManager.emulationstation;
+
+in
+{
+  options.services.xserver.desktopManager.emulationstation = {
+    enable = mkEnableOption "EmulationStation";
+
+    package = mkPackageOption pkgs "emulationstation" {
+      example = "emulationstation";
+    };
+
+    extraArgs = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [
+        "--force-kiosk"
+        "--debug"
+      ];
+      description = "Extra arguments to pass to EmulationStation.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.xserver.desktopManager.session = [
+      {
+        name = "EmulationStation";
+        start = ''
+          ${cfg.package}/bin/emulationstation -f ${escapeShellArgs cfg.extraArgs} &
+          waitPID=$!
+        '';
+      }
+    ];
+
+    environment.systemPackages = [ cfg.package ];
+  };
+
+  meta.maintainers = with maintainers; [ hlad ];
+}
