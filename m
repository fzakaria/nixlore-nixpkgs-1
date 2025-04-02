From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/cosmic: add alternative session support
Date: Wed, 02 Apr 2025 22:47:58 +0000
Message-ID: <395615.patch.589ed2dbcec7@nixpkgs.nixlore.dev>
In-Reply-To: <395615@nixpkgs.nixlore.dev>
References: <395615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395615/commits/589ed2dbcec783c9a6fa674fc19e7bbf582e26d7
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduces options to allow using alternative compositors with the COSMIC desktop environment.

The following options have been added:
- `services.desktopManager.cosmic.extraSessions`: A list of alternative sessions to enable (e.g., "niri", "sway").
- `services.desktopManager.cosmic.defaultSession`: A boolean to control the default `cosmic-comp` session, which can now be disabled.

When an extra session is selected, the corresponding NixOS module for the compositor is enabled, ensuring proper integration. The session files from `pkgs.cosmic-ext-extra-sessions` are also installed.
---
 .../services/desktop-managers/cosmic.nix      | 40 ++++++++++++++++++-
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 4a3e6982b933..42e0cd2079c2 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -13,8 +13,11 @@
 
 let
   cfg = config.services.desktopManager.cosmic;
+
+  extraSessionPkgs = map (name: pkgs.cosmic-ext-extra-sessions.${name}) cfg.extraSessions;
   notExcluded = pkg: utils.disablePackageByName pkg config.environment.cosmic.excludePackages;
   excludedCorePkgs = lib.lists.intersectLists corePkgs config.environment.cosmic.excludePackages;
+
   # **ONLY ADD PACKAGES WITHOUT WHICH COSMIC CRASHES, NOTHING ELSE**
   corePkgs =
     with pkgs;
@@ -22,7 +25,6 @@ let
       cosmic-applets
       cosmic-applibrary
       cosmic-bg
-      cosmic-comp
       cosmic-files
       config.services.displayManager.cosmic-greeter.package
       cosmic-idle
@@ -36,6 +38,7 @@ let
       cosmic-settings-daemon
       cosmic-workspaces-epoch
     ]
+    ++ lib.optionals cfg.defaultSession [ cosmic-comp ]
     ++ lib.optionals cfg.xwayland.enable [
       # Why would you want to enable XWayland but exclude the package
       # providing XWayland support? Doesn't make sense. Add `xwayland` to the
@@ -50,6 +53,26 @@ in
     services.desktopManager.cosmic = {
       enable = lib.mkEnableOption "COSMIC desktop environment";
 
+      defaultSession = lib.mkEnableOption "the default COSMIC session" // {
+        default = true;
+      };
+
+      extraSessions = lib.mkOption {
+        type = lib.types.listOf (
+          lib.types.enum [
+            "niri"
+            "sway"
+            "miracle"
+          ]
+        );
+        default = [ ];
+        example = [
+          "niri"
+          "sway"
+        ];
+        description = "Alternative sessions to install for the COSMIC environment.";
+      };
+
       showExcludedPkgsWarning = lib.mkEnableOption "the warning for excluding core packages" // {
         default = true;
       };
@@ -68,6 +91,17 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.defaultSession || cfg.extraSessions != [ ];
+        message = "COSMIC is enabled, but no session is configured. Enable `services.desktopManager.cosmic.defaultSession` or specify `services.desktopManager.cosmic.extraSessions`.";
+      }
+    ];
+
+    programs.niri.enable = lib.mkIf (builtins.elem "niri" cfg.extraSessions) true;
+    programs.sway.enable = lib.mkIf (builtins.elem "sway" cfg.extraSessions) true;
+    programs.wayland.miracle-wm.enable = lib.mkIf (builtins.elem "miracle" cfg.extraSessions) true;
+
     # Environment packages
     environment.pathsToLink = [
       "/share/backgrounds"
@@ -77,6 +111,7 @@ in
     ];
     environment.systemPackages = utils.removePackagesByName (
       corePkgs
+      ++ extraSessionPkgs
       ++ (
         with pkgs;
         [
@@ -148,7 +183,8 @@ in
     security.polkit.enable = true;
     security.rtkit.enable = true;
     services.accounts-daemon.enable = true;
-    services.displayManager.sessionPackages = [ pkgs.cosmic-session ];
+    services.displayManager.sessionPackages =
+      (lib.optionals cfg.defaultSession [ pkgs.cosmic-session ]) ++ extraSessionPkgs;
     services.libinput.enable = true;
     services.upower.enable = true;
     # Required for screen locker
