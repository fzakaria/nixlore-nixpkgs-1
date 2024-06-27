From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] wip
Date: Thu, 27 Jun 2024 23:06:54 +0000
Message-ID: <323033.patch.8b378efc06b0@nixpkgs.nixlore.dev>
In-Reply-To: <323033@nixpkgs.nixlore.dev>
References: <323033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323033/commits/8b378efc06b0794a167329514c1186e420b4064a
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/network-filesystems/iroh.nix     | 125 ++++++++++--------
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/iroh.nix                          |  42 ++++++
 5 files changed, 115 insertions(+), 56 deletions(-)
 create mode 100644 nixos/tests/iroh.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index dce64715eb52..2c45abba47e8 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -11,6 +11,8 @@
 
 ## New Services {#sec-release-24.11-new-services}
 
+- [Iroh](https://github.com/n0-computer/iroh), a toolkit for building distributed apps. Available as [services.iroh](options.html#opt-services.iroh) service.
+
 - [Open-WebUI](https://github.com/open-webui/open-webui), a user-friendly WebUI
   for LLMs. Available as [services.open-webui](#opt-services.open-webui.enable)
   service.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d412e414f68b..ce9020ea587c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -919,6 +919,7 @@
   ./services/network-filesystems/drbd.nix
   ./services/network-filesystems/eris-server.nix
   ./services/network-filesystems/glusterfs.nix
+  ./services/network-filesystems/iroh.nix
   ./services/network-filesystems/kbfs.nix
   ./services/network-filesystems/kubo.nix
   ./services/network-filesystems/litestream/default.nix
diff --git a/nixos/modules/services/network-filesystems/iroh.nix b/nixos/modules/services/network-filesystems/iroh.nix
index bec636a7b102..91c1510be2e1 100644
--- a/nixos/modules/services/network-filesystems/iroh.nix
+++ b/nixos/modules/services/network-filesystems/iroh.nix
@@ -1,7 +1,20 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 with lib;
 let
+  # NB: build the manual with:
+  # $ nix-build nixos/release.nix -A manual.x86_64-linux
+
+  # NB: run the tests with:
+  # $ nix-build -A nixosTests.iroh
+
+  # Docs for writing tests:
+  # https://nixos.org/manual/nixos/stable/index.html#sec-nixos-tests
+
+  # TODO test: configure systemd logs directory:
+  # iroh: Failed to create log directory: Read-only filesystem
+
   # TODO run systemd-analyze security and apply whatever sandboxing doesn't break the service
+  # TODO add tests
 
   # cfg is a conventional alias for the configuration of the current module
   cfg = config.services.iroh;
@@ -10,24 +23,19 @@ let
   listenPort = 11204;
   # Default RPC port.
   rpcPort = 1337;
-  # Default metrics port.
+  # Default metrics port. With a value of -1 serving metrics is disabled.
   metricsPort = -1;
 
-  # TODO replace this by a system-level directory.
-  dataDirectory = "${builtins.getEnv "HOME"}.config/iroh";
-
   # --add <ADD>: optionally add a file or folder to the node
   irohFlags = utils.escapeSystemdExecArgs (
     optional (cfg.metricsPort != -1) "--metrics-port ${cfg.metricsPort}" ++
     optional cfg.noTicket "--no-ticket" ++
     optional (cfg.tag != null) "--tag ${cfg.tag}" ++
-    # optional (cfg.defaultMode == "offline") "--offline" ++
-    # optional (cfg.defaultMode == "norouting") "--routing=none" ++
     cfg.extraFlags
   );
 
   # A submodule that describes a relay node used to assist in NAT traversal.
-  relayNode = lib.types.submodule {
+  relayNode = types.submodule {
     options = {
       # TODO use regex to match URL, including https:// prefix!
       url = mkOption {
@@ -54,7 +62,8 @@ let
   # The config file should be located in the data directory and is NOT created by default. All
   # values are optional, including the file itself.
   configFormat = pkgs.formats.toml { };
-  configFile = configFormat.generate "${dataDirectory}/iroh.config.toml" relaySettings;
+  #configFile = configFormat.generate "${cfg.dataDir}/iroh.config.toml" relaySettings;
+  configFile = configFormat.generate "/var/lib/iroh/iroh.config.toml" relaySettings;
 in
 {
   # A NixOS module is a function that takes an environment and returns an attrset with the imports,
@@ -70,7 +79,7 @@ in
   # the global module list. When using "imports' the arguments to the current module (config, lib,
   # pkgs) will also be passed to the submodules.
   imports = [
-    ./other-module.nix
+    #./other-module.nix
   ];
 
   # Option declarations for our module.
@@ -98,20 +107,20 @@ in
       };
 
       metricsPort = mkOption {
-        description = "Port at which metrics data is served. By default it is not enabled.";
-        type = types.enum [ -1 types.port ];
+        description = "Port at which metrics data is served. By default it is not enabled. Value must be -1 to disable serving metrics, or a valid port number.";
+        type = types.either ( types.ints.between (-1) (-1) ) types.port;
         default = metricsPort;
       };
 
       noTicket = mkOption {
-        description = "Do not print the all-in-one ticket to get the data from this node";
+        description = "Do not print the all-in-one ticket to get the data from this node.";
         type = types.bool;
         default = false;
       };
 
       tag = mkOption {
-        description = "Tag to apply to hosted data.";
-        type = nullOr types.str;
+        description = "An optional tag to apply to hosted data.";
+        type = types.nullOr types.str;
         default = null;
       };
 
@@ -127,18 +136,19 @@ in
         description = "Group under which the Iroh daemon runs.";
       };
 
-      dataDir = mkOption {
-        type = types.path;
-        default = dataDir;
-        example = "$HOME/.config/iroh";
-        description = ''The data directory for iroh.
+      # TODO can we get rid of this when running with a systemd StateDir? Perhaps we only want it as
+      # a place to put our generated config file, when that's necessary?
+      # dataDir = mkOption {
+      #   type = types.path;
+      #   default = "/var/lib/iroh";
+      #   description = ''The data directory for iroh.
 
-          If the IROH_DATA_DIR environment variable is set, all other values will be
-          ignored in favour of IROH_DATA_DIR. If the directory path does not exist, iroh will attempt to
-          create all directories in the path string (similar to mkdir -p on Unix systems), failing if
-          the final path cannot be written to.
-        '';
-      };
+      #     If the IROH_DATA_DIR environment variable is set, all other values will be
+      #     ignored in favour of IROH_DATA_DIR. If the directory path does not exist, iroh will attempt to
+      #     create all directories in the path string (similar to mkdir -p on Unix systems), failing if
+      #     the final path cannot be written to.
+      #   '';
+      # };
 
       extraFlags = mkOption {
         type = types.listOf types.str;
@@ -190,14 +200,8 @@ in
   # stun_only = false
   # stun_port = 3478
 
-  config = mkIf cfg.server.enable {
+  config = mkIf cfg.enable {
     assertions = [
-      {
-        assertion = cfg.port != null;
-        message = ''
-          The listening port must be specified.
-        '';
-      }
       {
         assertion = cfg.rpcPort != null;
         message = ''
@@ -206,22 +210,27 @@ in
       }
     ];
 
+    # TODO If we need to have a static user/group, look here:
+    # https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/ids.nix
+
     # Create a user to run the service.
-    users.users = mkIf (cfg.user == "iroh") {
-      iroh = {
-        group = cfg.group;
-        home = cfg.dataDir;
-        createHome = false;
-        uid = config.ids.uids.iroh;
-        description = "Iroh daemon user";
-        packages = [
-        ];
-      };
-    };
+    # users.users = mkIf (cfg.user == "iroh") {
+    #   iroh = {
+    #     group = cfg.group;
+    #     home = cfg.dataDir;
+    #     createHome = false;
+    #     uid = config.ids.uids.iroh;
+    #     description = "Iroh daemon user";
+    #     packages = [ ];
+    #   };
+    # };
 
-    users.groups = mkIf (cfg.group == "iroh") {
-      iroh.gid = config.ids.gids.iroh;
-    };
+    # users.groups = mkIf (cfg.group == "iroh") {
+    #   iroh.gid = config.ids.gids.iroh;
+    # };
+
+    # Run iroh with a systemd "dynamic user":
+    # https://0pointer.net/blog/dynamic-users-with-systemd.html
 
     # Define the systemd service.
     systemd.services.iroh = {
@@ -236,21 +245,25 @@ in
       # preStart
       # postStop
 
-
       # NB: we don't start in the background with --start because defining a systemd service.
       serviceConfig = {
         ExecStart = [ "" "${cfg.package}/bin/iroh start ${irohFlags}" ];
-        User = cfg.user;
-        Group = cfg.group;
-        StateDirectory = "";
-        ReadWritePaths = cfg.dataDir;
+
+        #User = cfg.user;
+        #Group = cfg.group;
+
+        DynamicUser = true;
+        StateDirectory = "iroh";
+        #CacheDirectory = "";
+        #LogsDirectory = "";
+        #ReadWritePaths = cfg.dataDir;
+
         # # Make sure the socket units are started before ipfs.service
         # Sockets = [ "ipfs-gateway.socket" "ipfs-api.socket" ];
-      }
+        #Restart = "on-failure";
+        #RestartSec = "5s";
+      };
 
-      # script = ''
-      #   ${pkgs.my-server}/bin/server start --option ${cfg.option1} --port ${port}
-      # '';
     };
 
     #other.opts.go.here = true;
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f2aa9c6c7314..1ef1728ce64f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -452,6 +452,7 @@ in {
   invoiceplane = handleTest ./invoiceplane.nix {};
   iodine = handleTest ./iodine.nix {};
   ipv6 = handleTest ./ipv6.nix {};
+  iroh = handleTest ./iroh.nix {};
   iscsi-multipath-root = handleTest ./iscsi-multipath-root.nix {};
   iscsi-root = handleTest ./iscsi-root.nix {};
   isso = handleTest ./isso.nix {};
diff --git a/nixos/tests/iroh.nix b/nixos/tests/iroh.nix
new file mode 100644
index 000000000000..15643bf69c96
--- /dev/null
+++ b/nixos/tests/iroh.nix
@@ -0,0 +1,42 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+let
+  listenPort = 12345;
+in
+{
+  name = "iroh";
+
+  nodes = {
+    write = { config, ... }: {
+      users.users.alice = {
+        isNormalUser = true;
+        extraGroups = [ config.services.iroh.group ];
+      };
+
+      networking.firewall.allowedTCPPorts = [ listenPort ];
+
+      services.iroh = {
+        enable = true;
+        listenPort = listenPort;
+        dataDir = "/mnt/iroh";
+      };
+    };
+    # read = { config, ... }: {
+    # TODO create multiple nodes, add on one and retrieve on the other.
+    # };
+  };
+
+  testScript = ''
+    start_all()
+
+    write.wait_for_open_port(${toString listenPort})
+
+    with subtest("Add and retrieve data"):
+        iroh_hash = machine.succeed(
+            "echo fnord0 >> test-data && su alice -l -c 'iroh blob add test-data' | grep Blob | cut -d ':' -f 2 | tr -d ' '"
+        )
+        machine.succeed(f"iroh blob get {iroh_hash} output.txt")
+        machine.succeed("cat output.txt | grep fnord0")
+
+    machine.stop_job("iroh")
+  '';
+})
