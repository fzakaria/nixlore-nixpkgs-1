From: "mlyxshi" <mlyxdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add systemd-resolved when `boot.initrd.systemd.network` is enabled
Date: Wed, 03 Apr 2024 03:33:55 +0000
Message-ID: <301142.patch.4841349d1259@nixpkgs.nixlore.dev>
In-Reply-To: <301142@nixpkgs.nixlore.dev>
References: <301142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301142/commits/4841349d1259e5d7f216ec122425002374d23135
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 9b0d750d12ce..9e7368ec4f4f 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -2976,6 +2976,7 @@ let
         "systemd-networkd.service"
         "systemd-networkd.socket"
         "systemd-network-generator.service"
+        "systemd-resolved.service"
         "network-online.target"
         "network-pre.target"
         "network.target"
@@ -2985,7 +2986,9 @@ let
         "remote-fs.target"
       ];
       systemd.users.systemd-network = {};
+      systemd.users.systemd-resolve = {};
       systemd.groups.systemd-network = {};
+      systemd.groups.systemd-resolve = {};
 
       systemd.contents."/etc/systemd/networkd.conf" = renderConfig cfg.config;
 
@@ -2995,6 +2998,10 @@ let
       systemd.sockets.systemd-networkd = {
         wantedBy = [ "initrd.target" ];
       };
+      systemd.services.systemd-resolved = {
+        wantedBy = ["initrd.target"];
+        serviceConfig.ExecStartPre = "-+/bin/ln -s /run/systemd/resolve/resolv.conf /etc/resolv.conf";
+      };
 
       systemd.services.systemd-network-generator.wantedBy = [ "sysinit.target" ];
 
@@ -3002,6 +3009,7 @@ let
         "${config.boot.initrd.systemd.package}/lib/systemd/systemd-networkd"
         "${config.boot.initrd.systemd.package}/lib/systemd/systemd-networkd-wait-online"
         "${config.boot.initrd.systemd.package}/lib/systemd/systemd-network-generator"
+        "${config.boot.initrd.systemd.package}/lib/systemd/systemd-resolved"
       ];
       kernelModules = [ "af_packet" ];
 
