From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/48] mate: Install mate-panel-with-applets by default
Date: Thu, 15 Feb 2024 14:46:52 +0000
Message-ID: <289062.patch.a323f4f82848@nixpkgs.nixlore.dev>
In-Reply-To: <289062@nixpkgs.nixlore.dev>
References: <289062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289062/commits/a323f4f82848dd5e62dd2afdc8135aff8dbb26cc
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/mate.nix | 4 ----
 pkgs/desktops/mate/default.nix                       | 2 +-
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/mate.nix b/nixos/modules/services/x11/desktop-managers/mate.nix
index 89008f0124da..2eec827e2585 100644
--- a/nixos/modules/services/x11/desktop-managers/mate.nix
+++ b/nixos/modules/services/x11/desktop-managers/mate.nix
@@ -37,10 +37,6 @@ in
       pkgs.mate.mate-session-manager
     ];
 
-    # Let mate-panel find applets
-    environment.sessionVariables."MATE_PANEL_APPLETS_DIR" = "${config.system.path}/share/mate-panel/applets";
-    environment.sessionVariables."MATE_PANEL_EXTRA_MODULES" = "${config.system.path}/lib/mate-panel/applets";
-
     # Debugging
     environment.sessionVariables.MATE_SESSION_DEBUG = mkIf cfg.debug "1";
 
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 7c65e36d13db..2216709f1662 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -66,7 +66,7 @@ let
       mate-icon-theme
       mate-menus
       mate-notification-daemon
-      mate-panel
+      mate-panel-with-applets
       mate-polkit
       mate-session-manager
       mate-settings-daemon
