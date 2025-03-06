From: "M0ustach3" <37956764+M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] nixos/crowdsec: add openFirewall option
Date: Thu, 06 Mar 2025 15:40:34 +0000
Message-ID: <387625.patch.355de6570cba@nixpkgs.nixlore.dev>
In-Reply-To: <387625@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625/commits/355de6570cba9e67b8761b98747a84e7a2034d14
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/crowdsec.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index 1528cef54c87..faa284cff5c4 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -33,6 +33,8 @@ in
 
     autoUpdateService = mkEnableOption "Auto Hub Update";
 
+    openFirewall = mkEnableOption "opening the ports in the firewall";
+
     user = mkOption {
       type = types.str;
       description = "The user to run crowdsec as";
@@ -848,6 +850,11 @@ in
       };
 
       users.groups.${cfg.group} = lib.mapAttrs (name: lib.mkDefault) { };
+
+      networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
+        6060
+        8080
+      ];
     };
 
   meta = {
