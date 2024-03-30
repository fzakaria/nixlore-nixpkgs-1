From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Avoid `substituteAll` in nixos/modules/installer/cd-dvd/iso-image.nix
Date: Sat, 30 Mar 2024 21:54:19 +0000
Message-ID: <300329.patch.6326b908d516@nixpkgs.nixlore.dev>
In-Reply-To: <300329@nixpkgs.nixlore.dev>
References: <300329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300329/commits/6326b908d516aff39339eb07b48b96a2d1499889
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index f5b6af3a6b7f..1bf3d58f12a0 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -828,10 +828,10 @@ in
         { source = config.isoImage.splashImage;
           target = "/isolinux/background.png";
         }
-        { source = pkgs.substituteAll  {
+        { source = pkgs.substitute {
             name = "isolinux.cfg";
             src = pkgs.writeText "isolinux.cfg-in" isolinuxCfg;
-            bootRoot = "/boot";
+            substitutions = [ "--subst-var-by" "bootRoot" "/boot" ];
           };
           target = "/isolinux/isolinux.cfg";
         }
