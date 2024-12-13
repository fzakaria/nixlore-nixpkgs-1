From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/pantheon: Get rid of gsignond
Date: Fri, 13 Dec 2024 15:30:16 +0000
Message-ID: <364951.patch.ec21cacf9b3e@nixpkgs.nixlore.dev>
In-Reply-To: <364951@nixpkgs.nixlore.dev>
References: <364951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364951/commits/ec21cacf9b3e51ad145c586b2c5ced0626eb4d48
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not needed with switchboard-plug-onlineaccount 6.0.0.
---
 nixos/modules/services/desktops/gsignond.nix             | 2 +-
 nixos/modules/services/x11/desktop-managers/pantheon.nix | 2 --
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/desktops/gsignond.nix b/nixos/modules/services/desktops/gsignond.nix
index c21d3f0aafd8..ef7f3b1e763a 100644
--- a/nixos/modules/services/desktops/gsignond.nix
+++ b/nixos/modules/services/desktops/gsignond.nix
@@ -5,7 +5,7 @@ let
 in
 {
 
-  meta.maintainers = lib.teams.pantheon.members;
+  meta.maintainers = [ ];
 
   ###### interface
 
diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
index 2b707f61da08..14e7e25252de 100644
--- a/nixos/modules/services/x11/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/x11/desktop-managers/pantheon.nix
@@ -154,8 +154,6 @@ in
       services.gnome.gnome-keyring.enable = true;
       services.gvfs.enable = true;
       services.gnome.rygel.enable = mkDefault true;
-      services.gsignond.enable = mkDefault true;
-      services.gsignond.plugins = with pkgs.gsignondPlugins; [ lastfm mail oauth ];
       services.udisks2.enable = true;
       services.upower.enable = config.powerManagement.enable;
       services.libinput.enable = mkDefault true;
