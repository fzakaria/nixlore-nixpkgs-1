From: "Charlie Wilkin" <charlie@busyboredom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/restic: Add tests for elevated read
Date: Thu, 11 Apr 2024 01:12:47 +0000
Message-ID: <303253.patch.572e6a075363@nixpkgs.nixlore.dev>
In-Reply-To: <303253@nixpkgs.nixlore.dev>
References: <303253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303253/commits/572e6a0753635e93ef85b0d48ffc8994b8921253
X-GitHub-Login: busyboredom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add test covering the optional elevated read permission functionality
of the restic service.
---
 nixos/modules/services/backup/restic.nix |  2 +-
 nixos/tests/restic.nix                   | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 4838580b9ea9..dde95148fb69 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -300,7 +300,7 @@ in
       mapAttrs'
         (name: backup: nameValuePair "restic-backups-${name}" {
            source = "${backup.package}/bin/restic";
-           owner = "${backup.user}";
+           owner = backup.user;
            group = "restic";
            permissions = "u=rwx,g=,o=";
            capabilities = "cap_dac_read_search=+ep";
diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index 4111720cf6be..2483afdae567 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -3,6 +3,7 @@ import ./make-test-python.nix (
 
   let
     remoteRepository = "/root/restic-backup";
+    userRepository = "/home/alice/restic-backup";
     remoteFromFileRepository = "/root/restic-backup-from-file";
     remoteNoInitRepository = "/root/restic-backup-no-init";
     rcloneRepository = "rclone:local:/root/restic-rclone-backup";
@@ -26,6 +27,7 @@ import ./make-test-python.nix (
         echo some_other_file > $out/some_other_file
         mkdir $out/a_dir
         echo a_file > $out/a_dir/a_file
+        echo someone_elses_file > $out/someone_elses_file
       '';
     };
 
@@ -101,9 +103,21 @@ import ./make-test-python.nix (
               pruneOpts = [ "--keep-last 1" ];
               checkOpts = [ "--some-check-option" ];
             };
+            elevated-backup = {
+              inherit passwordFile exclude pruneOpts;
+              initialize = true;
+              user = "alice";
+              paths = [ "/opt/a_dir" "/opt/someone_elses_file" ];
+              repository = userRepository;
+              elevatedReadPermission = true;
+            };
           };
 
           environment.sessionVariables.RCLONE_CONFIG_LOCAL_TYPE = "local";
+
+          users.users.alice = {
+            isNormalUser = true;
+          };
         };
     };
 
@@ -114,6 +128,7 @@ import ./make-test-python.nix (
           "restic-remotebackup snapshots",
           'restic-remote-from-file-backup snapshots"',
           "restic-rclonebackup snapshots",
+          "restic-elevated-backup snapshots",
           "grep 'backup.* /opt' /root/fake-restic.log",
       )
       server.succeed(
@@ -122,6 +137,8 @@ import ./make-test-python.nix (
           "touch /opt/excluded_file_1 /opt/excluded_file_2",
           "mkdir -p /root/restic-rclone-backup",
           "restic-remote-noinit-backup init",
+          "chown root:root /opt/someone_elses_file",
+          "chmod 0600 /opt/someone_elses_file",
 
           # test that remotebackup runs custom commands and produces a snapshot
           "timedatectl set-time '2016-12-13 13:45'",
@@ -151,6 +168,10 @@ import ./make-test-python.nix (
           "systemctl start restic-backups-rclonebackup.service",
           'restic-rclonebackup snapshots --json | ${pkgs.jq}/bin/jq "length | . == 1"',
 
+          # test that remote-elevated-backup produces a snapshot
+          "systemctl start restic-backups-elevated-backup.service",
+          'restic-elevated-backup snapshots --json | ${pkgs.jq}/bin/jq "length | . == 1"',
+
           # test that custompackage runs both `restic backup` and `restic check` with reasonable commandlines
           "systemctl start restic-backups-custompackage.service",
           "grep 'backup' /root/fake-restic.log",
