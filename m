From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/firewall: generalize "commonOptions"
Date: Sun, 04 May 2025 09:00:09 +0000
Message-ID: <404072.patch.3d8f251990c0@nixpkgs.nixlore.dev>
In-Reply-To: <404072@nixpkgs.nixlore.dev>
References: <404072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404072/commits/3d8f251990c059de58b03451ba183efb7d492ca8
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generalize "commonOptions" so that they can be for both incoming and
outgoing connections. This will be used in a subsequent commit.
---
 .../modules/services/networking/firewall.nix  | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 95308c2a9cfc..3d39d9bf6170 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -10,7 +10,7 @@ let
 
   canonicalizePortList = ports: lib.unique (builtins.sort builtins.lessThan ports);
 
-  commonOptions = {
+  commonOptions = direction: {
     allowedTCPPorts = lib.mkOption {
       type = lib.types.listOf lib.types.port;
       default = [ ];
@@ -20,7 +20,7 @@ let
         80
       ];
       description = ''
-        List of TCP ports on which incoming connections are
+        List of TCP ports on which ${direction} connections are
         accepted.
       '';
     };
@@ -35,7 +35,7 @@ let
         }
       ];
       description = ''
-        A range of TCP ports on which incoming connections are
+        A range of TCP ports on which ${direction} connections are
         accepted.
       '';
     };
@@ -46,7 +46,8 @@ let
       apply = canonicalizePortList;
       example = [ 53 ];
       description = ''
-        List of open UDP ports.
+        List of UDP ports on which ${direction} packets are
+        accepted.
       '';
     };
 
@@ -60,11 +61,13 @@ let
         }
       ];
       description = ''
-        Range of open UDP ports.
+        A range of UDP ports on which ${direction} UDP packets are
+        accepted.
       '';
     };
   };
 
+  commonOptionsIncoming = commonOptions "incoming";
 in
 
 {
@@ -296,7 +299,7 @@ in
 
       interfaces = lib.mkOption {
         default = { };
-        type = with lib.types; attrsOf (submodule [ { options = commonOptions; } ]);
+        type = with lib.types; attrsOf (submodule [ { options = commonOptionsIncoming; } ]);
         description = ''
           Interface-specific open ports.
         '';
@@ -306,16 +309,16 @@ in
         internal = true;
         visible = false;
         default = {
-          default = lib.mapAttrs (name: value: cfg.${name}) commonOptions;
+          default = lib.mapAttrs (name: value: cfg.${name}) commonOptionsIncoming;
         }
         // cfg.interfaces;
-        type = with lib.types; attrsOf (submodule [ { options = commonOptions; } ]);
+        type = with lib.types; attrsOf (submodule [ { options = commonOptionsIncoming; } ]);
         description = ''
           All open ports.
         '';
       };
     }
-    // commonOptions;
+    // commonOptionsIncoming;
   };
 
   config = lib.mkIf cfg.enable {
