From: "Emil Thorsoe" <jekarlson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enableAllTerminfo: re-add unbroken contour
Date: Wed, 27 Nov 2024 10:17:40 +0000
Message-ID: <359542.patch.92a4d1d60df2@nixpkgs.nixlore.dev>
In-Reply-To: <359542@nixpkgs.nixlore.dev>
References: <359542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359542/commits/92a4d1d60df2ee3fac4f3989fdff2cd8019a9f20
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/terminfo.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
index 78d4847092d5..53ae04f236ab 100644
--- a/nixos/modules/config/terminfo.nix
+++ b/nixos/modules/config/terminfo.nix
@@ -27,9 +27,6 @@
     # This should not contain packages that are broken or can't build, since it
     # will break this expression
     #
-    # Currently broken packages:
-    # - contour
-    #
     # can be generated with:
     # lib.attrNames (lib.filterAttrs
     #  (_: drv: (builtins.tryEval (lib.isDerivation drv && drv ? terminfo)).value)
@@ -39,6 +36,7 @@
         with pkgs.pkgsBuildBuild;
         [
           alacritty
+          contour
           foot
           kitty
           mtm
