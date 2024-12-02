From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/53] nixos/services.nbd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:34 +0000
Message-ID: <361256.patch.1a12ec7bcb3d@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/1a12ec7bcb3da05576111cc1bcaee52c2ca0f288
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nbd.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/nixos/modules/services/networking/nbd.nix b/nixos/modules/services/networking/nbd.nix
index 1fcbc1969543..05436c8130e5 100644
--- a/nixos/modules/services/networking/nbd.nix
+++ b/nixos/modules/services/networking/nbd.nix
@@ -4,7 +4,6 @@
   pkgs,
   ...
 }:
-
 let
   inherit (lib)
     mkIf
@@ -75,13 +74,11 @@ in
     services.nbd = {
       server = {
         enable = lib.mkEnableOption "the Network Block Device (nbd) server";
-
         listenPort = mkOption {
           type = types.port;
           default = 10809;
           description = "Port to listen on. The port is NOT automatically opened in the firewall.";
         };
-
         extraOptions = mkOption {
           type = iniFields;
           default = {
@@ -92,7 +89,6 @@ in
             {manpage}`nbd-server(5)`.
           '';
         };
-
         exports = mkOption {
           description = "Files or block devices to make available over the network.";
           default = { };
@@ -103,7 +99,6 @@ in
                 description = "File or block device to export.";
                 example = "/dev/sdb1";
               };
-
               allowAddresses = mkOption {
                 type = nullOr (listOf str);
                 default = null;
@@ -113,7 +108,6 @@ in
                 ];
                 description = "IPs and subnets that are authorized to connect for this device. If not specified, the server will allow all connections.";
               };
-
               extraOptions = mkOption {
                 type = iniFields;
                 default = {
@@ -128,7 +122,6 @@ in
             };
           });
         };
-
         listenAddress = mkOption {
           type = nullOr str;
           description = "Address to listen on. If not specified, the server will listen on all interfaces.";
@@ -138,7 +131,6 @@ in
       };
     };
   };
-
   config = mkIf cfg.server.enable {
     assertions = [
       {
@@ -146,9 +138,7 @@ in
         message = "services.nbd.server exports must not be named 'generic'";
       }
     ];
-
     boot.kernelModules = [ "nbd" ];
-
     systemd.services.nbd-server = {
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
@@ -157,10 +147,8 @@ in
       serviceConfig = {
         ExecStart = "${pkgs.nbd}/bin/nbd-server -C ${serverConfig}";
         Type = "forking";
-
         DeviceAllow = map (path: "${path} rw") allowedDevices;
         BindPaths = boundPaths;
-
         CapabilityBoundingSet = "";
         DevicePolicy = "closed";
         LockPersonality = true;
