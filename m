From: "Kosyrev Serge" <kosyrev.serge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ceph-osd-device-activation: a systemd service to trigger underlying LVM device activation
Date: Fri, 19 Jan 2024 01:15:43 +0000
Message-ID: <281924.patch.3edeb2f42803@nixpkgs.nixlore.dev>
In-Reply-To: <281924@nixpkgs.nixlore.dev>
References: <281924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281924/commits/3edeb2f42803f4074d3d3970c8636584d297233f
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/ceph.nix     | 28 ++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
index 222905223b59..9cfb0df2a9ed 100644
--- a/nixos/modules/services/network-filesystems/ceph.nix
+++ b/nixos/modules/services/network-filesystems/ceph.nix
@@ -56,6 +56,31 @@ let
     };
   };
 
+  osdActivationService =
+    let inherit (cfg.global) clusterName;
+    in
+    {
+      "ceph-osd-device-activation" =
+      {
+        enable = true;
+        description = "Ceph OSD activation service";
+        after = [ "network-online.target" "time-sync.target" "ceph-mon.target" ];
+        wants = [ "network-online.target" "time-sync.target" ];
+        path = with pkgs; [ lvm2 util-linux ];
+        serviceConfig = {
+          Environment = "CLUSTER=${clusterName}";
+          User = "root";
+          Group = "root";
+          ExecStart = ''
+            ${pkgs.ceph}/bin/ceph-volume lvm activate --all --no-systemd
+          '';
+          PrivateDevices = "no"; # osd needs disk access
+          RemainAfterExit = "yes";
+          Type = "oneshot";
+        };
+      };
+    };
+
   makeTarget = daemonType:
     {
       "ceph-${daemonType}" = {
@@ -379,7 +404,8 @@ in
         ++ optional cfg.mds.enable (makeServices "mds" cfg.mds.daemons)
         ++ optional cfg.osd.enable (makeServices "osd" cfg.osd.daemons)
         ++ optional cfg.rgw.enable (makeServices "rgw" cfg.rgw.daemons)
-        ++ optional cfg.mgr.enable (makeServices "mgr" cfg.mgr.daemons);
+        ++ optional cfg.mgr.enable (makeServices "mgr" cfg.mgr.daemons)
+        ++ optional cfg.osd.enable osdActivationService;
       in
         mkMerge services;
 
