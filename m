From: "Taeer Bar-Yam" <taeer.bar-yam@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] better logging
Date: Tue, 16 Jan 2024 14:24:42 +0000
Message-ID: <281331.patch.c23ee6e970fb@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/c23ee6e970fb828d02863be34af8f2b26c83db4d
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/driver.py | 36 +++++++++++++--------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index 8fa94f450e49..28648c2779f8 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -150,7 +150,7 @@ class Driver:
                 if machine.name not in names:
                     if machine.is_up():
                         self.logger.warning(
-                            f"{machine.name} removed from the test, but it's running so we're not going to shut it down automatically. Call driver.machines[\"{machine.name}\"].stop() and re-run rebuild() to remove."
+                            f"{machine.name} removed from the test, but it's running so we're not going to shut it down automatically. Call {machine.name}.stop() and re-run rebuild() to remove."
                         )
                     else:
                         to_del.append(idx)
@@ -173,7 +173,7 @@ class Driver:
                     self.machines.append(machine)
 
                     self.logger.info(
-                        f'new machine created {start_cmd.machine_name}. start it with driver.machines["{start_cmd.machine_name}"].start()'
+                        f"new machine created {start_cmd.machine_name}. start it with {start_cmd.machine_name}.start()"
                     )
                 elif len(existing) == 1:
                     machine = existing[0]
@@ -186,18 +186,24 @@ class Driver:
                         with self.logger.nested(
                             f"{start_cmd.machine_name} updated. switching to new configuration"
                         ):
-                            machine.succeed(f"ls {start_cmd._cmd}")
-                            switch_cmd = (
-                                Path(start_cmd._cmd).parent.parent
-                                / "system"
-                                / "bin"
-                                / "switch-to-configuration"
-                            )
-                            machine.succeed(f"{switch_cmd} test")
-                            machine.start_command = start_cmd
+                            store_path = Path(start_cmd._cmd).parent.parent
+                            store_path_exists, _ = machine.execute(f"ls {store_path}")
+                            if store_path_exists != 0:
+                                self.logger.error(
+                                    f"Skipping the update of {start_cmd.machine_name}, because the store output {start_cmd._cmd} does not exist on the VM. This will happen if `virtualisation.useNixStoreImage = true;`."
+                                )
+                            else:
+                                switch_cmd = (
+                                    store_path
+                                    / "system"
+                                    / "bin"
+                                    / "switch-to-configuration"
+                                )
+                                machine.succeed(f"{switch_cmd} test")
+                                machine.start_command = start_cmd
                 else:
-                    self.logger.warning(
-                        f"Skipping the update of {start_cmd.machine_name}, because it has multiple instances. This shouldn't be possible, but either way it's now ambiguous which to update."
+                    self.logger.error(
+                        f"Skipping the update of {start_cmd.machine_name}, because there are mltiple machines with that name. This shouldn't be possible, and is an error in the testing framework."
                     )
 
         with self.logger.nested("updating vlans"):
@@ -220,7 +226,9 @@ class Driver:
         new_tests = Path(testscript).read_text()
         if new_tests != self.tests:
             self.tests = Path(testscript).read_text()
-            self.logger.info("Test script updated. We cannot post-hoc modify anything caused by running test_script(), but if you run it now it will reflect the new version.")
+            self.logger.info(
+                "Test script updated. We cannot post-hoc modify anything caused by running test_script(), but if you run it now it will reflect the new version."
+            )
 
         # we can't copy the existing outputs over to the new directory because there might be other files mixed in (and usually is)
         new_out_dir = Path(output_directory)
