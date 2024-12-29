From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/47] nixos/virtualisation.digitalOcean: remove `with lib;`
Date: Sun, 29 Dec 2024 20:56:00 +0000
Message-ID: <369234.patch.8b69ba0e5048@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/8b69ba0e50488e057d1f483c7c490d338dde889d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/digital-ocean-init.nix       | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
index b28e512255e3..ad29bb64a939 100644
--- a/nixos/modules/virtualisation/digital-ocean-init.nix
+++ b/nixos/modules/virtualisation/digital-ocean-init.nix
@@ -4,7 +4,6 @@
   lib,
   ...
 }:
-with lib;
 let
   cfg = config.virtualisation.digitalOcean;
   defaultConfigFile = pkgs.writeText "digitalocean-configuration.nix" ''
@@ -17,16 +16,16 @@ let
   '';
 in
 {
-  options.virtualisation.digitalOcean.rebuildFromUserData = mkOption {
-    type = types.bool;
+  options.virtualisation.digitalOcean.rebuildFromUserData = lib.mkOption {
+    type = lib.types.bool;
     default = true;
     example = true;
     description = "Whether to reconfigure the system from Digital Ocean user data";
   };
-  options.virtualisation.digitalOcean.defaultConfigFile = mkOption {
-    type = types.path;
+  options.virtualisation.digitalOcean.defaultConfigFile = lib.mkOption {
+    type = lib.types.path;
     default = defaultConfigFile;
-    defaultText = literalMD ''
+    defaultText = lib.literalMD ''
       The default configuration imports user-data if applicable and
       `(modulesPath + "/virtualisation/digital-ocean-config.nix")`.
     '';
@@ -38,7 +37,7 @@ in
   };
 
   config = {
-    systemd.services.digitalocean-init = mkIf cfg.rebuildFromUserData {
+    systemd.services.digitalocean-init = lib.mkIf cfg.rebuildFromUserData {
       description = "Reconfigure the system from Digital Ocean userdata on startup";
       wantedBy = [ "network-online.target" ];
       unitConfig = {
@@ -65,7 +64,7 @@ in
       ];
       environment = {
         HOME = "/root";
-        NIX_PATH = concatStringsSep ":" [
+        NIX_PATH = lib.concatStringsSep ":" [
           "/nix/var/nix/profiles/per-user/root/channels/nixos"
           "nixos-config=/etc/nixos/configuration.nix"
           "/nix/var/nix/profiles/per-user/root/channels"
@@ -107,7 +106,7 @@ in
       '';
     };
   };
-  meta.maintainers = with maintainers; [
+  meta.maintainers = with lib.maintainers; [
     arianvp
     eamsden
   ];
