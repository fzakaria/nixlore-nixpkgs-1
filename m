From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] nixos/services.dleyna-renderer: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:16 +0000
Message-ID: <335603.patch.8de58d85420d@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/8de58d85420da107cea486de5b22b1f18a0fe87c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/dleyna-renderer.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/desktops/dleyna-renderer.nix b/nixos/modules/services/desktops/dleyna-renderer.nix
index 7f88605f627c..f36f1fbb1a4e 100644
--- a/nixos/modules/services/desktops/dleyna-renderer.nix
+++ b/nixos/modules/services/desktops/dleyna-renderer.nix
@@ -1,14 +1,11 @@
 # dleyna-renderer service.
 { config, lib, pkgs, ... }:
-
-with lib;
-
 {
   ###### interface
   options = {
     services.dleyna-renderer = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable dleyna-renderer service, a DBus service
@@ -20,7 +17,7 @@ with lib;
 
 
   ###### implementation
-  config = mkIf config.services.dleyna-renderer.enable {
+  config = lib.mkIf config.services.dleyna-renderer.enable {
     environment.systemPackages = [ pkgs.dleyna-renderer ];
 
     services.dbus.packages = [ pkgs.dleyna-renderer ];
