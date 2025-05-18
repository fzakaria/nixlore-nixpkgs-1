From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/swww: init at 0.10.0-unstable-2025-05-27
Date: Sun, 18 May 2025 15:23:06 +0000
Message-ID: <408429.patch.3ecf6e0309b3@nixpkgs.nixlore.dev>
In-Reply-To: <408429@nixpkgs.nixlore.dev>
References: <408429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408429/commits/3ecf6e0309b3f06c84e1b3949cdc4d43d32a73d1
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb9d84e22fba070324361c8dffa48f1157a15699)

Co-authored-by: b3nj5m1n <b3nj4m1n@gmx.net>
---
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/services/wayland/swww.nix | 29 +++++++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 nixos/modules/services/wayland/swww.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4b17a2c89268..99bf66fa2116 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1498,6 +1498,7 @@
   ./services/video/wivrn.nix
   ./services/wayland/cage.nix
   ./services/wayland/hypridle.nix
+  ./services/wayland/swww.nix
   ./services/web-apps/actual.nix
   ./services/web-apps/agorakit.nix
   ./services/web-apps/akkoma.nix
diff --git a/nixos/modules/services/wayland/swww.nix b/nixos/modules/services/wayland/swww.nix
new file mode 100644
index 000000000000..9b5f9da280a2
--- /dev/null
+++ b/nixos/modules/services/wayland/swww.nix
@@ -0,0 +1,29 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.swww;
+in
+{
+  options.services.swww = {
+    enable = lib.mkEnableOption "wallpaper daemon";
+    package = lib.mkPackageOption pkgs "swww" { };
+  };
+
+  config.systemd.user.services.swww = lib.mkIf cfg.enable {
+    enable = true;
+    description = "swww wallpaper daemon";
+    requires = [ "graphical-session.target" ];
+    wantedBy = [ "graphical-session.target" ];
+    unitConfig = {
+      ConditionEnvironment = "WAYLAND_DISPLAY";
+    };
+    script = "${lib.getExe' cfg.package "swww-daemon"}";
+  };
+
+  meta.maintainers = with lib.maintainers; [ dtomvan ];
+}
