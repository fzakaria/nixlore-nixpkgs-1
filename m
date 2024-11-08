From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/phosh: enable services.graphical-desktop
Date: Fri, 08 Nov 2024 12:12:55 +0000
Message-ID: <354465.patch.66571c8e7d97@nixpkgs.nixlore.dev>
In-Reply-To: <354465@nixpkgs.nixlore.dev>
References: <354465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354465/commits/66571c8e7d976816fdec05360533a7f6b9abefbe
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `services.graphical-desktop` module (code in `nixos/modules/services/misc/graphical-desktop.nix`) is enabled automatically if `services.xserver.enable` or `services.displayManager.enable` is true but this does not cover `phosh`, so enable it manually.
My main motivation for this change is that `fonts.enableDefaultPackages` was set to false, unlike with all (most?) other desktop managers, which causes many characters to not be displayed.
Since enabling `services.graphical-desktop.enable` also enables `hardware.graphics.enable`, I removed the latter option from the `phosh` module.
The `services.graphical-desktop` module also sets `systemd.defaultUnit` to `"graphical.target"` if `services.xserver.autorun` or `services.displayManager.enable` are enabled, with the former option being enabled by default, so I also removed this option from the `phosh` module. This also better aligns with the intent of the user when disabling `services.xserver.autorun`.
---
 nixos/modules/services/x11/desktop-managers/phosh.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/phosh.nix b/nixos/modules/services/x11/desktop-managers/phosh.nix
index e16eace5407c..c78db3a40029 100644
--- a/nixos/modules/services/x11/desktop-managers/phosh.nix
+++ b/nixos/modules/services/x11/desktop-managers/phosh.nix
@@ -157,7 +157,6 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    systemd.defaultUnit = "graphical.target";
     # Inspired by https://gitlab.gnome.org/World/Phosh/phosh/-/blob/main/data/phosh.service
     systemd.services.phosh = {
       wantedBy = [ "graphical.target" ];
@@ -213,7 +212,7 @@ in
 
     security.pam.services.phosh = {};
 
-    hardware.graphics.enable = lib.mkDefault true;
+    services.graphical-desktop.enable = true;
 
     services.gnome.core-shell.enable = true;
     services.gnome.core-os-services.enable = true;
