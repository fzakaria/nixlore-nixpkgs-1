From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/goldwarden: init very simple NixOS module
Date: Mon, 19 Feb 2024 17:47:28 +0000
Message-ID: <289997.patch.e93f30b72683@nixpkgs.nixlore.dev>
In-Reply-To: <289997@nixpkgs.nixlore.dev>
References: <289997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289997/commits/e93f30b72683208828cb422ec3f76e54557be547
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix         |  1 +
 nixos/modules/programs/goldwarden.nix | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 nixos/modules/programs/goldwarden.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index af26e31b1cbf..c43adecae018 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -191,6 +191,7 @@
   ./programs/gnome-disks.nix
   ./programs/gnome-terminal.nix
   ./programs/gnupg.nix
+  ./programs/goldwarden.nix
   ./programs/gpaste.nix
   ./programs/gphoto2.nix
   ./programs/haguichi.nix
diff --git a/nixos/modules/programs/goldwarden.nix b/nixos/modules/programs/goldwarden.nix
new file mode 100644
index 000000000000..7d7e78cd5889
--- /dev/null
+++ b/nixos/modules/programs/goldwarden.nix
@@ -0,0 +1,22 @@
+{ lib, config, pkgs, ... }:
+let cfg = config.programs.goldwarden;
+in
+{
+  options.programs.goldwarden = {
+    enable = lib.mkEnableOption "Goldwarden";
+    package = lib.mkPackageOption pkgs "goldwarden" {};
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    programs.firefox.nativeMessagingHosts.packages = [ cfg.package ];
+
+    # see: https://github.com/quexten/goldwarden/blob/main/cmd/setup_linux.go
+    systemd.user.services.goldwarden = {
+      description = "Goldwarden daemon";
+      wantedBy = [ "graphical-session.target" ];
+      after = [ "graphical-session.target" ];
+      serviceConfig.ExecStart = "${lib.getExe cfg.package} daemonize";
+    };
+  };
+}
