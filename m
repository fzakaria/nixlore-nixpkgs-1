From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] nixos/installation-cd-graphical-base: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:14 +0000
Message-ID: <335631.patch.e6da97a16038@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/e6da97a16038c423d033feed60e5eb3ce3266b71
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/cd-dvd/installation-cd-graphical-base.nix     | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
index 7f7ab9ede47e..f4a2884964f5 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
@@ -1,10 +1,6 @@
 # This module contains the basic configuration for building a graphical NixOS
 # installation CD.
-
 { lib, pkgs, ... }:
-
-with lib;
-
 {
   imports = [ ./installation-cd-base.nix ];
 
@@ -26,7 +22,7 @@ with lib;
 
   # Provide networkmanager for easy wireless configuration.
   networking.networkmanager.enable = true;
-  networking.wireless.enable = mkImageMediaOverride false;
+  networking.wireless.enable = lib.mkImageMediaOverride false;
 
   # KDE complains if power management is disabled (to be precise, if
   # there is no power management backend such as upower).
