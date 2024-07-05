From: "Peter Bex" <sjamaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use pbkdf2 in luksFormat example
Date: Fri, 05 Jul 2024 07:20:53 +0000
Message-ID: <324753.patch.06e35ffdf3ea@nixpkgs.nixlore.dev>
In-Reply-To: <324753@nixpkgs.nixlore.dev>
References: <324753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324753/commits/06e35ffdf3ea47374dc7eeb836bde00a7d5a10ee
X-GitHub-Login: sjamaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When installing NixOS from a minimal image, these instructions are available but they won't work if you intend to boot from the partition.

See also the discourse topic here: https://discourse.nixos.org/t/grub-fails-to-decrypt-boot-partition-are-my-configs-at-fault/43709

Power-users who want to use Argon2 will know what to do anyway. This is aimed at helping out hapless users who are stuck on the minimal boot image, reading the manual there.
---
 .../doc/manual/configuration/luks-file-systems.section.md  | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/luks-file-systems.section.md b/nixos/doc/manual/configuration/luks-file-systems.section.md
index 4d2f625073d4..e6f921866edd 100644
--- a/nixos/doc/manual/configuration/luks-file-systems.section.md
+++ b/nixos/doc/manual/configuration/luks-file-systems.section.md
@@ -6,7 +6,7 @@ Ext4 file system on the device
 `/dev/disk/by-uuid/3f6b0024-3a44-4fde-a43a-767b872abe5d`:
 
 ```ShellSession
-# cryptsetup luksFormat /dev/disk/by-uuid/3f6b0024-3a44-4fde-a43a-767b872abe5d
+# cryptsetup luksFormat --pbkdf pbkdf2 /dev/disk/by-uuid/3f6b0024-3a44-4fde-a43a-767b872abe5d
 
 WARNING!
 ========
@@ -22,6 +22,11 @@ Enter passphrase for /dev/disk/by-uuid/3f6b0024-3a44-4fde-a43a-767b872abe5d: ***
 # mkfs.ext4 /dev/mapper/crypted
 ```
 
+Note that we use the `pbkdf2` key derivation function. This is required
+if you need to boot from this partition, because grub currently cannot
+handle the default key derivation function Argon2, which would render
+the partition unbootable.
+
 The LUKS volume should be automatically picked up by
 `nixos-generate-config`, but you might want to verify that your
 `hardware-configuration.nix` looks correct. To manually ensure that the
