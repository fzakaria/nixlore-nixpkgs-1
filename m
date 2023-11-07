From: "Robert Obryk" <robryk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic: test that `initialize = false` works correctly
Date: Tue, 07 Nov 2023 20:12:51 +0000
Message-ID: <266132.patch.b1595ae6d33b@nixpkgs.nixlore.dev>
In-Reply-To: <266132@nixpkgs.nixlore.dev>
References: <266132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266132/commits/b1595ae6d33b938cb856e34a9e941b77e7b1ad17
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a test that was proposed in #264849, which was not merged in favour of #264882.

Based-on-patch-by: "Patrick Steinhardt" <ps@pks.im>
---
 nixos/tests/restic.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index 868ccb7efd74..6cf5ca93d144 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -120,8 +120,15 @@ import ./make-test-python.nix (
           "cp -rT ${testDir} /opt",
           "touch /opt/excluded_file_1 /opt/excluded_file_2",
           "mkdir -p /root/restic-rclone-backup",
-          "restic-remote-noinit-backup init",
+      )
+
+      server.fail(
+          # test that noinit backup in fact does not initialize the repository
+          # and thus fails without a pre-initialized repository
+          "systemctl start restic-backups-remote-noinit-backup.service",
+      )
 
+      server.succeed(
           # test that remotebackup runs custom commands and produces a snapshot
           "timedatectl set-time '2016-12-13 13:45'",
           "systemctl start restic-backups-remotebackup.service",
@@ -137,7 +144,8 @@ import ./make-test-python.nix (
           "systemctl start restic-backups-remote-from-file-backup.service",
           'restic-remote-from-file-backup snapshots --json | ${pkgs.jq}/bin/jq "length | . == 1"',
 
-          # test that remote-noinit-backup produces a snapshot
+          # test that remote-noinit-backup produces a snapshot once initialized
+          "restic-remote-noinit-backup init",
           "systemctl start restic-backups-remote-noinit-backup.service",
           'restic-remote-noinit-backup snapshots --json | ${pkgs.jq}/bin/jq "length | . == 1"',
 
