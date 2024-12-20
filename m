From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/make-disk-image: fix hybrid and legacy+gpt image generation
Date: Fri, 20 Dec 2024 21:01:11 +0000
Message-ID: <366933.patch.bae7a7ac6798@nixpkgs.nixlore.dev>
In-Reply-To: <366933@nixpkgs.nixlore.dev>
References: <366933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366933/commits/bae7a7ac67989104a71b865e3290ded20fb01499
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent GNU parted from complaining about misaligned partitions for
partitions that aren't supposed to be aligned.
---
 nixos/lib/make-disk-image.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index c711779c2337..ad190c7ade3b 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -279,10 +279,9 @@ let
       "legacy+gpt" = ''
         parted --script $diskImage -- \
           mklabel gpt \
-          mkpart no-fs 1MB 2MB \
+          mkpart no-fs 1MiB 2MiB \
           set 1 bios_grub on \
-          align-check optimal 1 \
-          mkpart primary ext4 2MB 100% \
+          mkpart primary ext4 2MiB 100% \
           align-check optimal 2 \
           print
         ${lib.optionalString deterministic ''
@@ -340,7 +339,6 @@ let
           align-check optimal 1 \
           mkpart no-fs 0 1024KiB \
           set 2 bios_grub on \
-          align-check optimal 2 \
           mkpart primary ext4 $bootSizeMiB 100% \
           align-check optimal 3 \
           print
@@ -535,7 +533,7 @@ let
               ''
                 # Add the GPT at the end
                 gptSpace=$(( 512 * 34 * 1 ))
-                # And include the bios_grub partition; the ext4 partition starts at 2MB exactly.
+                # And include the bios_grub partition; the ext4 partition starts at 2MiB exactly.
                 reservedSpace=$(( gptSpace + 2 * mebibyte ))
               ''
             else if partitionTableType == "legacy" then
