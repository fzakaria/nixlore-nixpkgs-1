From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] wip
Date: Thu, 27 Jun 2024 23:07:00 +0000
Message-ID: <323033.patch.b07bf46cc498@nixpkgs.nixlore.dev>
In-Reply-To: <323033@nixpkgs.nixlore.dev>
References: <323033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323033/commits/b07bf46cc498895ca5706eb360048d2184c245b8
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/iroh.nix     | 46 +++++++++++--------
 nixos/tests/iroh.nix                          | 17 ++++---
 2 files changed, 37 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/iroh.nix b/nixos/modules/services/network-filesystems/iroh.nix
index 3e47e21819f9..9005231eb587 100644
--- a/nixos/modules/services/network-filesystems/iroh.nix
+++ b/nixos/modules/services/network-filesystems/iroh.nix
@@ -94,20 +94,25 @@ in
 
       package = mkPackageOption pkgs "iroh" { };
 
+      # NB: This is READ ONLY because there's no way to configure the listen port; iroh exposes as
+      # few configuration knobs as possible. The default port can be read from this read-only
+      # option, but if a different port is chosen by the service it has to be retrieved another way.
       listenPort = mkOption {
-        description = "Address iroh listens on for connections from other nodes. If the port is taken iroh will choose a random port to listen on. This port is NOT automatically opened in the firewall.";
+        description = "Address iroh listens on for connections from other nodes. If the port is taken iroh will choose a random port to listen on, so it can't be configured. This port is NOT automatically opened in the firewall.";
         type = types.port;
+        readOnly = true;
         default = listenPort;
       };
 
       rpcPort = mkOption {
-        description = "Port for localhost-only Remote Procedure Calls, used to control an iroh node from another process. If the port is taken iroh will fail to start.";
+        description = "Port for localhost-only Remote Procedure Calls, used to control an iroh node from another process. If the port is taken iroh will fail to start. This port is NOT automatically opened in the firewall.";
         type = types.port;
+        readOnly = true;
         default = rpcPort;
       };
 
       metricsPort = mkOption {
-        description = "Port at which metrics data is served. By default it is not enabled. Value must be -1 to disable serving metrics, or a valid port number.";
+        description = "Port at which metrics data is served. By default it is not enabled. Value must be -1 to disable serving metrics, or a valid port number. This port is NOT automatically opened in the firewall.";
         type = types.either ( types.ints.between (-1) (-1) ) types.port;
         default = metricsPort;
       };
@@ -124,17 +129,17 @@ in
         default = null;
       };
 
-      user = mkOption {
-        type = types.str;
-        default = "iroh";
-        description = "User under which the Iroh daemon runs.";
-      };
+      # user = mkOption {
+      #   type = types.str;
+      #   default = "iroh";
+      #   description = "User under which the Iroh daemon runs.";
+      # };
 
-      group = mkOption {
-        type = types.str;
-        default = "iroh";
-        description = "Group under which the Iroh daemon runs.";
-      };
+      # group = mkOption {
+      #   type = types.str;
+      #   default = "iroh";
+      #   description = "Group under which the Iroh daemon runs.";
+      # };
 
       # TODO can we get rid of this when running with a systemd StateDir? Perhaps we only want it as
       # a place to put our generated config file, when that's necessary?
@@ -234,12 +239,16 @@ in
 
     # Define the systemd service.
     systemd.services.iroh = {
-      depends = [ "network-online.target" ];
-      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "default.target" ];
 
       path = [ "/run/wrappers" pkgs.iroh ];
 
-      #environment.IROH_DATA_DIR = cfg.dataDir;
+      # When StateDirectory is "iroh" a writable directory is created at /var/lib/iroh.
+      environment.IROH_DATA_DIR = "/var/lib/iroh"; #cfg.dataDir;
+
+      # TODO create configuration that causes logs to be written under /var/log/iroh. This feature
+      # is currently pending release in next version of iroh.
 
       # preStart
       # postStop
@@ -256,9 +265,8 @@ in
         StateDirectory = "iroh";
         # /var/log/iroh -> /var/log/private/iroh
         LogsDirectory = "iroh";
-
-        #CacheDirectory = "";
-        #ReadWritePaths = cfg.dataDir;
+        # /var/cache/iroh -> /var/cache/private/iroh
+        #CacheDirectory = "iroh";
       };
 
     };
diff --git a/nixos/tests/iroh.nix b/nixos/tests/iroh.nix
index 2c7916e25d08..fd94c517b5e6 100644
--- a/nixos/tests/iroh.nix
+++ b/nixos/tests/iroh.nix
@@ -1,6 +1,6 @@
 import ./make-test-python.nix ({ pkgs, ... }:
 let
-  listenPort = 12345;
+  listenPort = 11204;
 in
 {
   name = "iroh";
@@ -9,15 +9,16 @@ in
     write = { config, ... }: {
       users.users.alice = {
         isNormalUser = true;
-        extraGroups = [ config.services.iroh.group ];
       };
 
-      networking.firewall.allowedTCPPorts = [ listenPort ];
+      networking.firewall.allowedTCPPorts = [
+        # TODO read listening port fro configuration
+        #config.listenPort
+        listenPort
+      ];
 
       services.iroh = {
         enable = true;
-        listenPort = listenPort;
-        #dataDir = "/mnt/iroh";
       };
     };
     # read = { config, ... }: {
@@ -28,12 +29,14 @@ in
   testScript = ''
     start_all()
 
-    write.wait_for_open_port(${toString listenPort})
+    # TODO read port from service configuration
+    #write.wait_for_open_port(${toString listenPort})
+    write.wait_for_unit("default.target")
 
     with subtest("Add and retrieve data"):
         machine.succeed("echo fnord0 >> test-data")
         iroh_hash = machine.succeed(
-            "su alice -l -c 'iroh blob add test-data' | grep Blob | cut -d ':' -f 2 | tr -d ' '"
+            "su -- alice -l -c 'iroh blob add test-data' | grep Blob | cut -d ':' -f 2 | tr -d ' '"
         )
         machine.succeed(f"iroh blob get {iroh_hash} output.txt")
         machine.succeed("cat output.txt | grep fnord0")
