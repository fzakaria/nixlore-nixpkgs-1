From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/syncthing: add guiPassword test
Date: Tue, 25 Mar 2025 23:27:35 +0000
Message-ID: <393239.patch.e53356c71c76@nixpkgs.nixlore.dev>
In-Reply-To: <393239@nixpkgs.nixlore.dev>
References: <393239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393239/commits/e53356c71c76937b14ffaba7e4bff16fc1d0dae5
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix             |  1 +
 nixos/tests/syncthing-guiPassword.nix | 56 +++++++++++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 nixos/tests/syncthing-guiPassword.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4fd1c64693ac..4614a90b58c6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1336,6 +1336,7 @@ in
   sympa = runTest ./sympa.nix;
   syncthing = runTest ./syncthing.nix;
   syncthing-no-settings = runTest ./syncthing-no-settings.nix;
+  syncthing-guiPassword = runTest ./syncthing-guiPassword.nix;
   syncthing-init = runTest ./syncthing-init.nix;
   syncthing-many-devices = runTest ./syncthing-many-devices.nix;
   syncthing-folders = runTest ./syncthing-folders.nix;
diff --git a/nixos/tests/syncthing-guiPassword.nix b/nixos/tests/syncthing-guiPassword.nix
new file mode 100644
index 000000000000..97ac91f8c77c
--- /dev/null
+++ b/nixos/tests/syncthing-guiPassword.nix
@@ -0,0 +1,56 @@
+{ lib, pkgs, ... }:
+{
+  name = "syncthing-guiPassword";
+  meta.maintainers = with lib.maintainers; [ nullcube ];
+  enableOCR = true;
+
+  nodes.machine = {
+    imports = [ ./common/x11.nix ];
+    environment.systemPackages = with pkgs; [
+      syncthing
+      xdotool
+    ];
+
+    programs.firefox = {
+      enable = true;
+      preferences = {
+        # Prevent firefox from asking to save the password
+        "signon.rememberSignons" = false;
+      };
+    };
+
+    services.syncthing = {
+      enable = true;
+      settings.options.urAccepted = -1;
+      settings.gui = {
+        insecureAdminAccess = false;
+        user = "alice";
+        password = "alice_password";
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("syncthing.service")
+    machine.wait_for_x()
+    machine.execute("xterm -e 'firefox 127.0.0.1:8384' >&2 &")
+    machine.wait_for_window("Syncthing")
+    machine.screenshot("pre-login")
+
+    with subtest("Syncthing requests authentication"):
+      machine.wait_for_text("Authentication Required", 10)
+
+    with subtest("Syncthing password is valid"):
+      machine.execute("xdotool type \"alice\"")
+      machine.execute("xdotool key Tab")
+      machine.execute("xdotool type \"alice_password\"")
+      machine.execute("xdotool key Enter")
+      machine.sleep(2)
+      machine.wait_for_text("This Device", 10)
+      machine.screenshot("post-login")
+
+    with subtest("Plaintext Syncthing password is not in final config"):
+      config = machine.succeed("cat /var/lib/syncthing/.config/syncthing/config.xml")
+      assert "alice_password" not in config
+  '';
+}
