From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] nixos/services.accounts-daemon: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:50 +0000
Message-ID: <335631.patch.13c9b59247bf@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/13c9b59247bf5eafb634f8243c991268a9f7ee13
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/accountsservice.nix     | 20 ++++++-------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/desktops/accountsservice.nix b/nixos/modules/services/desktops/accountsservice.nix
index ae2ecb5ffeb7..4c407ca3828a 100644
--- a/nixos/modules/services/desktops/accountsservice.nix
+++ b/nixos/modules/services/desktops/accountsservice.nix
@@ -1,23 +1,17 @@
 # AccountsService daemon.
-
 { config, lib, pkgs, ... }:
-
-with lib;
-
 {
-
   meta = {
-    maintainers = teams.freedesktop.members;
+    maintainers = lib.teams.freedesktop.members;
   };
 
   ###### interface
-
   options = {
 
     services.accounts-daemon = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable AccountsService, a DBus service for accessing
@@ -29,10 +23,8 @@ with lib;
 
   };
 
-
   ###### implementation
-
-  config = mkIf config.services.accounts-daemon.enable {
+  config = lib.mkIf config.services.accounts-daemon.enable {
 
     environment.systemPackages = [ pkgs.accountsservice ];
 
@@ -43,14 +35,14 @@ with lib;
 
     systemd.packages = [ pkgs.accountsservice ];
 
-    systemd.services.accounts-daemon = recursiveUpdate {
+    systemd.services.accounts-daemon = lib.recursiveUpdate {
 
       wantedBy = [ "graphical.target" ];
 
       # Accounts daemon looks for dbus interfaces in $XDG_DATA_DIRS/accountsservice
       environment.XDG_DATA_DIRS = "${config.system.path}/share";
 
-    } (optionalAttrs (!config.users.mutableUsers) {
+    } (lib.optionalAttrs (!config.users.mutableUsers) {
       environment.NIXOS_USERS_PURE = "true";
     });
   };
