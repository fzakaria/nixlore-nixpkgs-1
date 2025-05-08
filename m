From: "Vladimir Timofeenko" <id@vtimofeenko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xremap: init module
Date: Thu, 08 May 2025 17:42:12 +0000
Message-ID: <405306.patch.ccdb58778b18@nixpkgs.nixlore.dev>
In-Reply-To: <405306@nixpkgs.nixlore.dev>
References: <405306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405306/commits/ccdb58778b18d3e4c220e405e5b3761e09915f73
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix          |   1 +
 nixos/modules/services/misc/xremap.nix |  43 ++++++++++
 nixos/tests/all-tests.nix              |   1 +
 nixos/tests/xremap.nix                 | 112 +++++++++++++++++++++++++
 4 files changed, 157 insertions(+)
 create mode 100644 nixos/modules/services/misc/xremap.nix
 create mode 100644 nixos/tests/xremap.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 073f8ebede1a..1369ff1d7b3f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -932,6 +932,7 @@
   ./services/misc/weechat.nix
   ./services/misc/workout-tracker.nix
   ./services/misc/xmrig.nix
+  ./services/misc/xremap.nix
   ./services/misc/yarr.nix
   ./services/misc/ytdl-sub.nix
   ./services/misc/zoneminder.nix
diff --git a/nixos/modules/services/misc/xremap.nix b/nixos/modules/services/misc/xremap.nix
new file mode 100644
index 000000000000..ca668467b0ff
--- /dev/null
+++ b/nixos/modules/services/misc/xremap.nix
@@ -0,0 +1,43 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.xremap;
+  settingsFormat = pkgs.formats.yaml { };
+in
+{
+  options.services.xremap = {
+    enable = lib.mkEnableOption "xremap, key remapper for X11 and Wayland";
+
+    # TODO: use this option to decide which package is used
+    package = lib.mkPackageOption pkgs "xremap" { };
+
+    # settings = lib.mkOption
+    settings = lib.mkOption {
+      type = settingsFormat.type;
+      default = { };
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    hardware.uinput.enable = true;
+
+    systemd.services.xremap = {
+      description = "xremap, key remapper for X11 and Wayland";
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} ${settingsFormat.generate "xremap" cfg.settings}";
+        Restart = "always";
+
+        DynamicUser = true;
+        SupplementaryGroups = [
+          config.users.groups.input.name
+          config.users.groups.uinput.name
+        ];
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 22058134ecb2..55bbf68ca746 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1478,6 +1478,7 @@ in
   xpadneo = runTest ./xpadneo.nix;
   xrdp = runTest ./xrdp.nix;
   xrdp-with-audio-pulseaudio = runTest ./xrdp-with-audio-pulseaudio.nix;
+  xremap = handleTest ./xremap.nix { };
   xscreensaver = runTest ./xscreensaver.nix;
   xss-lock = runTest ./xss-lock.nix;
   xterm = runTest ./xterm.nix;
diff --git a/nixos/tests/xremap.nix b/nixos/tests/xremap.nix
new file mode 100644
index 000000000000..506aae9577c2
--- /dev/null
+++ b/nixos/tests/xremap.nix
@@ -0,0 +1,112 @@
+# The test template is taken from the `./keymap.nix`
+{
+  system ? builtins.currentSystem,
+  config ? { },
+  pkgs ? import ../.. { inherit system config; },
+}:
+
+with import ../lib/testing-python.nix { inherit system pkgs; };
+
+let
+  readyFile = "/tmp/readerReady";
+  resultFile = "/tmp/readerResult";
+
+  testReader = pkgs.writeScript "test-input-reader" ''
+    rm -f ${resultFile} ${resultFile}.tmp
+    logger "testReader: START: Waiting for $1 characters, expecting '$2'."
+    touch ${readyFile}
+    read -r -N $1 chars
+    rm -f ${readyFile}
+    if [ "$chars" == "$2" ]; then
+      logger -s "testReader: PASS: Got '$2' as expected." 2>${resultFile}.tmp
+    else
+      logger -s "testReader: FAIL: Expected '$2' but got '$chars'." 2>${resultFile}.tmp
+    fi
+    # rename after the file is written to prevent a race condition
+    mv  ${resultFile}.tmp ${resultFile}
+  '';
+
+  mkKeyboardTest =
+    name:
+    { default, test }:
+    with pkgs.lib;
+    makeTest {
+      inherit name;
+
+      nodes.machine = {
+        services.xremap = {
+          enable = true;
+          settings = {
+            keymap = [
+              {
+                name = "Test";
+                remap = {
+                  "a" = "b";
+                };
+              }
+            ];
+          };
+        };
+      };
+
+      testScript = ''
+        import shlex
+
+        machine.wait_for_unit("xremap.service")
+
+        def run_test_case(cmd, test_case_name, inputs, expected):
+            with subtest(test_case_name):
+                assert len(inputs) == len(expected)
+                machine.execute("rm -f ${readyFile} ${resultFile}")
+                # set up process that expects all the keys to be entered
+                machine.succeed(
+                    "{} {} {} {} >&2 &".format(
+                        cmd,
+                        "${testReader}",
+                        len(inputs),
+                        shlex.quote("".join(expected)),
+                    )
+                )
+                # wait for reader to be ready
+                machine.wait_for_file("${readyFile}")
+                # send all keys
+                for key in inputs:
+                    machine.send_key(key)
+                # wait for result and check
+                machine.wait_for_file("${resultFile}")
+                machine.succeed("grep -q 'PASS:' ${resultFile}")
+        test = ${builtins.toJSON test}
+        run_test_case("openvt -sw --", "${name}", test["press"], test["expect"])
+      '';
+    };
+
+in
+pkgs.lib.mapAttrs mkKeyboardTest {
+  swap-ab_and_ctrl-as-shift = {
+    test.press = [
+      "a"
+      # "ctrl-b"
+      "c"
+      # "alt_r-h"
+    ];
+    test.expect = [
+      "b"
+      # "A"
+      "c"
+      # "q"
+    ];
+
+    default = {
+      settings.main = {
+        "a" = "b";
+        # "b" = "a";
+        "control" = "oneshot(shift)";
+        "rightalt" = "layer(rightalt)";
+      };
+      extraConfig = ''
+        [rightalt:G]
+        h = q
+      '';
+    };
+  };
+}
