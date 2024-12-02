From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/53] nixos/networking.nat.iptables: fmt
Date: Mon, 02 Dec 2024 23:41:30 +0000
Message-ID: <361256.patch.8daad846a4f9@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/8daad846a4f9e035cd550e82103a9495a4f16dff
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/nat-iptables.nix      | 62 ++++++++++---------
 1 file changed, 32 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/networking/nat-iptables.nix b/nixos/modules/services/networking/nat-iptables.nix
index 0d0beb5dd37f..cd1d240167b3 100644
--- a/nixos/modules/services/networking/nat-iptables.nix
+++ b/nixos/modules/services/networking/nat-iptables.nix
@@ -214,36 +214,38 @@ in
 
   };
 
-  config = lib.mkIf (!config.networking.nftables.enable) (lib.mkMerge [
-    ({ networking.firewall.extraCommands = lib.mkBefore flushNat; })
-    (lib.mkIf config.networking.nat.enable {
-
-      networking.firewall = lib.mkIf config.networking.firewall.enable {
-        extraCommands = setupNat;
-        extraStopCommands = flushNat;
-      };
-
-      systemd.services = lib.mkIf (!config.networking.firewall.enable) {
-        nat = {
-          description = "Network Address Translation";
-          wantedBy = [ "network.target" ];
-          after = [
-            "network-pre.target"
-            "systemd-modules-load.service"
-          ];
-          path = [ config.networking.firewall.package ];
-          unitConfig.ConditionCapability = "CAP_NET_ADMIN";
-
-          serviceConfig = {
-            Type = "oneshot";
-            RemainAfterExit = true;
-          };
-
-          script = flushNat + setupNat;
+  config = lib.mkIf (!config.networking.nftables.enable) (
+    lib.mkMerge [
+      ({ networking.firewall.extraCommands = lib.mkBefore flushNat; })
+      (lib.mkIf config.networking.nat.enable {
+
+        networking.firewall = lib.mkIf config.networking.firewall.enable {
+          extraCommands = setupNat;
+          extraStopCommands = flushNat;
+        };
 
-          postStop = flushNat;
+        systemd.services = lib.mkIf (!config.networking.firewall.enable) {
+          nat = {
+            description = "Network Address Translation";
+            wantedBy = [ "network.target" ];
+            after = [
+              "network-pre.target"
+              "systemd-modules-load.service"
+            ];
+            path = [ config.networking.firewall.package ];
+            unitConfig.ConditionCapability = "CAP_NET_ADMIN";
+
+            serviceConfig = {
+              Type = "oneshot";
+              RemainAfterExit = true;
+            };
+
+            script = flushNat + setupNat;
+
+            postStop = flushNat;
+          };
         };
-      };
-    })
-  ]);
+      })
+    ]
+  );
 }
