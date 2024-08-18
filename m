From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] nixos/services.deepin.app-services: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:14 +0000
Message-ID: <335603.patch.5fd49dc5fc77@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/5fd49dc5fc77c7f577a4033ac3baea919d8142bc
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/deepin/app-services.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/desktops/deepin/app-services.nix b/nixos/modules/services/desktops/deepin/app-services.nix
index 4702274df374..7d99bd11802f 100644
--- a/nixos/modules/services/desktops/deepin/app-services.nix
+++ b/nixos/modules/services/desktops/deepin/app-services.nix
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
 
     services.deepin.app-services = {
 
-      enable = mkEnableOption "service collection of DDE applications, including dconfig-center";
+      enable = lib.mkEnableOption "service collection of DDE applications, including dconfig-center";
 
     };
 
@@ -23,7 +20,7 @@ with lib;
 
   ###### implementation
 
-  config = mkIf config.services.deepin.app-services.enable {
+  config = lib.mkIf config.services.deepin.app-services.enable {
 
     users.groups.dde-dconfig-daemon = { };
     users.users.dde-dconfig-daemon = {
