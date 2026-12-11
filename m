From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cinnamon: Fix velocitty category
Date: Fri, 11 Dec 2026 13:09:42 +0000
Message-ID: <600791.patch.01a5c65d903c@nixpkgs.nixlore.dev>
In-Reply-To: <600791@nixpkgs.nixlore.dev>
References: <600791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600791/commits/01a5c65d903c68bb7da718b44acf5ea77d4e9a12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is of course a xapp :-)
---
 nixos/modules/services/desktop-managers/cinnamon.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/cinnamon.nix b/nixos/modules/services/desktop-managers/cinnamon.nix
index a4671c263557..719c99bd48a4 100644
--- a/nixos/modules/services/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/desktop-managers/cinnamon.nix
@@ -286,11 +286,9 @@ in
       environment.systemPackages =
         with pkgs;
         utils.removePackagesByName [
-          # cinnamon team apps
+          # Cinnamon XApps
           bulky
           warpinator
-
-          # cinnamon xapp
           clockenstein
           xepub
           xviewer
@@ -299,12 +297,12 @@ in
           pix
           superlight
           unfold
+          velocitty
 
-          # external apps shipped with linux-mint
+          # External apps shipped with Linux Mint
           celluloid
           gnome-calculator
           gucharmap
-          velocitty
         ] config.environment.cinnamon.excludePackages;
     })
   ];
