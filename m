From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/test-driver: improve wording on comments about new error handling
Date: Tue, 18 Mar 2025 15:45:55 +0000
Message-ID: <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
In-Reply-To: <390996@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996/commits/deff22bcc8ba821efda81d567301a34a3d51b999
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Benoit de Chezelles <bew@users.noreply.github.com>
---
 nixos/lib/test-driver/src/test_driver/driver.py | 2 ++
 nixos/lib/test-driver/src/test_driver/errors.py | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 56f29ffe24f1..49b6692bf422 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -188,6 +188,8 @@ class Driver:
                 sys.exit(1)
             except RequestedAssertionFailed:
                 exc_type, exc, tb = sys.exc_info()
+                # We manually print the stack frames, keeping only the ones from the test script
+                # (note: because the script is not a real file, the frame filename is `<string>`)
                 filtered = [
                     frame
                     for frame in traceback.extract_tb(tb)
diff --git a/nixos/lib/test-driver/src/test_driver/errors.py b/nixos/lib/test-driver/src/test_driver/errors.py
index 449fef0d30c7..fe072b5185c9 100644
--- a/nixos/lib/test-driver/src/test_driver/errors.py
+++ b/nixos/lib/test-driver/src/test_driver/errors.py
@@ -15,6 +15,6 @@ class RequestedAssertionFailed(AssertionError):
     e.g. a failing `t.assertEqual(...)` or `machine.succeed(...)`.
 
     This gets special treatment in error reporting: i.e. it gets
-    `!!!` as prefix just as `MachineError`, but all stack frames that are
-    not from `testScript` also get removed.
+    `!!!` as prefix just as `MachineError`, but only stack frames coming
+    from `testScript` will show up in logs.
     """
