From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/test-driver: use breakpointHook to debug tests with pdb & ssh
Date: Sat, 22 Mar 2025 15:09:11 +0000
Message-ID: <392117.patch.ed15e1142cc1@nixpkgs.nixlore.dev>
In-Reply-To: <392117@nixpkgs.nixlore.dev>
References: <392117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392117/commits/ed15e1142cc154f4f8caef3d3ae6cac629b2cc2d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses the `attach.sh` from our `breakpointHook` to allow getting
into the sandbox of the VM test. In there, it's now possible to do two
things:

* debugging the test script interactively with pdb[1] via

    telnet 127.0.0.1 4444

* use the AF_VSOCK part to SSH into a VM.

[1] https://docs.python.org/3/library/pdb.html
---
 .../writing-nixos-tests.section.md            | 50 +++++++++++++++++++
 nixos/doc/manual/redirects.json               |  6 +++
 nixos/lib/test-driver/default.nix             |  8 +++
 .../lib/test-driver/src/test_driver/driver.py | 43 ++++++++++++++++
 nixos/lib/test-script-prepend.py              |  3 +-
 nixos/lib/testing/run.nix                     |  9 ++++
 6 files changed, 118 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index e516f1bd3db8..421394c9766c 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -312,3 +312,53 @@ id-prefix: test-opt-
 list-id: test-options-list
 source: @NIXOS_TEST_OPTIONS_JSON@
 ```
+
+## Accessing VMs in the sandbox with SSH {#sec-test-sandbox-breakpoint}
+
+As explained in [](#sec-nixos-test-ssh-access), it's possible to configure an
+SSH backdoor based on AF_VSOCK. This can be used to SSH into a VM of a running build
+in a sandbox.
+
+This can be either done when something in the test fails, e.g.
+
+```nix
+{
+  nodes.machine = {};
+  sshBackdoor.enable = true;
+
+  testScript = ''
+    start_all()
+    debug.enable_failure_hook()
+    machine.succeed("false")
+  '';
+}
+```
+
+For the AF_VSOCK feature to work, `/dev/vhost-vsock` is needed in the sandbox which
+can be done with e.g.
+
+```
+nix-build -A nixosTests.foo --option sandbox-paths /dev/vhost-vsock
+```
+
+This will halt the test execution on a test-failure and print instructions
+on how to enter the sandbox shell of the VM test. Inside, one can log into
+e.g. `machine` with
+
+```
+ssh -F ./ssh_config vsock/3
+```
+
+As explained in [](#sec-nixos-test-ssh-access), the numbers for vsock start at `3`
+instead of `1`. So the first VM in the network (sorted alphabetically) can be
+accessed with `vsock/3`.
+
+Alternatively, it's possible to explicitly set a breakpoint with
+`debug.breakpoint()`. This also has the benefit, that one can step through
+`testScript` with `pdb` like this:
+
+```
+$ sudo /nix/store/eeeee-attach <id>
+bash# telnet 127.0.0.1 4444
+pdb$ …
+```
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 0abbf8970eba..a76e9783ad07 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1946,6 +1946,12 @@
   "sec-test-the-test-framework": [
     "index.html#sec-test-the-test-framework"
   ],
+  "sec-nixos-test-ssh-access": [
+    "index.html#sec-nixos-test-ssh-access"
+  ],
+  "sec-test-sandbox-breakpoint": [
+    "index.html#sec-test-sandbox-breakpoint"
+  ],
   "ch-testing-installer": [
     "index.html#ch-testing-installer"
   ],
diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 91db5d8be3c2..cf20c2c9cde0 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -13,6 +13,8 @@
   vde2,
   extraPythonPackages ? (_: [ ]),
   nixosTests,
+  breakpointHook,
+  openssh,
 }:
 python3Packages.buildPythonApplication {
   pname = "nixos-test-driver";
@@ -25,6 +27,11 @@ python3Packages.buildPythonApplication {
     setuptools
   ];
 
+  postPatch = ''
+    substituteInPlace test_driver/driver.py \
+      --replace-fail "@attach@" "${breakpointHook.attach}"
+  '';
+
   dependencies =
     with python3Packages;
     [
@@ -32,6 +39,7 @@ python3Packages.buildPythonApplication {
       junit-xml
       ptpython
       ipython
+      remote-pdb
     ]
     ++ extraPythonPackages python3Packages;
 
diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index f80ca0c48a8a..7cd8a05899bc 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -1,6 +1,9 @@
 import os
+import random
 import re
+import shutil
 import signal
+import subprocess
 import sys
 import tempfile
 import threading
@@ -12,6 +15,7 @@ from typing import Any
 from unittest import TestCase
 
 from colorama import Style
+from remote_pdb import RemotePdb  # type:ignore
 
 from test_driver.errors import MachineError, RequestedAssertionFailed
 from test_driver.logger import AbstractLogger
@@ -56,6 +60,34 @@ def pythonize_name(name: str) -> str:
     return re.sub(r"^[^A-z_]|[^A-z0-9_]", "_", name)
 
 
+class Debug:
+    def __init__(self, logger: AbstractLogger) -> None:
+        self.breakpoint_on_failure = False
+        self.logger = logger
+
+    def enable_failure_hook(self) -> None:
+        self.breakpoint_on_failure = True
+
+    def breakpoint(self, host: str = "127.0.0.1", port: int = 4444) -> None:
+        rand_id = str(random.randrange(999999, 9999999))
+        self.logger.log_test_error(
+            f"Breakpoint reached, run 'sudo @attach@ {rand_id}'"
+        )
+        os.environ["bashInteractive"] = shutil.which("bash")  # type:ignore
+        if not os.fork():
+            subprocess.run(["sleep", rand_id])
+        else:
+            RemotePdb(host=host, port=port).set_trace(sys._getframe().f_back)
+
+    def break_on_failure(self) -> None:
+        rand_id = str(random.randrange(999999, 9999999))
+        self.logger.log_test_error(
+            f"Breakpoint reached, run 'sudo @attach@ {rand_id}'"
+        )
+        os.environ["bashInteractive"] = shutil.which("bash")  # type:ignore
+        subprocess.run(["sleep", rand_id])
+
+
 class Driver:
     """A handle to the driver that sets up the environment
     and runs the tests"""
@@ -67,6 +99,7 @@ class Driver:
     global_timeout: int
     race_timer: threading.Timer
     logger: AbstractLogger
+    debug: Debug
 
     def __init__(
         self,
@@ -84,6 +117,8 @@ class Driver:
         self.race_timer = threading.Timer(global_timeout, self.terminate_test)
         self.logger = logger
 
+        self.debug = Debug(self.logger)
+
         tmp_dir = get_tmp_dir()
 
         with self.logger.nested("start all VLans"):
@@ -158,6 +193,7 @@ class Driver:
             serial_stdout_on=self.serial_stdout_on,
             polling_condition=self.polling_condition,
             Machine=Machine,  # for typing
+            debug=self.debug,
             t=AssertionTester(),
             dump=self.logger.dump,
         )
@@ -224,7 +260,14 @@ class Driver:
                 exc_prefix = exc_type.__name__ if exc_type is not None else "Error"
                 self.logger.log_test_error(f"{exc_prefix}: {exc}")
 
+                if self.debug.breakpoint_on_failure:
+                    self.debug.break_on_failure()
+
                 sys.exit(1)
+            except Exception:
+                if self.debug.breakpoint_on_failure:
+                    self.debug.break_on_failure()
+                raise
 
     def run_tests(self) -> None:
         """Run the test script (for non-interactive test runs)"""
diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
index fbf0a5b0cb6e..004a3dc1a434 100644
--- a/nixos/lib/test-script-prepend.py
+++ b/nixos/lib/test-script-prepend.py
@@ -1,7 +1,7 @@
 # This file contains type hints that can be prepended to Nix test scripts so they can be type
 # checked.
 
-from test_driver.driver import Driver
+from test_driver.driver import Driver, Debug
 from test_driver.vlan import VLan
 from test_driver.machine import Machine
 from test_driver.logger import AbstractLogger
@@ -54,3 +54,4 @@ serial_stdout_on: Callable[[], None]
 polling_condition: PollingConditionProtocol
 t: TestCase
 dump: Callable[[str], None]
+debug: Debug
diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index 4ea0b1e9a034..20e0e553726f 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -51,12 +51,21 @@ in
         ++ lib.optionals hostPkgs.stdenv.hostPlatform.isLinux [ "kvm" ]
         ++ lib.optionals hostPkgs.stdenv.hostPlatform.isDarwin [ "apple-virt" ];
 
+      nativeBuildInputs = [
+        hostPkgs.openssh
+        hostPkgs.inetutils
+      ];
+
       buildCommand = ''
         mkdir -p $out
 
         # effectively mute the XMLLogger
         export LOGFILE=/dev/null
 
+        ln -sf \
+          ${hostPkgs.systemd}/lib/systemd/ssh_config.d/20-systemd-ssh-proxy.conf \
+          ssh_config
+
         ${config.driver}/bin/nixos-test-driver -o $out
       '';
 
