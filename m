From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] Update formatting
Date: Sun, 10 Dec 2023 01:07:39 +0000
Message-ID: <273241.patch.e5bdd4bcc90d@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241/commits/e5bdd4bcc90d53e166e0f196cca491169fea672d
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/sysbox.nix | 58 ++++++++++++-------------
 1 file changed, 29 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/virtualisation/sysbox.nix b/nixos/modules/virtualisation/sysbox.nix
index 57b5f333c82e..10ffc75b2e91 100644
--- a/nixos/modules/virtualisation/sysbox.nix
+++ b/nixos/modules/virtualisation/sysbox.nix
@@ -26,45 +26,45 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
-      systemd.services.sysbox-mgr = {
-        description = "Sysbox Manager Service";
-        wantedBy = [ "multi-user.target" ];
+    systemd.services.sysbox-mgr = {
+      description = "Sysbox Manager Service";
+      wantedBy = [ "multi-user.target" ];
 
-        path = [ pkgs.rsync pkgs.kmod pkgs.iptables ];
-        script = "${sysbox}/bin/sysbox-mgr";
+      path = [ pkgs.rsync pkgs.kmod pkgs.iptables ];
+      script = "${sysbox}/bin/sysbox-mgr";
 
-        preStart = ''
-          mkdir /sbin || true
-          cp ${pkgs.iptables}/bin/* /sbin || true
-        '';
+      preStart = ''
+        mkdir /sbin || true
+        cp ${pkgs.iptables}/bin/* /sbin || true
+      '';
 
-        serviceConfig = {
-          User = "root";
-          Group = "root";
-        };
+      serviceConfig = {
+        User = "root";
+        Group = "root";
       };
+    };
 
-      systemd.services.sysbox-fs = {
-        description = "Sysbox FileSystem Service";
-        wantedBy = [ "multi-user.target" ];
+    systemd.services.sysbox-fs = {
+      description = "Sysbox FileSystem Service";
+      wantedBy = [ "multi-user.target" ];
 
-        path = [ pkgs.rsync pkgs.kmod pkgs.fuse pkgs.iptables ];
-        script = "${sysbox}/bin/sysbox-fs";
+      path = [ pkgs.rsync pkgs.kmod pkgs.fuse pkgs.iptables ];
+      script = "${sysbox}/bin/sysbox-fs";
 
-        serviceConfig = {
-          User = "root";
-          Group = "root";
-        };
+      serviceConfig = {
+        User = "root";
+        Group = "root";
       };
+    };
 
-      virtualisation.docker.extraOptions = pkgs.lib.mkForce ''--add-runtime=sysbox=${cfg.package}/bin/sysbox-runc'';
+    virtualisation.docker.extraOptions = pkgs.lib.mkForce ''--add-runtime=sysbox=${cfg.package}/bin/sysbox-runc'';
 
-      security.unprivilegedUsernsClone = true;
+    security.unprivilegedUsernsClone = true;
 
-      assertions = [
-        { assertion = !virtualisation.docker.enable or virtualisation.podman.enable;
-          message = "Sysbox require docker to be functional";
-        }
-      ];
+    assertions = [
+      { assertion = !virtualisation.docker.enable or virtualisation.podman.enable;
+        message = "Sysbox require docker to be functional";
+      }
+    ];
   };
 }
