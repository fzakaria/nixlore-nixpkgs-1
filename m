From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] nixos/xdg.icons: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:36 +0000
Message-ID: <335603.patch.1da2c4325429@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/1da2c432542927b7f013ded954d620e364b70287
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/xdg/icons.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/config/xdg/icons.nix b/nixos/modules/config/xdg/icons.nix
index 3f198101d306..9e2b3c2e46e0 100644
--- a/nixos/modules/config/xdg/icons.nix
+++ b/nixos/modules/config/xdg/icons.nix
@@ -1,14 +1,12 @@
 { config, lib, pkgs, ... }:
-
-with lib;
 {
   meta = {
-    maintainers = teams.freedesktop.members;
+    maintainers = lib.teams.freedesktop.members;
   };
 
   options = {
-    xdg.icons.enable = mkOption {
-      type = types.bool;
+    xdg.icons.enable = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         Whether to install files to support the
@@ -17,7 +15,7 @@ with lib;
     };
   };
 
-  config = mkIf config.xdg.icons.enable {
+  config = lib.mkIf config.xdg.icons.enable {
     environment.pathsToLink = [
       "/share/icons"
       "/share/pixmaps"
