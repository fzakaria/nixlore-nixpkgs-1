From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] Add sysbox module
Date: Sun, 10 Dec 2023 01:07:35 +0000
Message-ID: <273241.patch.84bf71095ac1@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241/commits/84bf71095ac1d17cd08694e9c7a5bab1167ed086
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/virtualisation/sysbox.nix | 69 +++++++++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 nixos/modules/virtualisation/sysbox.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 820ce54ddeb6..d430ffaf932c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1522,6 +1522,7 @@
   ./virtualisation/cri-o.nix
   ./virtualisation/docker-rootless.nix
   ./virtualisation/docker.nix
+  ./virtualisation/sysbox.nix
   ./virtualisation/ecs-agent.nix
   ./virtualisation/hyperv-guest.nix
   ./virtualisation/incus.nix
diff --git a/nixos/modules/virtualisation/sysbox.nix b/nixos/modules/virtualisation/sysbox.nix
new file mode 100644
index 000000000000..e95d4da4b116
--- /dev/null
+++ b/nixos/modules/virtualisation/sysbox.nix
@@ -0,0 +1,69 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.virtualisation.sysbox;
+in
+
+{
+  ###### interface
+
+  options.virtualisation.sysbox = {
+    enable =
+      mkOption {
+        type = types.bool;
+        default = false;
+        description =
+          lib.mdDoc ''
+            This option enables sysbox
+          '';
+      };
+    };
+
+    package = mkPackageOption pkgs "sysbox" { };
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable (mkMerge [{
+      systemd.services.sysbox-mgr = {
+        description = "Sysbox Manager Service";
+        wantedBy = [ "multi-user.target" ];
+
+        path = [ pkgs.rsync pkgs.kmod pkgs.iptables ];
+        script = "${sysbox}/bin/sysbox-mgr";
+
+        preStart = ''
+          mkdir /sbin || true
+          cp ${pkgs.iptables}/bin/* /sbin || true
+        '';
+
+        serviceConfig = {
+          User = "root";
+          Group = "root";
+        };
+      };
+
+      systemd.services.sysbox-fs = {
+        description = "Sysbox FileSystem Service";
+        wantedBy = [ "multi-user.target" ];
+
+        path = [ pkgs.rsync pkgs.kmod pkgs.fuse pkgs.iptables ];
+        script = "${sysbox}/bin/sysbox-fs";
+
+        serviceConfig = {
+          User = "root";
+          Group = "root";
+        };
+      };
+
+      virtualisation.docker.extraOptions = pkgs.lib.mkForce ''--add-runtime=sysbox=${cfg.package}/bin/sysbox-runc'';
+
+      assertions = [
+        { assertion = !virtualisation.docker.enable or virtualisation.podman.enable;
+          message = "Sysbox require docker to be functional";
+        }
+      ];
+  ]);
+}
