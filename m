From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] nixos/services.blueman: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:12 +0000
Message-ID: <335603.patch.38b5d41259ea@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/38b5d41259eab8d373cd3525e9dec1b0dea602eb
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/blueman.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/desktops/blueman.nix b/nixos/modules/services/desktops/blueman.nix
index 28c2daa7191d..4f02d288e2df 100644
--- a/nixos/modules/services/desktops/blueman.nix
+++ b/nixos/modules/services/desktops/blueman.nix
@@ -1,20 +1,17 @@
 # blueman service
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.blueman;
 in {
   ###### interface
   options = {
     services.blueman = {
-      enable = mkEnableOption "blueman, a bluetooth manager";
+      enable = lib.mkEnableOption "blueman, a bluetooth manager";
     };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     environment.systemPackages = [ pkgs.blueman ];
 
