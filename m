From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] environment/xkb: lift creating etc/X11/xkb into here from xserver
Date: Thu, 02 May 2024 09:05:22 +0000
Message-ID: <308475.patch.0de63ed5777c@nixpkgs.nixlore.dev>
In-Reply-To: <308475@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475/commits/0de63ed5777cead11ce6d552ee2e5b4a084e966d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/xkb.nix                  | 36 ++++++++++++-------
 .../services/desktop-managers/plasma6.nix     |  2 --
 .../x11/desktop-managers/enlightenment.nix    |  2 --
 .../services/x11/desktop-managers/plasma5.nix |  2 --
 4 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/config/xkb.nix b/nixos/modules/config/xkb.nix
index f864c1f5bfe8..bcd99f180720 100644
--- a/nixos/modules/config/xkb.nix
+++ b/nixos/modules/config/xkb.nix
@@ -57,17 +57,29 @@ in
     };
   };
 
-  config = {
-    system.checks = lib.singleton (pkgs.runCommand "xkb-validated" {
-      inherit (cfg) dir model layout variant options;
-      nativeBuildInputs = with pkgs.buildPackages; [ xkbvalidate ];
-      preferLocalBuild = true;
-    } ''
-      ${lib.optionalString (config.environment.sessionVariables ? XKB_CONFIG_ROOT)
-        "export XKB_CONFIG_ROOT=${config.environment.sessionVariables.XKB_CONFIG_ROOT}"
-      }
-      XKB_CONFIG_ROOT="$dir" xkbvalidate "$model" "$layout" "$variant" "$options"
-      touch "$out"
-    '');
+  config = lib.mkIf cfg.enable {
+    environment.etc."X11/xkb".source = cfg.dir;
+
+    system.checks = lib.singleton (
+      pkgs.runCommand "xkb-validated"
+        {
+          inherit (cfg)
+            dir
+            model
+            layout
+            variant
+            options
+            ;
+          nativeBuildInputs = with pkgs.buildPackages; [ xkbvalidate ];
+          preferLocalBuild = true;
+        }
+        ''
+          ${lib.optionalString (
+            config.environment.sessionVariables ? XKB_CONFIG_ROOT
+          ) "export XKB_CONFIG_ROOT=${config.environment.sessionVariables.XKB_CONFIG_ROOT}"}
+          XKB_CONFIG_ROOT="$dir" xkbvalidate "$model" "$layout" "$variant" "$options"
+          touch "$out"
+        ''
+    );
   };
 }
diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 3b36d3a905d0..83823a0a094c 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -187,8 +187,6 @@ in {
       "/libexec" # for drkonqi
     ];
 
-    environment.etc."X11/xkb".source = config.services.xserver.xkb.dir;
-
     # Add ~/.config/kdedefaults to XDG_CONFIG_DIRS for shells, since Plasma sets that.
     # FIXME: maybe we should append to XDG_CONFIG_DIRS in /etc/set-environment instead?
     environment.sessionVariables.XDG_CONFIG_DIRS = ["$HOME/.config/kdedefaults"];
diff --git a/nixos/modules/services/x11/desktop-managers/enlightenment.nix b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
index 44c0dbc70fea..ae71adf898b6 100644
--- a/nixos/modules/services/x11/desktop-managers/enlightenment.nix
+++ b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
@@ -90,8 +90,6 @@ in
         };
     };
 
-    environment.etc."X11/xkb".source = xcfg.xkb.dir;
-
     fonts.packages = [ pkgs.dejavu_fonts ];
 
     services.udisks2.enable = true;
diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 0092a1f3693b..6766d45ce33f 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -311,8 +311,6 @@ in
         "/share"
       ];
 
-      environment.etc."X11/xkb".source = xcfg.xkb.dir;
-
       environment.sessionVariables = {
         PLASMA_USE_QT_SCALING = mkIf cfg.useQtScaling "1";
 
