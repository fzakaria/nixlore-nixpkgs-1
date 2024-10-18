From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/ntpd: Use StateDirectory instead of a preStart script
Date: Fri, 18 Oct 2024 21:14:10 +0000
Message-ID: <349633.patch.53bc9450bceb@nixpkgs.nixlore.dev>
In-Reply-To: <349633@nixpkgs.nixlore.dev>
References: <349633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349633/commits/53bc9450bceb1252177997e1f88e1b4087271a7e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ntp/ntpd.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/ntpd.nix b/nixos/modules/services/networking/ntp/ntpd.nix
index 4cc33fb007ed..ed7b5214f83e 100644
--- a/nixos/modules/services/networking/ntp/ntpd.nix
+++ b/nixos/modules/services/networking/ntp/ntpd.nix
@@ -13,10 +13,8 @@ let
 
   cfg = config.services.ntp;
 
-  stateDir = "/var/lib/ntp";
-
   configFile = pkgs.writeText "ntp.conf" ''
-    driftfile ${stateDir}/ntp.drift
+    driftfile /var/lib/ntp/ntp.drift
 
     restrict default ${toString cfg.restrictDefault}
     restrict -6 default ${toString cfg.restrictDefault}
@@ -143,7 +141,7 @@ in
       isSystemUser = true;
       group = "ntp";
       description = "NTP daemon user";
-      home = stateDir;
+      home = "/var/lib/ntp";
     };
     users.groups.ntp = { };
 
@@ -154,14 +152,10 @@ in
       wants = [ "time-sync.target" ];
       before = [ "time-sync.target" ];
 
-      preStart = ''
-        mkdir -m 0755 -p ${stateDir}
-        chown ntp ${stateDir}
-      '';
-
       serviceConfig = {
         ExecStart = "@${ntp}/bin/ntpd ntpd -g ${builtins.toString ntpFlags}";
         Type = "forking";
+        StateDirectory = "ntp";
       };
     };
 
