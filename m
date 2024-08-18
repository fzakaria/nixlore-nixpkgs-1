From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] nixos/services.telepathy: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:23 +0000
Message-ID: <335603.patch.506e98b3066d@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/506e98b3066d0df23e36988567df78ba1f926219
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/telepathy.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/desktops/telepathy.nix b/nixos/modules/services/desktops/telepathy.nix
index b5f6a5fcbcfd..8f8adf7f4f83 100644
--- a/nixos/modules/services/desktops/telepathy.nix
+++ b/nixos/modules/services/desktops/telepathy.nix
@@ -1,13 +1,9 @@
 # Telepathy daemon.
-
 { config, lib, pkgs, ... }:
-
-with lib;
-
 {
 
   meta = {
-    maintainers = teams.gnome.members;
+    maintainers = lib.teams.gnome.members;
   };
 
   ###### interface
@@ -16,8 +12,8 @@ with lib;
 
     services.telepathy = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable Telepathy service, a communications framework
@@ -32,7 +28,7 @@ with lib;
 
   ###### implementation
 
-  config = mkIf config.services.telepathy.enable {
+  config = lib.mkIf config.services.telepathy.enable {
 
     environment.systemPackages = [ pkgs.telepathy-mission-control ];
 
