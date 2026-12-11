From: "bitest" <20890141+bitest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aria2: fix aria2 module listen-port, dht-listen-port and firewall settings
Date: Fri, 11 Dec 2026 01:53:34 +0000
Message-ID: <600585.patch.49e14de721b3@nixpkgs.nixlore.dev>
In-Reply-To: <600585@nixpkgs.nixlore.dev>
References: <600585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600585/commits/49e14de721b319ceffc2b4846d7502e449993423
X-GitHub-Login: bitest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211015334.JdBkgB1GS5VMK8OVpliHP0dDYiEgHZInaK6jbt27vrM@z>

---
 nixos/modules/services/networking/aria2.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
index 23f69cd7e050..ae34e4ea667b 100644
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -70,8 +70,8 @@ in
         type = lib.types.bool;
         default = false;
         description = ''
-          Open listen and RPC ports found in `settings.listen-port` and
-          `settings.rpc-listen-port` options in the firewall.
+          Open TCP, DHT/UDP, and RPC ports configured by `settings.listen-port`,
+          `settings.dht-listen-port`, and `settings.rpc-listen-port`.
         '';
       };
       rpcSecretFile = lib.mkOption {
@@ -149,6 +149,16 @@ in
               description = "Enable JSON-RPC/XML-RPC server.";
             };
             listen-port = lib.mkOption {
+              type = with lib.types; listOf (attrsOf port);
+              default = [
+                {
+                  from = 6881;
+                  to = 6999;
+                }
+              ];
+              description = "Set TCP port number for BitTorrent downloads.";
+            };
+            dht-listen-port = lib.mkOption {
               type = with lib.types; listOf (attrsOf port);
               default = [
                 {
@@ -183,7 +193,8 @@ in
 
     # Need to open ports for proper functioning
     networking.firewall = lib.mkIf cfg.openPorts {
-      allowedUDPPortRanges = config.services.aria2.settings.listen-port;
+      allowedTCPPortRanges = config.services.aria2.settings.listen-port;
+      allowedUDPPortRanges = config.services.aria2.settings.dht-listen-port;
       allowedTCPPorts = [ config.services.aria2.settings.rpc-listen-port ];
     };
 
