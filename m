From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: Allow xwininfo to fail intermittently
Date: Sat, 26 Apr 2025 13:40:49 +0000
Message-ID: <402032.patch.4053b1802032@nixpkgs.nixlore.dev>
In-Reply-To: <402032@nixpkgs.nixlore.dev>
References: <402032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402032/commits/4053b1802032e58a46bd571df2fc5e852a37d90e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../test-driver/src/test_driver/machine/__init__.py  | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 8115a5967a2d..9dc786b60e82 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1162,9 +1162,17 @@ class Machine:
             retry(check_x, timeout)
 
     def get_window_names(self) -> list[str]:
-        return self.succeed(
+        command = (
             r"xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'"
-        ).splitlines()
+        )
+        output = ""
+        with self.nested(f"trying: {command}"):
+            (status, out) = self.execute(command)
+            if status != 0:
+                self.log(f"command failed (exit code {status}), output: {out}")
+            else:
+                output += out
+        return output.splitlines()
 
     def wait_for_window(self, regexp: str, timeout: int = 900) -> None:
         """
