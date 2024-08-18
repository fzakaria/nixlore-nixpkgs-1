From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/streamcontroller: init
Date: Sun, 18 Aug 2024 08:35:53 +0000
Message-ID: <335545.patch.fc8e88205b7a@nixpkgs.nixlore.dev>
In-Reply-To: <335545@nixpkgs.nixlore.dev>
References: <335545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335545/commits/fc8e88205b7a0ac3e2f409ccf35ca61a0e5ac9d6
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/programs/streamcontroller.nix | 22 +++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 nixos/modules/programs/streamcontroller.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1c3e47f0bdd9..9eef7dc234a4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -286,6 +286,7 @@
   ./programs/ssh.nix
   ./programs/starship.nix
   ./programs/steam.nix
+  ./programs/streamcontroller.nix
   ./programs/streamdeck-ui.nix
   ./programs/sysdig.nix
   ./programs/system-config-printer.nix
diff --git a/nixos/modules/programs/streamcontroller.nix b/nixos/modules/programs/streamcontroller.nix
new file mode 100644
index 000000000000..2f85d37625c8
--- /dev/null
+++ b/nixos/modules/programs/streamcontroller.nix
@@ -0,0 +1,22 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.streamcontroller;
+in
+{
+  options.programs.streamcontroller = {
+    enable = lib.mkEnableOption "StreamController";
+    package = lib.mkPackageOption pkgs "streamcontroller" { default = [ "streamcontroller" ]; };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.udev.packages = [ cfg.package ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ sifmelcara ];
+}
