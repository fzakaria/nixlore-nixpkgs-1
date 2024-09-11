From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/iso-image: mount squashfs with threads=multi
Date: Wed, 11 Sep 2024 05:21:50 +0000
Message-ID: <341149.patch.ff8b2d516255@nixpkgs.nixlore.dev>
In-Reply-To: <341149@nixpkgs.nixlore.dev>
References: <341149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341149/commits/ff8b2d5162558d80646b2f4f393e239414071f5e
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index e516d8ea6f8b..2aa71aca0834 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -726,7 +726,7 @@ in
     "/nix/.ro-store" = mkImageMediaOverride
       { fsType = "squashfs";
         device = "/iso/nix-store.squashfs";
-        options = [ "loop" ];
+        options = [ "loop" "threads=multi" ];
         neededForBoot = true;
       };
 
