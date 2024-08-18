From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] nixos/services.dleyna-server: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:17 +0000
Message-ID: <335603.patch.fe453fb99f4b@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/fe453fb99f4bdc492cc3e743cbd9eccfc7e7ad1f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/dleyna-server.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/desktops/dleyna-server.nix b/nixos/modules/services/desktops/dleyna-server.nix
index 9a131a5e700f..812110281ae4 100644
--- a/nixos/modules/services/desktops/dleyna-server.nix
+++ b/nixos/modules/services/desktops/dleyna-server.nix
@@ -1,14 +1,11 @@
 # dleyna-server service.
 { config, lib, pkgs, ... }:
-
-with lib;
-
 {
   ###### interface
   options = {
     services.dleyna-server = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable dleyna-server service, a DBus service
@@ -20,7 +17,7 @@ with lib;
 
 
   ###### implementation
-  config = mkIf config.services.dleyna-server.enable {
+  config = lib.mkIf config.services.dleyna-server.enable {
     environment.systemPackages = [ pkgs.dleyna-server ];
 
     services.dbus.packages = [ pkgs.dleyna-server ];
