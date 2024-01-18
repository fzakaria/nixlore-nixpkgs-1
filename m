From: "Kosyrev Serge" <kosyrev.serge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luksroot: allow extra activation commands for complex storage layering cases
Date: Thu, 18 Jan 2024 22:37:14 +0000
Message-ID: <281895.patch.0bd22a5fdbca@nixpkgs.nixlore.dev>
In-Reply-To: <281895@nixpkgs.nixlore.dev>
References: <281895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281895/commits/0bd22a5fdbcab57a65dfa90c515a9ce30d7d1315
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables, e.g.  raid1-over-integrity-over-luks, with a sister PR.
---
 nixos/modules/system/boot/luksroot.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 221e90b6f38f..b708924fb799 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -152,6 +152,9 @@ let
     cschange = "cryptsetup luksChangeKey ${dev.device} ${optionalString (dev.header != null) "--header=${dev.header}"}";
     fido2luksCredentials = dev.fido2.credentials ++ optional (dev.fido2.credential != null) dev.fido2.credential;
   in ''
+    # Custom device activation commands
+    ${dev.activationCommands}
+
     # Wait for luksRoot (and optionally keyFile and/or header) to appear, e.g.
     # if on a USB drive.
     wait_target "device" ${dev.device} || die "${dev.device} is unavailable"
@@ -860,6 +863,20 @@ in
             });
           };
 
+          activationCommands = mkOption {
+            type = types.lines;
+            default = "";
+            example = ''
+              integritysetup open /dev/sda integ-left
+              integritysetup open /dev/sdb integ-right
+              $${systemd}/bin/udevadm trigger /dev/md126
+              $${systemd}/bin/udevadm settle
+            '';
+            description = ''
+              Commands that should be run to activate our LUKS device, before we wait for it to appear.
+            '';
+          };
+
           preOpenCommands = mkOption {
             type = types.lines;
             default = "";
