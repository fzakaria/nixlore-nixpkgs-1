From: "Alexander Ivanov" <saiv46.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/zapret: added initial nftables support
Date: Wed, 11 Dec 2024 18:45:43 +0000
Message-ID: <364313.patch.215a12e51ebb@nixpkgs.nixlore.dev>
In-Reply-To: <364313@nixpkgs.nixlore.dev>
References: <364313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364313/commits/215a12e51ebb8539c06231170902a1845a9e93a9
X-GitHub-Login: Saiv46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zapret.nix | 65 ++++++++++++++------
 1 file changed, 46 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index ee4177736496..684ceab09530 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -191,25 +191,52 @@ in
       }
 
       # Route system traffic via service for specified ports.
-      (lib.mkIf cfg.configureFirewall {
-        networking.firewall.extraCommands =
-          let
-            httpParams = lib.optionalString (
-              cfg.httpMode == "first"
-            ) "-m connbytes --connbytes-dir=original --connbytes-mode=packets --connbytes 1:6";
-
-            udpPorts = lib.concatStringsSep "," cfg.udpPorts;
-          in
-          ''
-            ip46tables -t mangle -I POSTROUTING -p tcp --dport 443 -m connbytes --connbytes-dir=original --connbytes-mode=packets --connbytes 1:6 -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass
-          ''
-          + lib.optionalString (cfg.httpSupport) ''
-            ip46tables -t mangle -I POSTROUTING -p tcp --dport 80 ${httpParams} -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass
-          ''
-          + lib.optionalString (cfg.udpSupport) ''
-            ip46tables -t mangle -A POSTROUTING -p udp -m multiport --dports ${udpPorts} -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass
-          '';
-      })
+      (lib.mkIf cfg.configureFirewall (
+        let
+          udpPorts = lib.concatStringsSep "," cfg.udpPorts;
+        in
+        lib.mkMerge [
+          (lib.mkIf config.networking.nftables.enable {
+            networking.nftables.tables.zapret = {
+              content =
+                let
+                  httpParams = lib.optionalString (cfg.httpMode == "first") "ct original packets 1-6";
+                in
+                ''
+                  chain POSTROUTING {
+                    type filter hook postrouting priority mangle;
+                    tcp dport 443 ct original packets 1-6 meta mark and 0x40000000 != 0x40000000 counter queue num ${qnum} bypass
+                ''
+                + lib.optionalString (cfg.httpSupport) ''
+                  tcp dport 80 ${httpParams} meta mark and 0x40000000 != 0x40000000 counter queue num ${qnum} bypass
+                ''
+                + lib.optionalString (cfg.udpSupport) ''
+                  udp dport { ${udpPorts} } meta mark and 0x40000000 != 0x40000000 counter queue num ${qnum} bypass
+                ''
+                + ''
+                  }
+                '';
+            };
+          })
+          (lib.mkIf (!config.networking.nftables.enable) {
+            networking.firewall.extraCommands =
+              let
+                httpParams = lib.optionalString (
+                  cfg.httpMode == "first"
+                ) "-m connbytes --connbytes-dir=original --connbytes-mode=packets --connbytes 1:6";
+              in
+              ''
+                ip46tables -t mangle -I POSTROUTING -p tcp --dport 443 -m connbytes --connbytes-dir=original --connbytes-mode=packets --connbytes 1:6 -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass
+              ''
+              + lib.optionalString (cfg.httpSupport) ''
+                ip46tables -t mangle -I POSTROUTING -p tcp --dport 80 ${httpParams} -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass
+              ''
+              + lib.optionalString (cfg.udpSupport) ''
+                ip46tables -t mangle -A POSTROUTING -p udp -m multiport --dports ${udpPorts} -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass
+              '';
+          })
+        ]
+      ))
     ]
   );
 
