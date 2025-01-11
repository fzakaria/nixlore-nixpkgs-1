From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rustic: add basic nixos integration test with prometheus metrics check
Date: Sat, 11 Jan 2025 21:38:23 +0000
Message-ID: <373042.patch.c0a05cbe3691@nixpkgs.nixlore.dev>
In-Reply-To: <373042@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042/commits/c0a05cbe3691f7fe6f8804b6d8f9642bbd514f2b
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |   1 +
 nixos/tests/rustic.nix             | 102 +++++++++++++++++++++++++++++
 pkgs/by-name/ru/rustic/package.nix |   3 +
 3 files changed, 106 insertions(+)
 create mode 100644 nixos/tests/rustic.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 56653b64e5c7..b6adb6376a9e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -915,6 +915,7 @@ in {
   rsyslogd = handleTest ./rsyslogd.nix {};
   rtkit = runTest ./rtkit.nix;
   rtorrent = handleTest ./rtorrent.nix {};
+  rustic = handleTest ./rustic.nix {};
   rustls-libssl = handleTest ./rustls-libssl.nix {};
   rxe = handleTest ./rxe.nix {};
   sabnzbd = handleTest ./sabnzbd.nix {};
diff --git a/nixos/tests/rustic.nix b/nixos/tests/rustic.nix
new file mode 100644
index 000000000000..1e3b12097000
--- /dev/null
+++ b/nixos/tests/rustic.nix
@@ -0,0 +1,102 @@
+import ./make-test-python.nix (
+  { pkgs, ... }:
+  {
+    name = "rustic";
+    meta.maintainers = with pkgs.lib.maintainers; [
+      ekleog
+      nobbz
+      pmw
+    ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        services.rustic = {
+          enable = true;
+          profiles."rustic" = {
+            repository = {
+              repository = "/root/repo";
+              password = "foobar"; # obviously don't do that
+            };
+            forget = {
+              keep-last = 1;
+            };
+          };
+          backups.fs.files = {
+            sources = [ "/root/backup" ];
+            startAt = "minutely";
+            pipeJsonInto.prometheus.nodeExporterCollectorFolder = "/root/prometheus-text";
+          };
+          checks.regularly = {
+            startAt = "minutely";
+          };
+          prune = {
+            enable = true;
+            startAt = "minutely";
+          };
+        };
+
+        # Disable the timers, as nixos testing seems ill-adapted to timers
+        systemd.timers.rustic-backup-fs.enable = false;
+        systemd.timers.rustic-check-regularly.enable = false;
+        systemd.timers.rustic-prune.enable = false;
+      };
+
+    testScript = ''
+      # Initialize the repository
+      machine.succeed("mkdir /root/{backup,repo,prometheus-text}")
+      machine.succeed("touch /root/backup/first-file")
+      machine.succeed("rustic init")
+
+      # Make a first backup
+      machine.succeed("systemctl start rustic-backup-fs.service")
+
+      # Check we made one valid backup
+      machine.succeed("rustic snapshots") # debug
+      machine.succeed("rustic list snapshots | wc -l | egrep '^1$'")
+      machine.succeed("rustic check --read-data")
+
+      # Validate the prometheus metrics file was written
+      machine.succeed("ls /root/prometheus-text | wc -l | egrep '^1$'")
+
+      # Restore the first backup
+      machine.succeed("mkdir /root/restore-1")
+      machine.succeed("rustic restore latest /root/restore-1")
+      machine.succeed("ls /root/restore-1/root/backup | grep first-file")
+
+      # Add one file and make a new backup
+      machine.succeed("touch /root/backup/second-file")
+      machine.succeed("systemctl start rustic-backup-fs.service")
+      machine.succeed("systemctl start rustic-check-regularly.service")
+
+      # Check we have a second valid backup
+      machine.succeed("rustic snapshots") # debug
+      machine.succeed("rustic list snapshots | wc -l | egrep '^2$'")
+      machine.succeed("rustic check --read-data")
+
+      # Validate we overwrote the prometheus metrics file, without adding a new one
+      machine.succeed("ls /root/prometheus-text | wc -l | egrep '^1$'")
+
+      # Restore the second backup
+      machine.succeed("mkdir /root/restore-2")
+      machine.succeed("rustic restore latest /root/restore-2")
+      machine.succeed("ls /root/restore-2/root/backup | grep first-file")
+      machine.succeed("ls /root/restore-2/root/backup | grep second-file")
+
+      # Prune the first backup
+      machine.succeed("systemctl start rustic-prune.service")
+      machine.succeed("systemctl start rustic-check-regularly.service")
+
+      # Check we only have one backup left
+      machine.succeed("rustic snapshots") # debug
+      machine.succeed("rustic list snapshots | wc -l | egrep '^1$'")
+      machine.succeed("rustic check --read-data")
+
+      # Restore the second backup again, checking we didn't, just now, delete it
+      machine.succeed("mkdir /root/restore-3")
+      machine.succeed("rustic restore latest /root/restore-3")
+      machine.succeed("ls /root/restore-3/root/backup | grep first-file")
+      machine.succeed("ls /root/restore-3/root/backup | grep second-file")
+    '';
+  }
+)
diff --git a/pkgs/by-name/ru/rustic/package.nix b/pkgs/by-name/ru/rustic/package.nix
index cc9a6a6f412b..bb4806cd0274 100644
--- a/pkgs/by-name/ru/rustic/package.nix
+++ b/pkgs/by-name/ru/rustic/package.nix
@@ -7,6 +7,7 @@
   SystemConfiguration,
   installShellFiles,
   nix-update-script,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -39,6 +40,8 @@ rustPlatform.buildRustPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
+  passthru.tests.nixos = nixosTests.rustic;
+
   meta = {
     homepage = "https://github.com/rustic-rs/rustic";
     changelog = "https://github.com/rustic-rs/rustic/blob/${src.rev}/CHANGELOG.md";
