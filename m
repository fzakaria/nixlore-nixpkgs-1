From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/bitmagnet: add help text for the options, fix typo
Date: Sat, 19 Oct 2024 12:45:55 +0000
Message-ID: <349760.patch.fcc185b98632@nixpkgs.nixlore.dev>
In-Reply-To: <349760@nixpkgs.nixlore.dev>
References: <349760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349760/commits/fcc185b9863251246b8f7cbe819fce4279e7241a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/bitmagnet.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/torrent/bitmagnet.nix b/nixos/modules/services/torrent/bitmagnet.nix
index 8d96c0b430a9..c0929b69f451 100644
--- a/nixos/modules/services/torrent/bitmagnet.nix
+++ b/nixos/modules/services/torrent/bitmagnet.nix
@@ -40,48 +40,57 @@ in
         options = {
           http_server = mkOption {
             default = { };
+            description = "HTTP server settings";
             type = submodule {
               inherit freeformType;
               options = {
                 port = mkOption {
                   type = str;
                   default = ":3333";
+                  description = "HTTP server listen port";
                 };
               };
             };
           };
           dht_server = mkOption {
             default = { };
+            description = "DHT server settings";
             type = submodule {
               inherit freeformType;
               options = {
                 port = mkOption {
                   type = port;
                   default = 3334;
+                  description = "DHT listen port";
                 };
               };
             };
           };
           postgres = mkOption {
             default = { };
+            description = "PostgreSQL database configuration";
             type = submodule {
               inherit freeformType;
               options = {
                 host = mkOption {
                   type = str;
                   default = "";
+                  description = "Address, hostname or Unix socket path of the database server";
                 };
                 name = mkOption {
                   type = str;
                   default = "bitmagnet";
+                  description = "Database name to connect to";
                 };
                 user = mkOption {
                   type = str;
                   default = "";
+                  description = "User to connect as";
                 };
                 password = mkOption {
                   type = str;
                   default = "";
+                  description = "Password for database user";
                 };
               };
             };
@@ -163,8 +172,8 @@ in
     };
     users.groups = mkIf (cfg.group == "bitmagnet") { bitmagnet = { }; };
     networking.firewall = mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.dht_server.port ];
-      allowedUDPPorts = [ cfg.dht_server.port ];
+      allowedTCPPorts = [ cfg.settings.dht_server.port ];
+      allowedUDPPorts = [ cfg.settings.dht_server.port ];
     };
     services.postgresql = mkIf cfg.useLocalPostgresDB {
       enable = true;
