From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cosmic-greeter: minor corrections
Date: Wed, 02 Apr 2025 15:45:54 +0000
Message-ID: <395521.patch.c657d02c4fd8@nixpkgs.nixlore.dev>
In-Reply-To: <395521@nixpkgs.nixlore.dev>
References: <395521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395521/commits/c657d02c4fd867c30534d74e01417decc1617fb8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/cosmic.nix        | 8 ++------
 .../modules/services/display-managers/cosmic-greeter.nix  | 2 +-
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index a6aa7cc3e826..576cbe1438ec 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -7,7 +7,6 @@
   config,
   lib,
   pkgs,
-  utils,
   ...
 }:
 
@@ -97,14 +96,11 @@ in
     systemd = {
       packages = [ pkgs.cosmic-session ];
       user.targets = {
+        # TODO: remove when upstream has XDG autostart support
         cosmic-session = {
           wants = [ "xdg-desktop-autostart.target" ];
           before = [ "xdg-desktop-autostart.target" ];
         };
-        tray = {
-          description = "Cosmic Tray Target";
-          requires = [ "graphical-session-pre.target" ];
-        };
       };
     };
 
@@ -125,7 +121,7 @@ in
     services.displayManager.sessionPackages = [ pkgs.cosmic-session ];
     services.libinput.enable = true;
     services.upower.enable = true;
-    # Setup PAM authentication for the `cosmic-greeter` user
+    # Required for screen locker
     security.pam.services.cosmic-greeter = { };
 
     # Good to have defaults
diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
index 64cd8667b365..aa4243cfa700 100644
--- a/nixos/modules/services/display-managers/cosmic-greeter.nix
+++ b/nixos/modules/services/display-managers/cosmic-greeter.nix
@@ -59,7 +59,7 @@ in
       createHome = true;
       group = "cosmic-greeter";
     };
-    # Setup PAM authentication for the `cosmic-greeter` user
+    # Required for authentication
     security.pam.services.cosmic-greeter = { };
 
     hardware.graphics.enable = true;
