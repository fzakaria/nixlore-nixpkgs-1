From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kmscon: declare boolean options with `mkEnableOption`
Date: Sun, 20 Apr 2025 08:55:26 +0000
Message-ID: <400296.patch.d3f06b74b1db@nixpkgs.nixlore.dev>
In-Reply-To: <400296@nixpkgs.nixlore.dev>
References: <400296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400296/commits/d3f06b74b1db975e4b066d0d3f97d7725ef0c801
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/ttys/kmscon.nix | 31 +++++++++-----------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index be5f4eb6af0b..dbc41aa53523 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -7,6 +7,7 @@
 let
   inherit (lib)
     mkIf
+    mkEnableOption
     mkOption
     mkPackageOption
     optional
@@ -27,25 +28,17 @@ in
 {
   options = {
     services.kmscon = {
-      enable = mkOption {
-        description = ''
-          Use kmscon as the virtual console instead of gettys.
-          kmscon is a kms/dri-based userspace virtual terminal implementation.
-          It supports a richer feature set than the standard linux console VT,
-          including full unicode support, and when the video card supports drm
-          should be much faster.
-        '';
-        type = types.bool;
-        default = false;
-      };
+      enable = mkEnableOption ''
+        kmscon as the virtual console instead of gettys.
+        kmscon is a kms/dri-based userspace virtual terminal implementation.
+        It supports a richer feature set than the standard linux console VT,
+        including full unicode support, and when the video card supports drm
+        should be much faster.
+      '';
 
       package = mkPackageOption pkgs "kmscon" { };
 
-      hwRender = mkOption {
-        description = "Whether to use 3D hardware acceleration to render the console.";
-        type = types.bool;
-        default = false;
-      };
+      hwRender = mkEnableOption "3D hardware acceleration to render the console.";
 
       fonts = mkOption {
         description = "Fonts used by kmscon, in order of priority.";
@@ -70,11 +63,7 @@ in
           nullOr (nonEmptyListOf fontType);
       };
 
-      useXkbConfig = mkOption {
-        description = "Configure keymap from xserver keyboard settings.";
-        type = types.bool;
-        default = false;
-      };
+      useXkbConfig = mkEnableOption "configure keymap from xserver keyboard settings.";
 
       extraConfig = mkOption {
         description = "Extra contents of the kmscon.conf file.";
