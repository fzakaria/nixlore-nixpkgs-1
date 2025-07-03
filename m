From: "Adam" <19240940+ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests: add vaultwarden-litestream integration test
Date: Thu, 03 Jul 2025 00:43:29 +0000
Message-ID: <421944.patch.330812b2089c@nixpkgs.nixlore.dev>
In-Reply-To: <421944@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944/commits/330812b2089c6409da7832201fa83dac40daf14d
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Integration test for Vaultwarden with Litestream continuous replication.
Validates cross-service file access, WAL-mode backup, disaster recovery
with checksum verification, and service restart.

Uses runTest module style per #386873.
---
 maintainers/maintainer-list.nix        |   5 +
 nixos/tests/all-tests.nix              |   1 +
 nixos/tests/vaultwarden-litestream.nix | 130 +++++++++++++++++++++++++
 3 files changed, 136 insertions(+)
 create mode 100644 nixos/tests/vaultwarden-litestream.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f33011282c60..b95b485317f4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -947,6 +947,11 @@
     githubId = 339369;
     name = "Alexander Kjeldaas";
   };
+  ak2k = {
+    github = "ak2k";
+    githubId = 19240940;
+    name = "Adam";
+  };
   akamaus = {
     email = "dmitryvyal@gmail.com";
     github = "akamaus";
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 603f647f0402..88a75d8c24d4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1722,6 +1722,7 @@ in
   vault-dev = runTest ./vault-dev.nix;
   vault-postgresql = runTest ./vault-postgresql.nix;
   vaultwarden = discoverTests (import ./vaultwarden.nix);
+  vaultwarden-litestream = runTest ./vaultwarden-litestream.nix;
   vdirsyncer = runTest ./vdirsyncer.nix;
   vector = import ./vector { inherit runTest; };
   velocity = runTest ./velocity.nix;
diff --git a/nixos/tests/vaultwarden-litestream.nix b/nixos/tests/vaultwarden-litestream.nix
new file mode 100644
index 000000000000..962166e0ce6f
--- /dev/null
+++ b/nixos/tests/vaultwarden-litestream.nix
@@ -0,0 +1,130 @@
+# Integration test: Vaultwarden with Litestream continuous replication.
+# Validates cross-service file access and disaster recovery.
+{ pkgs, lib, ... }:
+let
+  dbPath = "/var/lib/vaultwarden/db.sqlite3";
+  backupPath = "/var/backup/litestream";
+  socketPath = "/run/litestream/litestream.sock";
+  server = "http://localhost:8000";
+  testUser = builtins.toJSON {
+    email = "test@example.com";
+    name = "Test User";
+    masterPasswordHash = "pbkdf2$100000$J0+G2hx3fwLJivASjZNn5g==$VHB/rfRjawuwyHdznIqBxZf+UxzjxpKY3exnDYwO70g=";
+    key = "2.ftF0K4LPgR1vFPl7gLJI6A==|W2c0OIvS4BsFLIrqiGlbVxbnJLWJPMQaLF2kb+E3u1M=";
+    kdf = 0;
+    kdfIterations = 100000;
+  };
+in
+{
+  name = "vaultwarden-litestream";
+  meta = {
+    maintainers = with lib.maintainers; [ ak2k ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services = {
+        vaultwarden = {
+          enable = true;
+          config = {
+            DOMAIN = server;
+            SIGNUPS_ALLOWED = true;
+            DATABASE_URL = dbPath;
+            ROCKET_ADDRESS = "0.0.0.0";
+            ROCKET_PORT = 8000;
+          };
+        };
+
+        litestream = {
+          enable = true;
+          settings = {
+            socket = {
+              enabled = true;
+              path = socketPath;
+            };
+            dbs = [
+              {
+                path = dbPath;
+                replicas = [
+                  {
+                    type = "file";
+                    path = backupPath;
+                  }
+                ];
+              }
+            ];
+          };
+        };
+      };
+
+      users.users.litestream.extraGroups = [ "vaultwarden" ];
+
+      systemd = {
+        services = {
+          vaultwarden.serviceConfig = {
+            # Pre-create the database to ensure WAL mode (idempotent)
+            ExecStartPre = lib.mkAfter "${pkgs.sqlite}/bin/sqlite3 ${dbPath} 'PRAGMA journal_mode=WAL;'";
+          };
+
+          litestream = {
+            after = [ "vaultwarden.service" ];
+            requires = [ "vaultwarden.service" ];
+            serviceConfig = {
+              RuntimeDirectory = "litestream";
+              ExecStartPre = "+/bin/sh -c 'chmod 660 ${dbPath}; chmod 770 /var/lib/vaultwarden'";
+            };
+          };
+        };
+
+        tmpfiles.rules = [
+          "d /var/backup 0755 root root -"
+          "d ${backupPath} 0755 litestream litestream -"
+        ];
+      };
+
+      environment.systemPackages = with pkgs; [
+        curl
+        sqlite
+      ];
+
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("vaultwarden.service")
+    machine.wait_for_open_port(8000)
+    machine.wait_for_unit("litestream.service")
+
+    with subtest("Verify litestream is creating backups on changes"):
+        assert machine.succeed("stat -c '%a %U:%G' ${dbPath}").strip() == "660 vaultwarden:vaultwarden"
+
+        machine.succeed(register_cmd := r"""curl -sf ${server}/identity/accounts/register --json '${testUser}'""")
+        machine.succeed("litestream sync -wait -socket ${socketPath} ${dbPath}")
+        machine.succeed(
+            "litestream restore -o /tmp/restored.db ${dbPath} && "
+            "sqlite3 /tmp/restored.db '.dump' | grep -q test@example.com"
+        )
+
+    with subtest("Simulate disaster recovery"):
+        machine.systemctl("stop vaultwarden.service litestream.service")
+
+        original_checksum = machine.succeed("sqlite3 ${dbPath} '.dump' | cksum").split()[0]
+
+        machine.succeed("rm -f ${dbPath}*")
+
+        machine.succeed("litestream restore ${dbPath}")
+        machine.succeed("chown vaultwarden:vaultwarden ${dbPath} && chmod 660 ${dbPath}")
+        restored_checksum = machine.succeed("sqlite3 ${dbPath} '.dump' | cksum").split()[0]
+
+        assert original_checksum == restored_checksum
+
+    with subtest("Verify service recovery"):
+        machine.systemctl("start litestream.service vaultwarden.service")
+        machine.wait_for_open_port(8000)
+
+        # Vaultwarden returns HTTP 400 when trying to register an existing user
+        assert machine.succeed(register_cmd.replace("-sf", "-s -o /dev/null -w '%{http_code}'")).strip() == "400"
+
+  '';
+}
