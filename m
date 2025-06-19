From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lomiri: remove unneded options, refactor
Date: Thu, 19 Jun 2025 11:31:07 +0000
Message-ID: <418138.patch.9c013621d0cf@nixpkgs.nixlore.dev>
In-Reply-To: <418138@nixpkgs.nixlore.dev>
References: <418138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418138/commits/9c013621d0cf922157e5b0ce1b63276b0ef96050
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hardware.graphics and fonts.enableDefaultPackages was already enabled in
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/graphical-desktop.nix
---
 nixos/modules/services/desktop-managers/lomiri.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index 77762bf9d28b..c0b04270b3ec 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -148,11 +148,11 @@ in
         lomiri-download-manager
       ];
 
-      # Copy-pasted basic stuff
-      hardware.graphics.enable = lib.mkDefault true;
-      fonts.enableDefaultPackages = lib.mkDefault true;
-
       services.accounts-daemon.enable = true;
+      services.udisks2.enable = true;
+      services.upower.enable = true;
+      services.geoclue2.enable = true;
+      services.telepathy.enable = true;
 
       services.ayatana-indicators = {
         enable = true;
@@ -176,10 +176,6 @@ in
           );
       };
 
-      services.udisks2.enable = true;
-      services.upower.enable = true;
-      services.geoclue2.enable = true;
-
       services.gnome.evolution-data-server = {
         enable = true;
         plugins = with pkgs; [
@@ -187,8 +183,6 @@ in
         ];
       };
 
-      services.telepathy.enable = true;
-
       services.displayManager = {
         defaultSession = lib.mkDefault "lomiri";
         sessionPackages = with pkgs.lomiri; [ lomiri-session ];
