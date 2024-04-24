From: "Sarah Dellysse" <me@sqlazer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] filebrowser: init at 2.23.0
Date: Wed, 24 Apr 2024 19:04:42 +0000
Message-ID: <306615.patch.1bb59ab0e1d4@nixpkgs.nixlore.dev>
In-Reply-To: <306615@nixpkgs.nixlore.dev>
References: <306615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306615/commits/1bb59ab0e1d4b4f13a844989ca7e094772ca0fca
X-GitHub-Login: sdellysse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/filebrowser.nix   | 152 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/filebrowser.nix                   |  12 ++
 .../networking/filebrowser/default.nix        |   9 +-
 5 files changed, 171 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/services/misc/filebrowser.nix
 create mode 100644 nixos/tests/filebrowser.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3cbb4617517a..ae223e798be6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -711,6 +711,7 @@
   ./services/misc/etesync-dav.nix
   ./services/misc/evdevremapkeys.nix
   ./services/misc/felix.nix
+  ./services/misc/filebrowser.nix
   ./services/misc/forgejo.nix
   ./services/misc/freeswitch.nix
   ./services/misc/fstrim.nix
diff --git a/nixos/modules/services/misc/filebrowser.nix b/nixos/modules/services/misc/filebrowser.nix
new file mode 100644
index 000000000000..a4860f966269
--- /dev/null
+++ b/nixos/modules/services/misc/filebrowser.nix
@@ -0,0 +1,152 @@
+{ config, pkgs, lib, ... }: {
+  options = {
+    services.filebrowser = {
+      dataDir = lib.mkOption {
+        default = "/var/lib/filebrowser";
+        description = "Directory where Filebrowser stores its data files";
+        type = lib.types.str;
+      };
+
+      enable = lib.mkOption {
+        default = false;
+        description = ''
+          Whether to enable and start the filebrowser service. Note that no users, rules, or other
+          configuration options will be initially set up. Stop the service and run the command
+          'filebrowser-service-tool' in your terminal to set these up.
+        '';
+        type = lib.types.bool;
+      };
+
+      group = lib.mkOption {
+        default = "filebrowser";
+        description = "Group under which Filebrowser runs";
+        type = lib.types.str;
+      };
+
+      openFirewall = lib.mkOption {
+        default = false;
+        description = "Open ports in firewall for Filebrowser web interface";
+        type = lib.types.bool;
+      };
+
+      package = lib.mkPackageOption pkgs "filebrowser" { };
+
+      # Eventually I'd like to add all of the `filebrowser config set` options here,
+      # along with having a `services.filebrowser.settings.users` that fully models
+      # the users as well, but the nature of how filebrowser stores its config inside
+      # a mutable database makes that kinda difficult. I went down the rabbit hole a
+      # few times but kept coming up with mostly-correct solutions but wasn't satisfied
+      # with releasing that. For now, I'll keep the scope of supported settings small,
+      # get those right, and provide a tool to allow the user to mutate the database.
+      settings = lib.mkOption {
+        default = { };
+        description = "application specific settings";
+        type = lib.types.submodule {
+          options = {
+            address = lib.mkOption {
+              default = "0.0.0.0";
+              description = "address to listen on";
+              type = lib.types.str;
+            };
+
+            port = lib.mkOption {
+              default = 5983;
+              description = "port to listen on";
+              type = lib.types.port;
+            };
+          };
+        };
+      };
+
+      user = lib.mkOption {
+        default = "filebrowser";
+        description = "User under which Filebrowser runs";
+        type = lib.types.str;
+      };
+    };
+  };
+
+  config = let
+    cfg = config.services.filebrowser;
+
+    cmd =
+      "${cfg.package}/bin/filebrowser --config='${cfg.dataDir}/config.json' --database='${cfg.dataDir}/database.boltdb'";
+
+    # This `preamble` should be included before working with filebrowser or its data files
+    preamble = ''
+      # create the `config.json` file if it doesn't exist, and either way, make sure permissions
+      # are correct in case use of `sudo` or something mangled them
+      if [ ! -f '${cfg.dataDir}/config.json' ] ; then
+        echo "{}" > '${cfg.dataDir}/config.json' || exit $?
+      fi
+      chown ${cfg.user}:${cfg.group} '${cfg.dataDir}/config.json' || exit $?
+      chmod 600 '${cfg.dataDir}/config.json' || exit $?
+
+      # create the `database.boltdb` file if it doesn't exist, and either way, make sure permissions
+      # are correct in case use of `sudo` or something mangled them
+      if [ ! -f '${cfg.dataDir}/database.boltdb' ] ; then
+        ${cmd} config init 2>&1 >/dev/null || exit $?
+      fi
+      chown ${cfg.user}:${cfg.group} '${cfg.dataDir}/database.boltdb' || exit $?
+      chmod 600 '${cfg.dataDir}/database.boltdb' || exit $?
+    '';
+
+  in lib.mkIf cfg.enable {
+
+    # `filebrowser-service-tool` is a helper command to make it much easier to correctly
+    # update, add, and remove settings, users, rules, etc, in the filebrowser db. Eventually,
+    # I'd like this to go away once we've correctly modeled the full set of parameters.
+    environment.systemPackages = [
+      (pkgs.writeShellScriptBin "filebrowser-service-tool" ''
+        if systemctl is-active --quiet filebrowser.service ; then
+          echo "'filebrowser.service' needs to be stopped before using this tool"
+          exit 1
+        fi
+
+        ${preamble}
+
+        exec ${cmd} "$@"
+      '')
+    ];
+
+    networking.firewall =
+      lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.settings.port ]; };
+
+    systemd.services.filebrowser = {
+      after = [ "network.target" ];
+      description = "Filebrowser Service";
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Group = cfg.group;
+        Restart = "on-failure";
+        Type = "simple";
+        User = cfg.user;
+
+        ExecStart = pkgs.writeShellScript "filebrowser-exec-start.sh" ''
+          ${preamble}
+
+          ${cmd} config set --address=${cfg.settings.address} || exit $?
+          ${cmd} config set --port=${
+            builtins.toString cfg.settings.port
+          } || exit $?
+
+          exec ${cmd}
+        '';
+      };
+
+    };
+
+    systemd.tmpfiles.rules =
+      [ "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -" ];
+
+    users.groups.filebrowser = lib.mkIf (cfg.group == "filebrowser") { };
+
+    users.users.filebrowser = lib.mkIf (cfg.user == "filebrowser") {
+      group = cfg.group;
+      home = cfg.dataDir;
+      isSystemUser = true;
+    };
+
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f9e81f2bbd8d..64e403c1f7a4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -308,6 +308,7 @@ in {
   fenics = handleTest ./fenics.nix {};
   ferm = handleTest ./ferm.nix {};
   ferretdb = handleTest ./ferretdb.nix {};
+  filebrowser = handleTest ./filebrowser.nix {};
   filesystems-overlayfs = runTest ./filesystems-overlayfs.nix;
   firefly-iii = handleTest ./firefly-iii.nix {};
   firefox = handleTest ./firefox.nix { firefoxPackage = pkgs.firefox; };
diff --git a/nixos/tests/filebrowser.nix b/nixos/tests/filebrowser.nix
new file mode 100644
index 000000000000..344df2d947eb
--- /dev/null
+++ b/nixos/tests/filebrowser.nix
@@ -0,0 +1,12 @@
+import ./make-test-python.nix ({ lib, ... }: {
+  name = "filebrowser";
+  meta.maintainers = [ lib.maintainers.sqlazer ];
+
+  nodes.machine = { pkgs, ... }: { services.filebrowser.enable = true; };
+
+  testScript = ''
+    machine.wait_for_unit("filebrowser.service")
+    machine.wait_for_open_port(5983)
+    machine.succeed("curl --fail http://localhost:5983/")
+  '';
+})
diff --git a/pkgs/applications/networking/filebrowser/default.nix b/pkgs/applications/networking/filebrowser/default.nix
index 334302cae008..ab7f3d84a4fa 100644
--- a/pkgs/applications/networking/filebrowser/default.nix
+++ b/pkgs/applications/networking/filebrowser/default.nix
@@ -1,4 +1,4 @@
-{ buildGoModule, buildNpmPackage, fetchFromGitHub, lib }:
+{ buildGoModule, buildNpmPackage, fetchFromGitHub, lib, nixosTests }:
 
 let
   frontend = buildNpmPackage rec {
@@ -27,8 +27,7 @@ let
       runHook postInstall
     '';
   };
-in
-buildGoModule rec {
+in buildGoModule rec {
   pname = "filebrowser";
   version = "2.23.0";
 
@@ -49,10 +48,12 @@ buildGoModule rec {
 
   passthru = {
     inherit frontend;
+    tests = { filebrowser = nixosTests.filebrowser; };
   };
 
   meta = with lib; {
-    description = "Filebrowser is a web application for managing files and directories";
+    description =
+      "Filebrowser is a web application for managing files and directories";
     homepage = "https://filebrowser.org";
     license = licenses.asl20;
     maintainers = with maintainers; [ nielsegberts ];
