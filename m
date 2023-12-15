From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/users-groups: add boot.initrd.systemd.users.<name>.home
Date: Fri, 15 Dec 2023 08:37:25 +0000
Message-ID: <274398.patch.7fceb0d5466a@nixpkgs.nixlore.dev>
In-Reply-To: <274398@nixpkgs.nixlore.dev>
References: <274398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274398/commits/7fceb0d5466a3232f12093c06e200a3a8936f776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to allow configuring root's home directory and
use boot.initrd.systemd.contents."/root/.profile".text like in none
systemd initrd.

This is useful to start the systemd-cryptsetup unlock command right
after login with shell code like:
for device in "$(cat /etc/crypttab)"; do systemd-cryptsetup attach $device; done
---
 nixos/modules/config/users-groups.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 2aed620eb154..bafcda960225 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -606,6 +606,13 @@ in {
           defaultText = literalExpression "config.users.users.\${name}.group";
           default = cfg.users.${name}.group;
         };
+        options.home = mkOption {
+          type = types.passwdEntry types.path;
+          description = ''
+            The user's home directory.
+          '';
+          default = "/var/empty";
+        };
         options.shell = mkOption {
           type = types.passwdEntry types.path;
           description = ''
@@ -758,9 +765,9 @@ in {
     boot.initrd.systemd = lib.mkIf config.boot.initrd.systemd.enable {
       contents = {
         "/etc/passwd".text = ''
-          ${lib.concatStringsSep "\n" (lib.mapAttrsToList (n: { uid, group, shell }: let
+          ${lib.concatStringsSep "\n" (lib.mapAttrsToList (n: { uid, group, home, shell }: let
             g = config.boot.initrd.systemd.groups.${group};
-          in "${n}:x:${toString uid}:${toString g.gid}::/var/empty:${shell}") config.boot.initrd.systemd.users)}
+          in "${n}:x:${toString uid}:${toString g.gid}::${home}:${shell}") config.boot.initrd.systemd.users)}
         '';
         "/etc/group".text = ''
           ${lib.concatStringsSep "\n" (lib.mapAttrsToList (n: { gid }: "${n}:x:${toString gid}:") config.boot.initrd.systemd.groups)}
@@ -771,7 +778,10 @@ in {
       storePaths = [ "${pkgs.shadow}/bin/nologin" ];
 
       users = {
-        root = { shell = lib.mkDefault "/bin/bash"; };
+        root = {
+          home = "/root";
+          shell = lib.mkDefault "/bin/bash";
+        };
         nobody = {};
       };
 
