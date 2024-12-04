From: "stanleyj-edsn" <stanley.jaddoe@edsn.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/exwm: remove option enableDefaultConfig
Date: Wed, 04 Dec 2024 19:08:14 +0000
Message-ID: <361846.patch.994b5f499da3@nixpkgs.nixlore.dev>
In-Reply-To: <361846@nixpkgs.nixlore.dev>
References: <361846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361846/commits/994b5f499da39ebf2ab8b6e9289c9ecca264d80a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default configuration was removed from upstream, see https://github.com/emacs-exwm/exwm/issues/57

Fix: #319541
Co-authored-by: Lin Jian <me@linj.tech>
(cherry picked from commit c82bf95274382eab4aa72a9d03a13fc0514ac9ac)
---
 .../services/x11/window-managers/exwm.nix     | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/exwm.nix b/nixos/modules/services/x11/window-managers/exwm.nix
index 923a554b2d96..1c08ef93f9b6 100644
--- a/nixos/modules/services/x11/window-managers/exwm.nix
+++ b/nixos/modules/services/x11/window-managers/exwm.nix
@@ -6,17 +6,17 @@ let
   cfg = config.services.xserver.windowManager.exwm;
   loadScript = pkgs.writeText "emacs-exwm-load" ''
     ${cfg.loadScript}
-    ${optionalString cfg.enableDefaultConfig ''
-      (require 'exwm-config)
-      (exwm-config-default)
-    ''}
   '';
   packages = epkgs: cfg.extraPackages epkgs ++ [ epkgs.exwm ];
   exwm-emacs = pkgs.emacs.pkgs.withPackages packages;
-
 in
-
 {
+
+  imports = [
+    (mkRemovedOptionModule [ "services" "xserver" "windowManager" "exwm" "enableDefaultConfig" ]
+      "The upstream EXWM project no longer provides a default configuration, instead copy (parts of) exwm-config.el to your local config.")
+  ];
+
   options = {
     services.xserver.windowManager.exwm = {
       enable = mkEnableOption "exwm";
@@ -29,15 +29,9 @@ in
         '';
         description = ''
           Emacs lisp code to be run after loading the user's init
-          file. If enableDefaultConfig is true, this will be run
-          before loading the default config.
+          file.
         '';
       };
-      enableDefaultConfig = mkOption {
-        default = true;
-        type = lib.types.bool;
-        description = "Enable an uncustomised exwm configuration.";
-      };
       extraPackages = mkOption {
         type = types.functionTo (types.listOf types.package);
         default = epkgs: [];
