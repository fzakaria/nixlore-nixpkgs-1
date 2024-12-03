From: "williamvds" <william@williamvds.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] dnsmasq: pass through config file as an option
Date: Tue, 03 Dec 2024 21:54:36 +0000
Message-ID: <361571.patch.4bdf75f1cb5c@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571/commits/4bdf75f1cb5c2238482ec86b3dadfafb034a0900
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that the pihole module reuse it. pihole-ftl is a fork of dnsmasq and its
configuration file is compatible.
---
 nixos/modules/services/networking/dnsmasq.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index 92cd2c7caed7..b345b51d4bda 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -115,6 +115,12 @@ in
         '';
       };
 
+      configFile = lib.mkOption {
+        type = lib.types.package;
+        default = dnsmasqConf;
+        internal = true;
+      };
+
     };
 
   };
@@ -172,7 +178,7 @@ in
       serviceConfig = {
         Type = "dbus";
         BusName = "uk.org.thekelleys.dnsmasq";
-        ExecStart = "${dnsmasq}/bin/dnsmasq -k --enable-dbus --user=dnsmasq -C ${dnsmasqConf}";
+        ExecStart = "${dnsmasq}/bin/dnsmasq -k --enable-dbus --user=dnsmasq -C ${cfg.configFile}";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         PrivateTmp = true;
         ProtectSystem = true;
