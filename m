From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] wip
Date: Thu, 27 Jun 2024 23:06:58 +0000
Message-ID: <323033.patch.836c6ae960a2@nixpkgs.nixlore.dev>
In-Reply-To: <323033@nixpkgs.nixlore.dev>
References: <323033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323033/commits/836c6ae960a250ddacceba1ccc00a7f0093d3c63
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/iroh.nix | 9 +++++----
 nixos/tests/iroh.nix                                | 5 +++--
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/iroh.nix b/nixos/modules/services/network-filesystems/iroh.nix
index 91c1510be2e1..80fb3c9dd970 100644
--- a/nixos/modules/services/network-filesystems/iroh.nix
+++ b/nixos/modules/services/network-filesystems/iroh.nix
@@ -235,12 +235,10 @@ in
     # Define the systemd service.
     systemd.services.iroh = {
       after = [ "network-online.target" ];
-      before = [ "multi-user.target" ];
-      wantedBy = [ "multi-user.target" ];
 
       path = [ "/run/wrappers" pkgs.iroh ];
 
-      environment.IROH_DATA_DIR = cfg.dataDir;
+      #environment.IROH_DATA_DIR = cfg.dataDir;
 
       # preStart
       # postStop
@@ -253,9 +251,12 @@ in
         #Group = cfg.group;
 
         DynamicUser = true;
+        # /var/lib/iroh -> /var/lib/private/iroh
         StateDirectory = "iroh";
+        # /var/log/iroh -> /var/log/private/iroh
+        LogsDirectory = "iroh";
+
         #CacheDirectory = "";
-        #LogsDirectory = "";
         #ReadWritePaths = cfg.dataDir;
 
         # # Make sure the socket units are started before ipfs.service
diff --git a/nixos/tests/iroh.nix b/nixos/tests/iroh.nix
index 15643bf69c96..2c7916e25d08 100644
--- a/nixos/tests/iroh.nix
+++ b/nixos/tests/iroh.nix
@@ -17,7 +17,7 @@ in
       services.iroh = {
         enable = true;
         listenPort = listenPort;
-        dataDir = "/mnt/iroh";
+        #dataDir = "/mnt/iroh";
       };
     };
     # read = { config, ... }: {
@@ -31,8 +31,9 @@ in
     write.wait_for_open_port(${toString listenPort})
 
     with subtest("Add and retrieve data"):
+        machine.succeed("echo fnord0 >> test-data")
         iroh_hash = machine.succeed(
-            "echo fnord0 >> test-data && su alice -l -c 'iroh blob add test-data' | grep Blob | cut -d ':' -f 2 | tr -d ' '"
+            "su alice -l -c 'iroh blob add test-data' | grep Blob | cut -d ':' -f 2 | tr -d ' '"
         )
         machine.succeed(f"iroh blob get {iroh_hash} output.txt")
         machine.succeed("cat output.txt | grep fnord0")
