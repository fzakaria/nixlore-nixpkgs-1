From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/41] iso-image: add minicmd to grub image for `exit`
Date: Mon, 11 Dec 2023 15:09:24 +0000
Message-ID: <273567.patch.cf52f3614990@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/cf52f3614990de2acb49f73b0b797ed39bbd763e
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 7a6b1f880671..f269c01af95d 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -276,6 +276,9 @@ let
       # Allows rebooting into firmware setup interface
       "efifwsetup"
 
+      # Provides `exit`, for passing on to the next thing in the EFI boot order
+      "minicmd"
+
       # EFI Graphics Output Protocol
       "efi_gop"
 
