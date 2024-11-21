From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/tests: add wizarr
Date: Thu, 21 Nov 2024 16:58:14 +0000
Message-ID: <357939.patch.1d7cff4ffc35@nixpkgs.nixlore.dev>
In-Reply-To: <357939@nixpkgs.nixlore.dev>
References: <357939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357939/commits/1d7cff4ffc3524b02f0ea25148073e93c09e4958
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/web-apps/wizarr.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/tests/web-apps/wizarr.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index eb15a5f874e1..e26fa0fc3e4f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1120,6 +1120,7 @@ in {
   wireguard = handleTest ./wireguard {};
   wg-access-server = handleTest ./wg-access-server.nix {};
   without-nix = handleTest ./without-nix.nix {};
+  wizarr = handleTest ./web-apps/wizarr.nix {};
   wmderland = handleTest ./wmderland.nix {};
   workout-tracker = handleTest ./workout-tracker.nix {};
   wpa_supplicant = import ./wpa_supplicant.nix { inherit pkgs runTest; };
diff --git a/nixos/tests/web-apps/wizarr.nix b/nixos/tests/web-apps/wizarr.nix
new file mode 100644
index 000000000000..3ae101df7c3f
--- /dev/null
+++ b/nixos/tests/web-apps/wizarr.nix
@@ -0,0 +1,27 @@
+import ../make-test-python.nix (
+  { lib, pkgs, ... }:
+  {
+    name = "wizarr";
+
+    meta.maintainers = with lib.maintainers; [ pluiedev ];
+
+    nodes.machine =
+      { ... }:
+      {
+        services.wizarr = {
+          enable = true;
+        };
+      };
+
+    testScript = ''
+      import json
+
+      machine.start()
+      machine.wait_for_unit("wizarr.target")
+      machine.wait_until_succeeds("journalctl --since -1m --unit wizarr --grep Listening")
+
+      assert {'status': 'online'} == json.loads(machine.succeed("curl http://localhost:5000"))
+
+    '';
+  }
+)
