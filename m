From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/49] nixos/services.xserver.windowManager.nimdow: remove `with lib;`
Date: Mon, 30 Dec 2024 15:15:56 +0000
Message-ID: <369420.patch.3a85d3cdc336@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/3a85d3cdc33691212f8605931308e7352316c396
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/x11/window-managers/nimdow.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/nimdow.nix b/nixos/modules/services/x11/window-managers/nimdow.nix
index bde5bd950a02..667481443254 100644
--- a/nixos/modules/services/x11/window-managers/nimdow.nix
+++ b/nixos/modules/services/x11/window-managers/nimdow.nix
@@ -4,25 +4,22 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.nimdow;
 in
 {
   options = {
-    services.xserver.windowManager.nimdow.enable = mkEnableOption "nimdow";
-    services.xserver.windowManager.nimdow.package = mkOption {
-      type = types.package;
+    services.xserver.windowManager.nimdow.enable = lib.mkEnableOption "nimdow";
+    services.xserver.windowManager.nimdow.package = lib.mkOption {
+      type = lib.types.package;
       default = pkgs.nimdow;
       defaultText = "pkgs.nimdow";
       description = "nimdow package to use";
     };
   };
 
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "nimdow";
       start = ''
         ${cfg.package}/bin/nimdow &
