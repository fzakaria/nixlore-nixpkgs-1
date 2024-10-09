From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/make-disk-image: Remove hack that cleans up machine-id
Date: Wed, 09 Oct 2024 13:35:30 +0000
Message-ID: <347493.patch.627221c26208@nixpkgs.nixlore.dev>
In-Reply-To: <347493@nixpkgs.nixlore.dev>
References: <347493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347493/commits/627221c26208d7ed3db88bb4b07cf4e40e4e7a7f
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

machine-id is not written by the install bootloader step anymore
so this step is also not needed
---
 nixos/lib/make-disk-image.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index a943edb7b574..10e3b22f4cec 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -616,9 +616,6 @@ let format' = format; in let
         # __noChroot for example).
         export HOME=$TMPDIR
         NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root $mountPoint -- /nix/var/nix/profiles/system/bin/switch-to-configuration boot
-
-        # The above scripts will generate a random machine-id and we don't want to bake a single ID into all our images
-        rm -f $mountPoint/etc/machine-id
       ''}
 
       # Set the ownerships of the contents. The modes are set in preVM.
