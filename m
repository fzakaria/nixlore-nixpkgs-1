From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/postgresql: set Restart=always for postgresql.service
Date: Sat, 12 Jul 2025 15:16:00 +0000
Message-ID: <424625.patch.6ae194e41947@nixpkgs.nixlore.dev>
In-Reply-To: <424625@nixpkgs.nixlore.dev>
References: <424625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424625/commits/6ae194e419471d9f6afe98e988cc2be172f72479
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...including a slightly more careful config around restarts, i.e.

* We have intervals of 5 seconds between restarts instead of 100ms.

* If we exceed 5 start attempts in 5*120s (with 120s being the timeout),
  start job gets rate-limited and thus aborted. Do note that there are
  at most 5 start attempts allowed in ~625s by default. If the startup
  fails very quickly, either wait until the rate-limit is over or reset
  the counter using `systemctl reset-failed postgresql.service`.

* The interval of 625s (plus 5s of buffer) are automatically derived
  from RestartSec & TimeoutSec. Changing either will also affect
  StartLimitIntervalSec unless overridden with `mkForce`.
---
 nixos/modules/services/databases/postgresql.nix | 17 ++++++++++++++++-
 nixos/tests/postgresql/postgresql.nix           |  6 ++++++
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index f22d18aabe84..84a99bcb329b 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -826,6 +826,8 @@ in
 
           ExecStart = "${cfg.finalPackage}/bin/postgres";
 
+          Restart = "always";
+
           # Hardening
           CapabilityBoundingSet = [ "" ];
           DevicePolicy = "closed";
@@ -877,7 +879,20 @@ in
         })
       ];
 
-      unitConfig.RequiresMountsFor = "${cfg.dataDir}";
+      unitConfig =
+        let
+          inherit (config.systemd.services.postgresql.serviceConfig) TimeoutSec;
+          maxTries = 5;
+          bufferSec = 5;
+        in
+        {
+          RequiresMountsFor = "${cfg.dataDir}";
+
+          # The max. time needed to perform `maxTries` start attempts of systemd
+          # plus a bit of buffer time (bufferSec) on top.
+          StartLimitIntervalSec = TimeoutSec * maxTries + bufferSec;
+          StartLimitBurst = maxTries;
+        };
     };
 
     systemd.services.postgresql-setup = {
diff --git a/nixos/tests/postgresql/postgresql.nix b/nixos/tests/postgresql/postgresql.nix
index e77ec7897547..456cacb54830 100644
--- a/nixos/tests/postgresql/postgresql.nix
+++ b/nixos/tests/postgresql/postgresql.nix
@@ -101,6 +101,12 @@ let
           machine.fail(check_count("SELECT * FROM sth;", 4))
           machine.succeed(check_count("SELECT xpath('/test/text()', doc) FROM xmltest;", 1))
 
+          with subtest("killing postgres process should trigger an automatic restart"):
+              machine.succeed("systemctl kill -s KILL postgresql")
+
+              machine.wait_until_succeeds("systemctl is-active postgresql.service")
+              machine.wait_until_succeeds("systemctl is-active postgresql.target")
+
           with subtest("Backup service works"):
               machine.succeed(
                   "systemctl start ${backupService}.service",
