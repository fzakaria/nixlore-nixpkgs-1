From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bcachefs: skip loading key if we already have it
Date: Sun, 02 Jun 2024 15:53:53 +0000
Message-ID: <316695.patch.6a6f6b031596@nixpkgs.nixlore.dev>
In-Reply-To: <316695@nixpkgs.nixlore.dev>
References: <316695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316695/commits/6a6f6b0315961da563bbbf015782dd81539200b5
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This approach isn't ideal, but I'm not aware of any way of checking if
the correct key for a filesystem is already loaded. I've asked about
this on the bcachefs IRC and maybe we'll have something at some point,
but until then maybe this approach makes sense.

This also still produces multiple prompts if the same filesystem is
mounted in multiple places, though unlocking the filesystem succeeds
if the passphrase is typed in the first time and the remaining prompts
are dismissed with a blank entry. Maybe it would make more sense to
have an unlock service per device rather than per mountpoint?
---
 nixos/modules/tasks/filesystems/bcachefs.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index d7e83464391c..b90760008caa 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -90,6 +90,7 @@ let
         ExecCondition = "${pkgs.bcachefs-tools}/bin/bcachefs unlock -c \"${device}\"";
         Restart = "on-failure";
         RestartMode = "direct";
+        RuntimeDirectory = "unlock";
         # Ideally, this service would lock the key on stop.
         # As is, RemainAfterExit doesn't accomplish anything.
         RemainAfterExit = true;
@@ -97,15 +98,20 @@ let
       script = let
         unlock = ''${pkgs.bcachefs-tools}/bin/bcachefs unlock "${device}"'';
         unlockInteractively = ''${config.boot.initrd.systemd.package}/bin/systemd-ask-password --timeout=0 "enter passphrase for ${name}" | exec ${unlock}'';
-      in if useClevis fs then ''
+      in ''
+        # try mounting it temporarily; if that succeeds, the key is
+        # already loaded and we don't need to do any more
+        if unshare -m mount -t bcachefs ${device} -o X-mount.mkdir /run/unlock/tmp ; then
+           exit 0
+        fi
+      '' + (lib.optionalString (useClevis fs) ''
         if ${config.boot.initrd.clevis.package}/bin/clevis decrypt < "/etc/clevis/${device}.jwe" | ${unlock}
         then
           printf "unlocked ${name} using clevis\n"
-        else
-          printf "falling back to interactive unlocking...\n"
-          ${unlockInteractively}
+          exit 0
         fi
-      '' else ''
+        printf "falling back to interactive unlocking...\n"
+      '') + ''
         ${unlockInteractively}
       '';
     };
@@ -154,6 +160,7 @@ in
         # do we need this? boot/systemd.nix:566 & boot/systemd/initrd.nix:357
         "bcachefs" = "${pkgs.bcachefs-tools}/bin/bcachefs";
         "mount.bcachefs" = "${pkgs.bcachefs-tools}/bin/mount.bcachefs";
+        "unshare" = "${pkgs.util-linux}/bin/unshare";
       };
       boot.initrd.extraUtilsCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
         copy_bin_and_libs ${pkgs.bcachefs-tools}/bin/bcachefs
