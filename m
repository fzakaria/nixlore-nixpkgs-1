From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lib/test-driver: add wait_for_unit_active_state function
Date: Wed, 02 Apr 2025 23:46:38 +0000
Message-ID: <395622.patch.f3f9e4a77090@nixpkgs.nixlore.dev>
In-Reply-To: <395622@nixpkgs.nixlore.dev>
References: <395622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395622/commits/f3f9e4a770900b55a8d57043fb170afa40d05e9b
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait for a systemd unit to get into the given state.
More generic version of `wait_for_unit` which only waits for the
`"active"` state and throws on the `"failed"` and `"inactive"` state.
This is useful to assert that a unit failed for example.
---
 .../test-driver/src/test_driver/machine.py    | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/lib/test-driver/src/test_driver/machine.py b/nixos/lib/test-driver/src/test_driver/machine.py
index cba386ae86b4..d03651c20ae6 100644
--- a/nixos/lib/test-driver/src/test_driver/machine.py
+++ b/nixos/lib/test-driver/src/test_driver/machine.py
@@ -397,6 +397,30 @@ class Machine:
         self.monitor.send(message)
         return self.wait_for_monitor_prompt()
 
+    def wait_for_unit_active_state(
+        self, unit: str, desired_state: str, user: str | None = None, timeout: int = 900
+    ) -> None:
+        """
+        Wait for a systemd unit to get into the given state.
+        More generic version of `wait_for_unit` which only waits for the
+        `"active"` state and throws on the `"failed"` and `"inactive"` state.
+        This is useful to assert that a unit failed for example.
+        """
+
+        def check_state(last_try: bool) -> bool:
+            current_state = self.get_unit_property(unit, "ActiveState", user)
+            if last_try and current_state != desired_state:
+                raise Exception(
+                    f'unit "{unit}" reached state "{current_state}", expected "{desired_state}"'
+                )
+            return current_state == desired_state
+
+        with self.nested(
+            f"waiting for unit {unit} to reach state {desired_state}"
+            + (f" with user {user}" if user is not None else "")
+        ):
+            retry(check_state, timeout)
+
     def wait_for_unit(
         self, unit: str, user: str | None = None, timeout: int = 900
     ) -> None:
