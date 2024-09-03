From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wstunnel: the ping frequency can now also be configured for the server
Date: Tue, 03 Sep 2024 10:51:39 +0000
Message-ID: <339232.patch.20291241fdb8@nixpkgs.nixlore.dev>
In-Reply-To: <339232@nixpkgs.nixlore.dev>
References: <339232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339232/commits/20291241fdb8fd44961d44f6df51929b507d1fe3
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/erebe/wstunnel/pull/338
---
 nixos/modules/services/networking/wstunnel.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
index 941e3e7366de..c05e00809357 100644
--- a/nixos/modules/services/networking/wstunnel.nix
+++ b/nixos/modules/services/networking/wstunnel.nix
@@ -48,6 +48,13 @@ let
       };
     };
 
+    # The original argument name `websocketPingFrequency` is a misnomer, as the frequency is the inverse of the interval.
+    websocketPingInterval = lib.mkOption {
+      description = "Frequency at which the client will send websocket ping to the server.";
+      type = lib.types.nullOr lib.types.ints.unsigned;
+      default = null;
+    };
+
     loggingLevel = lib.mkOption {
       description = ''
         Passed to --log-lvl
@@ -232,13 +239,6 @@ let
           default = true;
         };
 
-        # The original argument name `websocketPingFrequency` is a misnomer, as the frequency is the inverse of the interval.
-        websocketPingInterval = lib.mkOption {
-          description = "Frequency at which the client will send websocket ping to the server.";
-          type = lib.types.nullOr lib.types.ints.unsigned;
-          default = null;
-        };
-
         upgradeCredentials = lib.mkOption {
           description = ''
             Use these credentials to authenticate during the HTTP upgrade request
@@ -321,6 +321,7 @@ let
                   tls-certificate =
                     if useACMEHost != null then "${certConfig.directory}/fullchain.pem" else "${tlsCertificate}";
                   tls-private-key = if useACMEHost != null then "${certConfig.directory}/key.pem" else "${tlsKey}";
+                  websocket-ping-frequency-sec = websocketPingInterval;
                 } extraArgs
               )
             } \
