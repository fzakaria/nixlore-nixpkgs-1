From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/common/acme: fix strict mode enablement
Date: Fri, 11 Dec 2026 17:30:24 +0000
Message-ID: <600920.patch.b8fc16c9b88b@nixpkgs.nixlore.dev>
In-Reply-To: <600920@nixpkgs.nixlore.dev>
References: <600920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600920/commits/b8fc16c9b88bf950df7f5d6ab2432bcac08a28a2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was never a feature in the JSON config, but instead a flag in the
argparser.
---
 nixos/tests/common/acme/server/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/common/acme/server/default.nix b/nixos/tests/common/acme/server/default.nix
index 9622b6487130..43447945e7ea 100644
--- a/nixos/tests/common/acme/server/default.nix
+++ b/nixos/tests/common/acme/server/default.nix
@@ -11,7 +11,6 @@
 # This negates the need for a DNS server for most testing. You can still specify
 # a custom nameserver/resolver if necessary for other reasons.
 {
-  config,
   pkgs,
   lib,
   nodes ? { },
@@ -30,7 +29,6 @@ let
     httpPort = 80;
     tlsPort = 443;
     ocspResponderURL = "http://${domain}:4002";
-    strict = true;
   };
 
   pebbleConfFile = pkgs.writeText "pebble.conf" (builtins.toJSON pebbleConf);
@@ -121,7 +119,12 @@ in
           # Required to bind on privileged ports.
           AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
 
-          ExecStart = "${pkgs.pebble}/bin/pebble -config ${pebbleConfFile}";
+          ExecStart = lib.escapeShellArgs [
+            (lib.getExe pkgs.pebble)
+            "-strict"
+            "-config"
+            pebbleConfFile
+          ];
         };
       };
     };
