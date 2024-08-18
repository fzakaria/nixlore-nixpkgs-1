From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] nixos/services.deepin.dde-api.enable: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:15 +0000
Message-ID: <335603.patch.345c0fc9ae66@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/345c0fc9ae66cf3520ff0ab01101c462ffeb554b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/deepin/dde-api.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/desktops/deepin/dde-api.nix b/nixos/modules/services/desktops/deepin/dde-api.nix
index 36f9881fc766..89889b3530c9 100644
--- a/nixos/modules/services/desktops/deepin/dde-api.nix
+++ b/nixos/modules/services/desktops/deepin/dde-api.nix
@@ -1,11 +1,8 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 {
 
   meta = {
-    maintainers = teams.deepin.members;
+    maintainers = lib.teams.deepin.members;
   };
 
   ###### interface
@@ -14,7 +11,7 @@ with lib;
 
     services.deepin.dde-api = {
 
-      enable = mkEnableOption ''
+      enable = lib.mkEnableOption ''
         the DDE API, which provides some dbus interfaces that is used for screen zone detecting,
         thumbnail generating, and sound playing in Deepin Desktop Environment
       '';
@@ -26,7 +23,7 @@ with lib;
 
   ###### implementation
 
-  config = mkIf config.services.deepin.dde-api.enable {
+  config = lib.mkIf config.services.deepin.dde-api.enable {
 
      environment.systemPackages = [ pkgs.deepin.dde-api ];
 
