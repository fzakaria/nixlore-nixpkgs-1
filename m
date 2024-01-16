From: "Taeer Bar-Yam" <taeer.bar-yam@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] need exe as an explicit argument
Date: Tue, 16 Jan 2024 14:24:46 +0000
Message-ID: <281331.patch.aee2cbd0ba44@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/aee2cbd0ba440dc979d8c049e0165873efa325e9
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...nning-nixos-tests-interactively.section.md | 23 ++++++-----
 nixos/lib/test-driver/test_driver/__init__.py | 10 +++++
 nixos/lib/test-driver/test_driver/driver.py   | 40 ++++++++++++++-----
 3 files changed, 53 insertions(+), 20 deletions(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index 33b2c036f0d2..097ac567a66c 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -98,27 +98,32 @@ command at the python REPL will update the running driver based on the
 executable produced by the command provided.
 
 ```py
->>> rebuild("nix-build . -A nixosTests.login.driverInteractive")
+>>> rebuild("nix-build . -A nixosTests.login.driverInteractive", exe="./result/bin/nixos-test-driver")
 ```
 
-By default the new `nixos-test-driver` executable is assumed to be located at
-the same place the running driver was launched from. This works when the
-`result/` symlink is updated to point at the new derivation output. If needed, the path
-can be overridden with the `exe` parameter to `rebuild()`.
-
-You can also specify the rebuild command at the command line when the driver is
-first launched. Then `rebuild()` can be called without arguments.
+You can also specify the arguments at the command line when the driver is first
+launched. Then `rebuild()` can be called without arguments.
 
 ```ShellSession
 $ build_cmd="nix-build . -A nixosTests.login.driverInteractive"
+$ exe="./result/bin/nixos-test-driver"
 $ eval $build_cmd
-$ ./result/bin/nixos-test-driver --rebuild-cmd "$build_cmd"
+$ eval $exe --rebuild-cmd "$build_cmd" --rebuild-exe "$exe"
 >>> start_all()
 [test edited in another window]
 >>> rebuild()
 [new configurations deployed to VMs]
 ```
 
+Or using the special `rebuildCmd` and `rebuildExe` environment variables:
+
+```ShellSession
+$ export rebuildCmd="nix-build . -A nixosTests.login.driverInteractive"
+$ export rebuildExe="./result/bin/nixos-test-driver"
+$ eval $rebuildCmd && eval $rebuildExe
+>>> rebuild()
+```
+
 ## Interactive-only test configuration {#sec-nixos-test-interactive-configuration}
 
 The `.driverInteractive` attribute combines the regular test configuration with
diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
index 78c60773ce72..bb9a124e9661 100755
--- a/nixos/lib/test-driver/test_driver/__init__.py
+++ b/nixos/lib/test-driver/test_driver/__init__.py
@@ -111,6 +111,13 @@ def main() -> None:
         help="When running the driver interactively, this command builds a new version of the driver when rebuild() is called",
         type=str,
     )
+    arg_parser.add_argument(
+        "--rebuild-exe",
+        action=EnvDefault,
+        envvar="rebuildExe",
+        help="When running the driver interactively, rebuild() will execute this to find out new driver information. It should be behind a symlink.",
+        type=str,
+    )
     arg_parser.add_argument(
         "--internal-print-update-driver-info-and-exit",
         action="store_true",
@@ -150,6 +157,8 @@ def main() -> None:
 
     if args.rebuild_cmd and not args.interactive:
         logger.warning("--rebuild-cmd is not useful outside of interactive mode")
+    if args.rebuild_exe and not args.interactive:
+        logger.warning("--rebuild-exe is not useful outside of interactive mode")
 
     with Driver(
         args.start_scripts,
@@ -160,6 +169,7 @@ def main() -> None:
         args.keep_vm_state,
         args.global_timeout,
         args.rebuild_cmd,
+        args.rebuild_exe,
     ) as driver:
         if args.interactive:
             history_dir = os.getcwd()
diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index f28f407ab4d0..b43f7ea16ef7 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -53,6 +53,7 @@ class Driver:
     race_timer: threading.Timer
     logger: AbstractLogger
     rebuild_cmd: Optional[str]
+    rebuild_exe: Optional[str]
 
     def __init__(
         self,
@@ -64,6 +65,7 @@ class Driver:
         keep_vm_state: bool = False,
         global_timeout: int = 24 * 60 * 60 * 7,
         rebuild_cmd: Optional[str] = None,
+        rebuild_exe: Optional[str] = None,
     ):
         self.tests = tests
         self.out_dir = out_dir
@@ -71,6 +73,7 @@ class Driver:
         self.race_timer = threading.Timer(global_timeout, self.terminate_test)
         self.logger = logger
         self.rebuild_cmd = rebuild_cmd
+        self.rebuild_exe = rebuild_exe
 
         tmp_dir = get_tmp_dir()
 
@@ -115,7 +118,7 @@ class Driver:
                 except Exception as e:
                     self.logger.error(f"Error during cleanup of vlan{vlan.nr}: {e}")
 
-    def rebuild(self, cmd: Optional[str] = None, exe: str = sys.argv[0]) -> None:
+    def rebuild(self, cmd: Optional[str] = None, exe: Optional[str] = None) -> None:
         """
         Only makes sense when running interactively. Rebuilds the test driver by running `cmd`, or a globally defined `driver.rebuild_cmd`. This should be the same command that built this test driver to begin with. Then uses the new driver at path `exe` to reconfigure this one and redeploy changed machines.
         """
@@ -128,16 +131,30 @@ class Driver:
 
         tmp_dir = get_tmp_dir()
 
-        new_driver_info = subprocess.check_output(
-            [exe, "--internal-print-update-driver-info-and-exit"],
-            text=True,
-        )
-        (
-            start_scripts,
-            vlans_str,
-            testscript,
-            output_directory,
-        ) = new_driver_info.rstrip().split("\n")
+        if exe is None:
+            exe = self.rebuild_exe
+        if exe is None:
+            # TODO: ideally Driver.rebuild_exe this could default to
+            # sys.argv[0], and this would be result/ bin/nixos-test-driver in
+            # the typical case, but propagating argv0 through layers of wrappers
+            # does not work with python scripts. See issues #24525 #60260
+            # #150841
+            self.logger.error(
+                'No executable name to update from. Try passing rebuild(exe="./result/bin/nixos-test-driver")'
+            )
+            return
+
+        with self.logger.nested(f"getting new driver info from {exe}"):
+            new_driver_info = subprocess.check_output(
+                [exe, "--internal-print-update-driver-info-and-exit"],
+                text=True,
+            )
+            (
+                start_scripts,
+                vlans_str,
+                testscript,
+                output_directory,
+            ) = new_driver_info.rstrip().split("\n")
 
         with self.logger.nested("updating machines"):
             start_cmds = [
@@ -148,6 +165,7 @@ class Driver:
             # delete machines that are no longer part of the test
             to_del = []
             for idx, machine in enumerate(self.machines):
+                py_name = pythonize_name(machine.name)
                 if machine.name not in names:
                     if machine.is_up():
                         self.logger.warning(
