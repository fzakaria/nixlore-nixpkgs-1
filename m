From: "Taeer Bar-Yam" <taeer.bar-yam@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] more updates from review
Date: Tue, 16 Jan 2024 14:24:41 +0000
Message-ID: <281331.patch.c7092b373f58@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/c7092b373f587e82838d0c99d29e320d68152eee
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/driver.py | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index 5d72b75b6f57..8fa94f450e49 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -186,7 +186,7 @@ class Driver:
                         with self.logger.nested(
                             f"{start_cmd.machine_name} updated. switching to new configuration"
                         ):
-                            # TODO: assuming things are at well-known paths isn't great
+                            machine.succeed(f"ls {start_cmd._cmd}")
                             switch_cmd = (
                                 Path(start_cmd._cmd).parent.parent
                                 / "system"
@@ -217,11 +217,10 @@ class Driver:
                 if nr not in old_nrs:
                     self.vlans.append(VLan(nr, tmp_dir, self.logger))
 
-        # if the test script has already been run we can't post-hoc modify the actions, but we can at least update the script
         new_tests = Path(testscript).read_text()
         if new_tests != self.tests:
             self.tests = Path(testscript).read_text()
-            self.logger.info("test script updated")
+            self.logger.info("Test script updated. We cannot post-hoc modify anything caused by running test_script(), but if you run it now it will reflect the new version.")
 
         # we can't copy the existing outputs over to the new directory because there might be other files mixed in (and usually is)
         new_out_dir = Path(output_directory)
