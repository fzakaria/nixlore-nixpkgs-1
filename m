From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ynetd: add nixos module
Date: Wed, 19 Mar 2025 05:32:18 +0000
Message-ID: <391184.patch.d625ccd0cdb1@nixpkgs.nixlore.dev>
In-Reply-To: <391184@nixpkgs.nixlore.dev>
References: <391184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391184/commits/d625ccd0cdb1e3ce84c8748d34d5b1a1c1a39f8e
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/ynetd.nix              |  23 ++++
 nixos/modules/services/misc/ynetd.nix         | 103 ++++++++++++++++
 nixos/tests/all-tests.nix                     |   2 +
 nixos/tests/ynetd-hardened.nix                | 113 ++++++++++++++++++
 nixos/tests/ynetd.nix                         |  66 ++++++++++
 pkgs/by-name/yn/ynetd/package.nix             |   5 +
 8 files changed, 315 insertions(+)
 create mode 100644 nixos/modules/programs/ynetd.nix
 create mode 100644 nixos/modules/services/misc/ynetd.nix
 create mode 100644 nixos/tests/ynetd-hardened.nix
 create mode 100644 nixos/tests/ynetd.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index dacb855e8cf1..ccc19b8465e4 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -120,6 +120,8 @@
 
 - [µStreamer](https://github.com/pikvm/ustreamer), a lightweight MJPEG-HTTP streamer. Available as [services.ustreamer](options.html#opt-services.ustreamer).
 
+- [ynetd](https://yx7.cc/code/), a small server for binding programs to TCP ports. Available as [services.ynetd](options.html#opt-services.ynetd).
+
 - [Whoogle Search](https://github.com/benbusby/whoogle-search), a self-hosted, ad-free, privacy-respecting metasearch engine. Available as [services.whoogle-search](options.html#opt-services.whoogle-search.enable).
 
 - [autobrr](https://autobrr.com), a modern download automation tool for torrents and usenets. Available as [services.autobrr](#opt-services.autobrr.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4c7bed90e69d..d7328942d71d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -917,6 +917,7 @@
   ./services/misc/weechat.nix
   ./services/misc/workout-tracker.nix
   ./services/misc/xmrig.nix
+  ./services/misc/ynetd.nix
   ./services/misc/ytdl-sub.nix
   ./services/misc/zoneminder.nix
   ./services/misc/zookeeper.nix
diff --git a/nixos/modules/programs/ynetd.nix b/nixos/modules/programs/ynetd.nix
new file mode 100644
index 000000000000..4860efe0c052
--- /dev/null
+++ b/nixos/modules/programs/ynetd.nix
@@ -0,0 +1,23 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+  cfg = config.programs.ynetd;
+in
+{
+  options = {
+    programs.ynetd = {
+      enable = mkEnableOption "Small server for binding programs to TCP ports";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = pkgs.ynetd;
+  };
+}
diff --git a/nixos/modules/services/misc/ynetd.nix b/nixos/modules/services/misc/ynetd.nix
new file mode 100644
index 000000000000..552e99983c40
--- /dev/null
+++ b/nixos/modules/services/misc/ynetd.nix
@@ -0,0 +1,103 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+  cfg = config.services.ynetd;
+
+  instanceOpts =
+    { name, config, ... }:
+    {
+      options = {
+        enable = mkEnableOption "ynetd instance ${name}";
+
+        bindAddress = mkOption {
+          type = types.nonEmptyStr;
+          default = "::";
+          description = "IP address to bind to";
+        };
+
+        port = mkOption {
+          type = types.port;
+          description = "TCP port to bind to";
+        };
+
+        user = mkOption {
+          type = types.nonEmptyStr;
+          default = "nobody";
+          description = "Username to run the service as";
+        };
+
+        workingDir = mkOption {
+          type = types.nullOr types.path;
+          default = "";
+          description = "Working directory for the command";
+        };
+
+        command = mkOption {
+          type = types.nonEmptyStr;
+          description = "Command to execute for each connection";
+        };
+
+        extraFlags = mkOption {
+          type = types.str;
+          default = "";
+          description = "Additional flags to pass to ynetd";
+        };
+      };
+    };
+
+  # Generate systemd service for an instance
+  mkService = name: instanceCfg: {
+    description = "ynetd service for ${name}";
+    after = [ "network.target" ];
+    wantedBy = [ "multi-user.target" ];
+
+    serviceConfig = {
+      ExecStart = ''
+        ${cfg.package}/bin/ynetd \
+          -a ${instanceCfg.bindAddress} \
+          -p ${toString instanceCfg.port} \
+          -u ${instanceCfg.user} \
+          ${optionalString (instanceCfg.workingDir != "") "-d ${instanceCfg.workingDir}"} \
+          ${instanceCfg.extraFlags} \
+          "${instanceCfg.command}"
+      '';
+      User = "root";
+      Restart = "always";
+      RestartSec = "5s";
+    };
+  };
+in
+{
+  options.services.ynetd = {
+    enable = mkEnableOption "ynetd service";
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.ynetd;
+      defaultText = literalExpression "pkgs.ynetd";
+      description = "The ynetd package to use (can be overridden with pkgs.ynetd.hardened for hardened version)";
+    };
+
+    instances = mkOption {
+      type = types.attrsOf (types.submodule instanceOpts);
+      default = { };
+      description = "Attribute set of ynetd instances";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    # Create systemd services for each enabled instance
+    systemd.services = mapAttrs' (
+      name: instanceCfg: nameValuePair "ynetd-${name}" (mkService name instanceCfg)
+    ) (filterAttrs (_: instanceCfg: instanceCfg.enable) cfg.instances);
+
+    environment.systemPackages = [ cfg.package ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 83bd0c45c6f7..e668727c1fe4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1320,6 +1320,8 @@ in {
   yabar = runTest ./yabar.nix;
   ydotool = handleTest ./ydotool.nix {};
   yggdrasil = runTest ./yggdrasil.nix;
+  ynetd = runTest ./ynetd.nix;
+  ynetd-hardened = runTest ./ynetd-hardened.nix;
   your_spotify = runTest ./your_spotify.nix;
   zammad = runTest ./zammad.nix;
   zenohd = runTest ./zenohd.nix;
diff --git a/nixos/tests/ynetd-hardened.nix b/nixos/tests/ynetd-hardened.nix
new file mode 100644
index 000000000000..72f5bee70596
--- /dev/null
+++ b/nixos/tests/ynetd-hardened.nix
@@ -0,0 +1,113 @@
+import ./make-test-python.nix (
+  { lib, pkgs, ... }:
+  let
+    powSolverScript = pkgs.writeTextFile {
+      name = "pow-solver-script.py";
+      text = ''
+        import socket
+        import re
+        import subprocess
+        import sys
+        import time
+
+        def main():
+            # Connect to the service
+            s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
+            s.connect(('localhost', 7000))
+
+            # Get the challenge
+            challenge = s.recv(1024).decode('utf-8')
+            print(f"Received challenge: {challenge}")
+
+            # Extract the hex string from the challenge
+            hex_match = re.search(r'unhex\("([0-9a-f]+)"', challenge)
+            if not hex_match:
+                print("Could not extract hex string from challenge")
+                return 1
+
+            hex_string = hex_match.group(1)
+
+            # Extract the number of zero bits
+            bits_match = re.search(r'(\d+) zero bits', challenge)
+            if not bits_match:
+                print("Could not extract zero bits from challenge")
+                return 1
+
+            zero_bits = bits_match.group(1)
+
+            # Solve the PoW challenge
+            solver_cmd = ["${pkgs.ynetd.hardened}/bin/pow-solver", zero_bits, hex_string]
+            solution = subprocess.check_output(solver_cmd).decode('utf-8').strip()
+            print(f"Solution: {solution}")
+
+            # Send the solution
+            s.sendall((solution + '\n').encode('utf-8'))
+
+            # Wait a bit for the service to process the solution
+            time.sleep(0.5)
+
+            # Send our test message
+            test_message = "Hello from hardened!\n"
+            s.sendall(test_message.encode('utf-8'))
+
+            # Get the response
+            response = s.recv(1024).decode('utf-8')
+            print(f"Response: {response}")
+
+            # Check if our message was echoed back
+            if "Hello from hardened!" in response:
+                print("Test passed!")
+                return 0
+            else:
+                print("Test failed!")
+                return 1
+
+        if __name__ == "__main__":
+            sys.exit(main())
+      '';
+      executable = true;
+      destination = "/bin/pow-solver-script.py";
+    };
+  in
+  {
+    name = "ynetd-hardened";
+
+    nodes.machine = {
+      services.ynetd = {
+        enable = true;
+        package = pkgs.ynetd.hardened;
+
+        instances = {
+          echo = {
+            enable = true;
+            port = 7000;
+            command = "${pkgs.coreutils}/bin/cat";
+            extraFlags = "-pow 5";
+          };
+        };
+      };
+
+      # Include our solver script
+      environment.systemPackages = [ powSolverScript ];
+    };
+
+    testScript = ''
+      start_all()
+
+      machine.wait_for_unit("ynetd-echo.service")
+      machine.wait_for_open_port(7000)
+
+      # Run the test script
+      test_result = machine.succeed("${pkgs.python3}/bin/python3 ${powSolverScript}/bin/pow-solver-script.py")
+      print(f"Hardened test result: {test_result}")
+
+      # Verify the test passed
+      assert "Test passed!" in test_result, "Hardened echo service test failed"
+
+      # Verify service is active
+      machine.succeed("systemctl is-active ynetd-echo.service")
+    '';
+
+    meta.maintainers = [ lib.maintainers.haylin ];
+  }
+)
diff --git a/nixos/tests/ynetd.nix b/nixos/tests/ynetd.nix
new file mode 100644
index 000000000000..e1d60f019921
--- /dev/null
+++ b/nixos/tests/ynetd.nix
@@ -0,0 +1,66 @@
+import ./make-test-python.nix (
+  { lib, pkgs, ... }:
+  {
+    name = "ynetd";
+
+    nodes.machine = {
+      services.ynetd = {
+        enable = true;
+
+        instances = {
+          echo = {
+            enable = true;
+            port = 7000;
+            command = "${pkgs.coreutils}/bin/cat";
+          };
+
+          shell = {
+            enable = true;
+            port = 7001;
+            command = "${pkgs.bash}/bin/bash -i";
+            extraFlags = "-se y";
+          };
+        };
+      };
+    };
+
+    testScript = ''
+      start_all()
+
+      machine.wait_for_unit("ynetd-echo.service")
+      machine.wait_for_unit("ynetd-shell.service")
+
+      machine.wait_for_open_port(7000)
+      machine.wait_for_open_port(7001)
+
+      # Test echo service
+      echo_output = machine.succeed("echo 'Hello, world!' | nc -w 1 localhost 7000")
+      assert "Hello, world!" in echo_output, f"Echo service failed: {echo_output}"
+
+      # Test security
+      machine.succeed("""
+        cat > /tmp/shell_commands.txt << 'EOF'
+        id -u -n
+        cat /etc/shadow
+        exit
+        EOF
+      """)
+
+      # Send commands to the shell service and capture output
+      security_output = machine.succeed("cat /tmp/shell_commands.txt | nc -w 2 localhost 7001")
+      print(f"Security check output: {security_output}")
+
+      # Verify running as nobody
+      assert "nobody" in security_output, "Service not running as nobody user"
+
+      # Verify cannot read /etc/shadow
+      assert "Permission denied" in security_output, "Expected permission denied when trying to read /etc/shadow"
+
+      # Verify services are active
+      machine.succeed("systemctl is-active ynetd-echo.service")
+      machine.succeed("systemctl is-active ynetd-shell.service")
+    '';
+
+    meta.maintainers = [ lib.maintainers.haylin ];
+  }
+)
diff --git a/pkgs/by-name/yn/ynetd/package.nix b/pkgs/by-name/yn/ynetd/package.nix
index 80228791058f..fc5609975836 100644
--- a/pkgs/by-name/yn/ynetd/package.nix
+++ b/pkgs/by-name/yn/ynetd/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   callPackage,
+  nixosTests,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ynetd";
@@ -27,6 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
   # these should be kept in sync when possible
   passthru.hardened = callPackage ./hardened.nix { };
 
+  passthru.tests = {
+    test = nixosTests.ynetd;
+  };
+
   meta = {
     description = "Small server for binding programs to TCP ports";
     homepage = "https://yx7.cc/code/";
