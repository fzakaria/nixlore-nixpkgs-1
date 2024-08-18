From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] nixos/xdg.autostart: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:35 +0000
Message-ID: <335603.patch.7f5a38f10004@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/7f5a38f10004ff44b494fc433835e0563c5c1172
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/xdg/autostart.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/config/xdg/autostart.nix b/nixos/modules/config/xdg/autostart.nix
index acdb7cd3adc6..6f33f592cf57 100644
--- a/nixos/modules/config/xdg/autostart.nix
+++ b/nixos/modules/config/xdg/autostart.nix
@@ -1,14 +1,12 @@
 { config, lib, ... }:
-
-with lib;
 {
   meta = {
-    maintainers = teams.freedesktop.members;
+    maintainers = lib.teams.freedesktop.members;
   };
 
   options = {
-    xdg.autostart.enable = mkOption {
-      type = types.bool;
+    xdg.autostart.enable = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         Whether to install files to support the
@@ -17,7 +15,7 @@ with lib;
     };
   };
 
-  config = mkIf config.xdg.autostart.enable {
+  config = lib.mkIf config.xdg.autostart.enable {
     environment.pathsToLink = [
       "/etc/xdg/autostart"
     ];
