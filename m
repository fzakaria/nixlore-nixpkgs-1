From: "Kosyrev Serge" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/network-filesystems/ceph.nix
Date: Fri, 19 Jan 2024 01:15:44 +0000
Message-ID: <281924.patch.68746bebb733@nixpkgs.nixlore.dev>
In-Reply-To: <281924@nixpkgs.nixlore.dev>
References: <281924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281924/commits/68746bebb733433cf0223f2181c76c2d896382ca
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @SuperSandro2000!

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../services/network-filesystems/ceph.nix     | 38 ++++++++-----------
 1 file changed, 15 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
index 9cfb0df2a9ed..2a32ecc09f33 100644
--- a/nixos/modules/services/network-filesystems/ceph.nix
+++ b/nixos/modules/services/network-filesystems/ceph.nix
@@ -56,30 +56,22 @@ let
     };
   };
 
-  osdActivationService =
-    let inherit (cfg.global) clusterName;
-    in
-    {
-      "ceph-osd-device-activation" =
-      {
-        enable = true;
-        description = "Ceph OSD activation service";
-        after = [ "network-online.target" "time-sync.target" "ceph-mon.target" ];
-        wants = [ "network-online.target" "time-sync.target" ];
-        path = with pkgs; [ lvm2 util-linux ];
-        serviceConfig = {
-          Environment = "CLUSTER=${clusterName}";
-          User = "root";
-          Group = "root";
-          ExecStart = ''
-            ${pkgs.ceph}/bin/ceph-volume lvm activate --all --no-systemd
-          '';
-          PrivateDevices = "no"; # osd needs disk access
-          RemainAfterExit = "yes";
-          Type = "oneshot";
-        };
-      };
+  osdActivationService."ceph-osd-device-activation" = {
+    enable = true;
+    description = "Ceph OSD activation service";
+    after = [ "network-online.target" "time-sync.target" "ceph-mon.target" ];
+    wants = [ "network-online.target" "time-sync.target" ];
+    path = with pkgs; [ lvm2 util-linux ];
+    serviceConfig = {
+      Environment = "CLUSTER=${cfg.global.clusterName}";
+      User = "root";
+      Group = "root";
+      ExecStart = "${pkgs.ceph}/bin/ceph-volume lvm activate --all --no-systemd";
+      PrivateDevices = "no"; # osd needs disk access
+      RemainAfterExit = "yes";
+      Type = "oneshot";
     };
+  };
 
   makeTarget = daemonType:
     {
