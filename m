From: "Taeer Bar-Yam" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] Apply suggestions from code review
Date: Tue, 16 Jan 2024 14:24:40 +0000
Message-ID: <281331.patch.22bcea569b5b@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/22bcea569b5b6a4dd363616dbd1fb79712569935
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 .../development/running-nixos-tests-interactively.section.md  | 4 ++--
 nixos/lib/test-driver/test_driver/driver.py                   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index 5ccc117c92ad..c2bf38843a25 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -119,8 +119,8 @@ executable produced by the command provided.
 ```
 
 By default the new `nixos-test-driver` executable is assumed to be located at
-the same place the running driver was launched from. This works because the
-`reuslt/` symlink is updated to point at the new derivation. If needed, the path
+the same place the running driver was launched from. This works when the
+`result/` symlink is updated to point at the new derivation output. If needed, the path
 can be overridden with the `exe` parameter to `rebuild()`.
 
 You can also specify the rebuild command at the command line when the driver is
diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index 3afb51a8bb2b..5d72b75b6f57 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -197,7 +197,7 @@ class Driver:
                             machine.start_command = start_cmd
                 else:
                     self.logger.warning(
-                        f"{start_cmd.machine_name} has multiple instances. This shouldn't be possible, but either way it's now ambiguous which to update."
+                        f"Skipping the update of {start_cmd.machine_name}, because it has multiple instances. This shouldn't be possible, but either way it's now ambiguous which to update."
                     )
 
         with self.logger.nested("updating vlans"):
