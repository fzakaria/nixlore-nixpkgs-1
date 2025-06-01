From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] nixos/plasma6: use kdePackages.sddm-theme-breeze as sddm themePackage
Date: Sun, 01 Jun 2025 10:45:42 +0000
Message-ID: <412905.patch.61b92687a883@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/61b92687a883ed092927a268acf5377233e37005
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/desktop-managers/plasma6.nix | 11 +++++------
 nixos/modules/services/display-managers/sddm.nix    |  6 +-----
 2 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 81a9f87f4b2c..c9aa5895fc75 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -311,19 +311,18 @@ in
     };
     services.displayManager.sddm = {
       package = kdePackages.sddm;
-      theme = mkDefault "breeze";
+      themePackage = mkDefault kdePackages.sddm-theme-breeze;
       wayland = mkDefault {
         enable = true;
         compositor = "kwin";
       };
       extraPackages = with kdePackages; [
-        breeze-icons
-        kirigami
-        libplasma
-        plasma5support
-        qtsvg
         qtvirtualkeyboard
       ];
+      settings.Theme = {
+        CursorTheme = mkDefault "breeze_cursors";
+        CursorSize = mkDefault 24;
+      };
     };
 
     security.pam.services = {
diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
index 4e199ec62750..5b148bb8a142 100644
--- a/nixos/modules/services/display-managers/sddm.nix
+++ b/nixos/modules/services/display-managers/sddm.nix
@@ -88,11 +88,7 @@ let
           Current = ".";
           ThemeDir = cfg.themePackage.sddmThemeDir;
         }
-    )
-    // optionalAttrs (cfg.theme == "breeze") {
-      CursorTheme = "breeze_cursors";
-      CursorSize = 24;
-    };
+    );
 
     Users = {
       MaximumUid = config.ids.uids.nixbld;
