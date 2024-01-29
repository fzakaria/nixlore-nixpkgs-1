From: "octodi" <octodi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nist-feed: init module
Date: Mon, 29 Jan 2024 14:38:14 +0000
Message-ID: <284782.patch.c292f0826ef9@nixpkgs.nixlore.dev>
In-Reply-To: <284782@nixpkgs.nixlore.dev>
References: <284782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284782/commits/c292f0826ef9de5c5c6e149d4d83faf4ba95011d
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix        |  1 +
 nixos/modules/programs/nist-feed.nix | 47 ++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 nixos/modules/programs/nist-feed.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 00e6240f531d..3d1d4b39addd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -222,6 +222,7 @@
   ./programs/neovim.nix
   ./programs/nethoscope.nix
   ./programs/nexttrace.nix
+  ./programs/nist-feed.nix
   ./programs/nix-index.nix
   ./programs/nix-ld.nix
   ./programs/nm-applet.nix
diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
new file mode 100644
index 000000000000..03e3da3f3d34
--- /dev/null
+++ b/nixos/modules/programs/nist-feed.nix
@@ -0,0 +1,47 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.nist-feed;
+in
+{
+  options = {
+    programs.nist-feed = {
+      enable = mkEnableOption (mdDoc "NIST Feed notifies you about the newest published CVEs.");
+      package = mkPackageOption pkgs "nist-feed" { };
+      arguments = mkOption {
+        type = types.str;
+        default = "-l -s CRITICAL";
+        description = mdDoc ''lib.
+          Arguments to provide to NIST-Feed.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    systemd.user.services.nist-feed = {
+        wantedBy = [ "default.target" ];
+        description = "NIST-Feed service";
+        path = [ pkgs.curl pkgs.busybox ];
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = "${cfg.package}/bin/nist-feed ${cfg.arguments}";
+        };
+    };
+
+    systemd.user.timers.nist-feed = {
+        wantedBy = [ "default.target" ];
+        description = "NIST-Feed timer";
+        timerConfig = {
+          Unit = "nist-feed.service";
+          OnCalendar = "*:0/2";
+          Persistent = "true";
+        };
+    };
+  };
+
+  meta.maintainers = with maintainers; [octodi];
+}
