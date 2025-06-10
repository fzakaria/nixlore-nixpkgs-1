From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cosmic: enable XDG autostart by default
Date: Tue, 10 Jun 2025 13:42:20 +0000
Message-ID: <415581.patch.3a2999269604@nixpkgs.nixlore.dev>
In-Reply-To: <415581@nixpkgs.nixlore.dev>
References: <415581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415581/commits/3a2999269604c5aaa5f4110a24e68809bd613387
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/cosmic.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 67a6f8625c6e..8971d4316bf8 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -103,6 +103,7 @@ in
 
     xdg = {
       icons.fallbackCursorThemes = lib.mkDefault [ "Cosmic" ];
+      autostart.enable = lib.mkDefault true;
 
       portal = {
         enable = true;
@@ -114,17 +115,6 @@ in
       };
     };
 
-    systemd = {
-      packages = [ pkgs.cosmic-session ];
-      user.targets = {
-        # TODO: remove when upstream has XDG autostart support
-        cosmic-session = {
-          wants = [ "xdg-desktop-autostart.target" ];
-          before = [ "xdg-desktop-autostart.target" ];
-        };
-      };
-    };
-
     fonts.packages = with pkgs; [
       fira
       noto-fonts
@@ -144,6 +134,7 @@ in
     services.geoclue2.enableDemoAgent = false;
     services.libinput.enable = true;
     services.upower.enable = true;
+    systemd.packages = [ pkgs.cosmic-session ];
     # Required for screen locker
     security.pam.services.cosmic-greeter = { };
 
