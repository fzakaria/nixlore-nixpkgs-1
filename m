From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/41] hacky override for secure boot filesystems
Date: Mon, 11 Dec 2023 15:09:46 +0000
Message-ID: <273567.patch.8fab616c200e@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/8fab616c200e91eb7163e69ce87d419fe6c8f0c2
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image-secureboot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image-secureboot.nix b/nixos/modules/installer/cd-dvd/iso-image-secureboot.nix
index 21fbc5189c7c..81aed98faaa1 100644
--- a/nixos/modules/installer/cd-dvd/iso-image-secureboot.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image-secureboot.nix
@@ -241,7 +241,7 @@ in
 
     boot.loader.grub.enable = false;
 
-    fileSystems = {
+    fileSystems = mkImageMediaOverride {
       "/" = mkImageMediaOverride
         {
           fsType = "tmpfs";
