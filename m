From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/syncthing: add guiPasswordFile test
Date: Tue, 25 Mar 2025 23:27:36 +0000
Message-ID: <393239.patch.cf3b0d46155f@nixpkgs.nixlore.dev>
In-Reply-To: <393239@nixpkgs.nixlore.dev>
References: <393239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393239/commits/cf3b0d46155f6b64c3f6aba2103ae6d3eb1ce4cf
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                 |  1 +
 nixos/tests/syncthing-guiPasswordFile.nix | 56 +++++++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 nixos/tests/syncthing-guiPasswordFile.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4614a90b58c6..2be857d9cf66 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1337,6 +1337,7 @@ in
   syncthing = runTest ./syncthing.nix;
   syncthing-no-settings = runTest ./syncthing-no-settings.nix;
   syncthing-guiPassword = runTest ./syncthing-guiPassword.nix;
+  syncthing-guiPasswordFile = runTest ./syncthing-guiPasswordFile.nix;
   syncthing-init = runTest ./syncthing-init.nix;
   syncthing-many-devices = runTest ./syncthing-many-devices.nix;
   syncthing-folders = runTest ./syncthing-folders.nix;
diff --git a/nixos/tests/syncthing-guiPasswordFile.nix b/nixos/tests/syncthing-guiPasswordFile.nix
new file mode 100644
index 000000000000..7e239c6a2ba2
--- /dev/null
+++ b/nixos/tests/syncthing-guiPasswordFile.nix
@@ -0,0 +1,56 @@
+{ lib, pkgs, ... }:
+{
+  name = "syncthing-guiPasswordFile";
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
+      };
+      guiPasswordFile = (pkgs.writeText "syncthing-password-file" ''alice_password'').outPath;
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
