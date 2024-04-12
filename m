From: "500InternalError" <ll525525@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ibus: allow using the wayland frontend instead of the ibus one
Date: Fri, 12 Apr 2024 01:52:37 +0000
Message-ID: <303509.patch.e60160a16b57@nixpkgs.nixlore.dev>
In-Reply-To: <303509@nixpkgs.nixlore.dev>
References: <303509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303509/commits/e60160a16b57e59d61f890f9368730675151461c
X-GitHub-Login: 500InternalError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/ibus.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index a81ce828b13d..5e898017dc92 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -44,6 +44,13 @@ in
           in
             lib.mdDoc "Enabled IBus engines. Available engines are: ${engines}.";
       };
+      waylandFrontend = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Use the Wayland input method frontend.
+        '';
+      };
       panel = mkOption {
         type = with types; nullOr path;
         default = null;
@@ -70,9 +77,10 @@ in
     ];
 
     environment.variables = {
+      XMODIFIERS = "@im=ibus";
+    } // lib.optionalAttrs (!cfg.waylandFrontend) {
       GTK_IM_MODULE = "ibus";
       QT_IM_MODULE = "ibus";
-      XMODIFIERS = "@im=ibus";
     };
 
     xdg.portal.extraPortals = mkIf config.xdg.portal.enable [
