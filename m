From: "Nishimara" <admin@abdulakh.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] add mode option and update url to default config
Date: Wed, 17 Jul 2024 12:34:07 +0000
Message-ID: <327903.patch.4cb77d308c3e@nixpkgs.nixlore.dev>
In-Reply-To: <327903@nixpkgs.nixlore.dev>
References: <327903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327903/commits/4cb77d308c3e8e27dd0d6574fa206b21c9ea7202
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zapret.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index 999e7bd55b10..20706374385c 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -21,14 +21,14 @@ in
       default = "";
 
       example = ''
-        MODE="nfqws"
+        TPWS_OPT="--hostspell=HOST --split-http-req=method --split-pos=3 --oob"
         NFQWS_OPT_DESYNC="--dpi-desync-ttl=5"
       '';
 
       description = ''
         Rules for zapret to work. Run ```nix-shell -p zapret --command blockcheck``` to get values to pass here.
 
-        Config example can be found here https://github.com/bol-van/zapret/blob/master/config
+        Config example can be found here https://github.com/bol-van/zapret/blob/master/config.default
       '';
     };
 
@@ -51,6 +51,20 @@ in
         Disable or enable usage of IpV6 by zapret
       '';
     };
+
+    mode = mkOption {
+      type = types.enum [
+        "tpws"
+        "tpws-socks"
+        "nfqws"
+        "filter"
+        "custom"
+      ];
+      default = "tpws";
+      description = ''
+        Which mode zapret should use
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -84,6 +98,7 @@ in
 
         EnvironmentFile = pkgs.writeText "${cfg.package.pname}-environment" (concatStrings [
           ''
+            MODE=${cfg.mode}
             FWTYPE=${cfg.firewallType}
             DISABLE_IPV6=${if cfg.disableIpv6 then "1" else "0"}
 
