From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/53] nixos/services.minidlna: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:16 +0000
Message-ID: <361256.patch.74f4994e6b8d@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/74f4994e6b8d429fc15599cb5d1b4ff733f9be2a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/minidlna.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
index 8363f7950147..a08cbc073193 100644
--- a/nixos/modules/services/networking/minidlna.nix
+++ b/nixos/modules/services/networking/minidlna.nix
@@ -1,21 +1,17 @@
 { config, lib, pkgs, ... }:
-
 let
   cfg = config.services.minidlna;
   format = pkgs.formats.keyValue { listsAsDuplicateKeys = true; };
   cfgfile = format.generate "minidlna.conf" cfg.settings;
-
 in {
   options.services.minidlna.enable = lib.mkEnableOption "MiniDLNA, a simple DLNA server. Consider adding `openFirewall = true` into your config";
   options.services.minidlna.openFirewall = lib.mkEnableOption "opening HTTP (TCP) and SSDP (UDP) ports in the firewall";
   options.services.minidlna.package = lib.mkPackageOption pkgs "minidlna" {};
-
   options.services.minidlna.settings = lib.mkOption {
     default = {};
     description = "Configuration for `minidlna.conf(5)`.";
     type = lib.types.submodule {
       freeformType = format.type;
-
       options.media_dir = lib.mkOption {
         type = lib.types.listOf lib.types.str;
         default = [];
@@ -88,23 +84,19 @@ in {
       };
     };
   };
-
   config = lib.mkIf cfg.enable {
     networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.port ];
     networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [ 1900 ];
-
     users.groups.minidlna.gid = config.ids.gids.minidlna;
     users.users.minidlna = {
       description = "MiniDLNA daemon user";
       group = "minidlna";
       uid = config.ids.uids.minidlna;
     };
-
     systemd.services.minidlna = {
       description = "MiniDLNA Server";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-
       serviceConfig = {
         User = "minidlna";
         Group = "minidlna";
