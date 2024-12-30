From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/49] nixos/services.xserver.windowManager.hypr: remove `with lib;`
Date: Mon, 30 Dec 2024 15:15:49 +0000
Message-ID: <369420.patch.65bf2e721b9c@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/65bf2e721b9ca2cd41df0d3e3dd2575a58657534
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/hypr.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/hypr.nix b/nixos/modules/services/x11/window-managers/hypr.nix
index 8763f505d56e..c282a8691dcc 100644
--- a/nixos/modules/services/x11/window-managers/hypr.nix
+++ b/nixos/modules/services/x11/window-managers/hypr.nix
@@ -4,21 +4,18 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.hypr;
 in
 {
   ###### interface
   options = {
-    services.xserver.windowManager.hypr.enable = mkEnableOption "hypr";
+    services.xserver.windowManager.hypr.enable = lib.mkEnableOption "hypr";
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "hypr";
       start = ''
         ${pkgs.hypr}/bin/Hypr &
