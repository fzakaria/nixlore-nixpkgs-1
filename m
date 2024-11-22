From: "Oleg Kaminskiy" <157854055+ReLoneR1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapret.nix - iplist
Date: Fri, 22 Nov 2024 15:29:13 +0000
Message-ID: <358168.patch.ad1f550797f3@nixpkgs.nixlore.dev>
In-Reply-To: <358168@nixpkgs.nixlore.dev>
References: <358168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358168/commits/ad1f550797f3f7fab1d47f4309962a60001b7990
X-GitHub-Login: ReLoneR1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zapret.nix | 24 ++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index 53309b046931..a196f4115957 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -7,14 +7,18 @@
 let
   cfg = config.services.zapret;
 
-  whitelist = lib.optionalString (
-    cfg.whitelist != null
-  ) "--hostlist ${pkgs.writeText "zapret-whitelist" (lib.concatStringsSep "\n" cfg.whitelist)}";
+  whitelist = 
+    lib.optionalString ( cfg.whitelist != null ) 
+      "--hostlist ${pkgs.writeText "zapret-whitelist" (lib.concatStringsSep "\n" cfg.whitelist)}";
 
   blacklist =
     lib.optionalString (cfg.blacklist != null)
       "--hostlist-exclude ${pkgs.writeText "zapret-blacklist" (lib.concatStringsSep "\n" cfg.blacklist)}";
 
+  iplist = 
+    lib.optionalString (cfg.iplist != null)
+      "--ipset ${pkgs.writeText "zapret-iplist" (lib.concatStringsSep "\n" cfg.iplist)}";
+
   ports = if cfg.httpSupport then "80,443" else "443";
 in
 {
@@ -72,6 +76,18 @@ in
         If neither are specified, then bypass all domains.
       '';
     };
+    iplist = lib.mkOption {
+      default = null;
+      type = with lib.types; nullOr (listOf str);
+      example = ''
+        [
+          "34.0.197.81"
+        ]
+      '';
+      description = ''
+        Specify an ipset include filer
+      '';
+    };
     qnum = lib.mkOption {
       default = 200;
       type = lib.types.int;
@@ -117,7 +133,7 @@ in
           wantedBy = [ "multi-user.target" ];
           after = [ "network.target" ];
           serviceConfig = {
-            ExecStart = "${cfg.package}/bin/nfqws --pidfile=/run/nfqws.pid ${lib.concatStringsSep " " cfg.params} ${whitelist} ${blacklist} --qnum=${toString cfg.qnum}";
+            ExecStart = "${cfg.package}/bin/nfqws --pidfile=/run/nfqws.pid ${lib.concatStringsSep " " cfg.params} ${whitelist} ${blacklist} ${iplist} --qnum=${toString cfg.qnum}";
             Type = "simple";
             PIDFile = "/run/nfqws.pid";
             Restart = "always";
