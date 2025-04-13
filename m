From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/test-driver: Allow xwininfo to fail intermittently
Date: Sun, 13 Apr 2025 17:59:51 +0000
Message-ID: <398413.patch.66162fde0306@nixpkgs.nixlore.dev>
In-Reply-To: <398413@nixpkgs.nixlore.dev>
References: <398413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398413/commits/66162fde0306f6104ed45fa40662848d7c4b2f30
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/machine.py | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine.py b/nixos/lib/test-driver/src/test_driver/machine.py
index 1b9dd1262ce6..26a9ebce5a0b 100644
--- a/nixos/lib/test-driver/src/test_driver/machine.py
+++ b/nixos/lib/test-driver/src/test_driver/machine.py
@@ -1230,9 +1230,17 @@ class Machine:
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
