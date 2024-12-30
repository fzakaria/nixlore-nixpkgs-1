From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/49] nixos/services.xserver.windowManager.openbox: remove `with lib;`
Date: Mon, 30 Dec 2024 15:15:58 +0000
Message-ID: <369420.patch.e154a913c41f@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/e154a913c41f5d35757eb9052c3cb6ff3cdce62b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/openbox.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/openbox.nix b/nixos/modules/services/x11/window-managers/openbox.nix
index 5a9a45ca221e..cd207efb8b1a 100644
--- a/nixos/modules/services/x11/window-managers/openbox.nix
+++ b/nixos/modules/services/x11/window-managers/openbox.nix
@@ -4,18 +4,16 @@
   config,
   ...
 }:
-
-with lib;
 let
   cfg = config.services.xserver.windowManager.openbox;
 in
 
 {
   options = {
-    services.xserver.windowManager.openbox.enable = mkEnableOption "openbox";
+    services.xserver.windowManager.openbox.enable = lib.mkEnableOption "openbox";
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.xserver.windowManager = {
       session = [
         {
