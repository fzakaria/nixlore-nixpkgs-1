From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unifi: fix stop behavior
Date: Sun, 28 Jul 2024 04:08:15 +0000
Message-ID: <330574.patch.b38fd353d4ac@nixpkgs.nixlore.dev>
In-Reply-To: <330574@nixpkgs.nixlore.dev>
References: <330574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330574/commits/b38fd353d4ac87575bfd135af43fbed6e5ef88ad
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous stop behavior for unifi resulted in systems waiting
for up to 5 minutes for Unifi to be killed. Use SuccessExitStatus
and KillMode to avoid errors from systemd while letting it exit
in a reasonable amount of time.
---
 nixos/modules/services/networking/unifi.nix | 13 ++++++-------
 nixos/tests/unifi.nix                       |  6 ++++++
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index 38908e3d6f1d..0e21739906c4 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -1,4 +1,4 @@
-{ config, options, lib, pkgs, utils, ... }:
+{ config, lib, pkgs, ... }:
 let
   cfg = config.services.unifi;
   stateDir = "/var/lib/unifi";
@@ -128,16 +128,15 @@ in
         Type = "simple";
         ExecStart = "${cmd} start";
         ExecStop = "${cmd} stop";
+        # Send the signal to the main process so it can clean up its child processes.
+        KillMode = "mixed";
+        # 0 and SIGTERM (143 from bash) indicate successful exit.
+        SuccessExitStatus = 143;
         Restart = "on-failure";
-        TimeoutSec = "5min";
+        TimeoutSec = lib.mkDefault 30;
         User = "unifi";
         UMask = "0077";
         WorkingDirectory = "${stateDir}";
-        # the stop command exits while the main process is still running, and unifi
-        # wants to manage its own child processes. this means we have to set KillSignal
-        # to something the main process ignores, otherwise every stop will have unifi.service
-        # fail with SIGTERM status.
-        KillSignal = "SIGCONT";
 
         # Hardening
         AmbientCapabilities = "";
diff --git a/nixos/tests/unifi.nix b/nixos/tests/unifi.nix
index 789b11b55985..fd06255a14ea 100644
--- a/nixos/tests/unifi.nix
+++ b/nixos/tests/unifi.nix
@@ -27,7 +27,13 @@ let
 
     testScript = ''
       server.wait_for_unit("unifi.service")
+      server.succeed("systemctl show unifi.service | grep -q 'ActiveState=active'")
       server.wait_until_succeeds("curl -Lk https://localhost:8443 >&2", timeout=300)
+      server.succeed("systemctl stop unifi.service")
+      server.succeed("systemctl show unifi.service | grep -q 'ActiveState=inactive'")
+      server.succeed("systemctl start unifi.service")
+      server.wait_for_unit("unifi.service")
+      server.succeed("systemctl show unifi.service | grep -q 'ActiveState=active'")
     '';
   };
 in with pkgs; {
