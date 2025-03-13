From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.bind: run named-checkconf on config file
Date: Thu, 13 Mar 2025 00:47:21 +0000
Message-ID: <389403.patch.262885a541d7@nixpkgs.nixlore.dev>
In-Reply-To: <389403@nixpkgs.nixlore.dev>
References: <389403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389403/commits/262885a541d702c9c4e23b1a463f1c366e01be16
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 96 +++++++++++-----------
 1 file changed, 49 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 39829eaa77ef..9815152a3790 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -49,54 +49,56 @@ let
     };
   };
 
-  confFile = pkgs.writeText "named.conf"
-    ''
-      include "/etc/bind/rndc.key";
-      controls {
-        inet 127.0.0.1 allow {localhost;} keys {"rndc-key";};
-      };
-
-      acl cachenetworks { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.cacheNetworks} };
-      acl badnetworks { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.blockedNetworks} };
-
-      options {
-        listen-on { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.listenOn} };
-        listen-on-v6 { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.listenOnIpv6} };
-        allow-query-cache { cachenetworks; };
-        blackhole { badnetworks; };
-        forward ${cfg.forward};
-        forwarders { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.forwarders} };
-        directory "${cfg.directory}";
-        pid-file "/run/named/named.pid";
-        ${cfg.extraOptions}
-      };
+  confFile = pkgs.writeTextFile { 
+      name = "named.conf";
+      checkPhase = ''${bindPkg}/bin/named-checkconf -z $target'';
+      text = ''
+        include "/etc/bind/rndc.key";
+        controls {
+          inet 127.0.0.1 allow {localhost;} keys {"rndc-key";};
+        };
 
-      ${cfg.extraConfig}
-
-      ${ lib.concatMapStrings
-          ({ name, file, master ? true, slaves ? [], masters ? [], allowQuery ? [], extraConfig ? "" }:
-            ''
-              zone "${name}" {
-                type ${if master then "master" else "slave"};
-                file "${file}";
-                ${ if master then
-                   ''
-                     allow-transfer {
-                       ${lib.concatMapStrings (ip: "${ip};\n") slaves}
-                     };
-                   ''
-                   else
-                   ''
-                     masters {
-                       ${lib.concatMapStrings (ip: "${ip};\n") masters}
-                     };
-                   ''
-                }
-                allow-query { ${lib.concatMapStrings (ip: "${ip}; ") allowQuery}};
-                ${extraConfig}
-              };
-            '')
-          (lib.attrValues cfg.zones) }
+        acl cachenetworks { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.cacheNetworks} };
+        acl badnetworks { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.blockedNetworks} };
+  
+        options {
+          listen-on { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.listenOn} };
+          listen-on-v6 { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.listenOnIpv6} };
+          allow-query-cache { cachenetworks; };
+          blackhole { badnetworks; };
+          forward ${cfg.forward};
+          forwarders { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.forwarders} };
+          directory "${cfg.directory}";
+          pid-file "/run/named/named.pid";
+          ${cfg.extraOptions}
+        };
+  
+        ${cfg.extraConfig}
+  
+        ${ lib.concatMapStrings
+            ({ name, file, master ? true, slaves ? [], masters ? [], allowQuery ? [], extraConfig ? "" }:
+              ''
+                zone "${name}" {
+                  type ${if master then "master" else "slave"};
+                  file "${file}";
+                  ${ if master then
+                     ''
+                       allow-transfer {
+                         ${lib.concatMapStrings (ip: "${ip};\n") slaves}
+                       };
+                     ''
+                     else
+                     ''
+                       masters {
+                         ${lib.concatMapStrings (ip: "${ip};\n") masters}
+                       };
+                     ''
+                  }
+                  allow-query { ${lib.concatMapStrings (ip: "${ip}; ") allowQuery}};
+                  ${extraConfig}
+                };
+              '')
+            (lib.attrValues cfg.zones) }
     '';
 
 in
