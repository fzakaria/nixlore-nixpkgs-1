From: "Taeer Bar-Yam" <taeer.bar-yam@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] correctly detect if machine is booted
Date: Tue, 16 Jan 2024 14:24:48 +0000
Message-ID: <281331.patch.25bb6f48b898@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/25bb6f48b898d35f9b87087bdfe6b8a585f15432
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/driver.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index 4d02920b2e91..5f54047d08db 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -175,9 +175,9 @@ class Driver:
             for idx, machine in enumerate(self.machines):
                 py_name = pythonize_name(machine.name)
                 if machine.name not in names:
-                    if machine.is_up():
+                    if machine.booted:
                         self.logger.warning(
-                            f"{machine.name} removed from the test, but it's running so we're not going to shut it down automatically. Call {py_name}.stop() and re-run rebuild() to remove."
+                            f"skipping removal of {machine.name} from the test, because it's running. Call {py_name}.shutdown() and re-run rebuild() to remove."
                         )
                     else:
                         to_del.append(idx)
