From: "Joshua Skrzypek" <jskrzypek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] void-editor: add tests
Date: Tue, 15 Apr 2025 21:47:45 +0000
Message-ID: <398996.patch.6632e3fef5d7@nixpkgs.nixlore.dev>
In-Reply-To: <398996@nixpkgs.nixlore.dev>
References: <398996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398996/commits/6632e3fef5d761a7a8d156c152b7de380367703c
X-GitHub-Login: jskrzypek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix   |  1 +
 nixos/tests/void-editor.nix | 90 +++++++++++++++++++++++++++++++++++++
 2 files changed, 91 insertions(+)
 create mode 100644 nixos/tests/void-editor.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 610a57f674bd..032a97f744cd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1445,6 +1445,7 @@ in
   vm-variant = handleTest ./vm-variant.nix { };
   vscode-remote-ssh = handleTestOn [ "x86_64-linux" ] ./vscode-remote-ssh.nix { };
   vscodium = discoverTests (import ./vscodium.nix);
+  void-editor = discoverTests (import ./void-editor.nix);
   vsftpd = handleTest ./vsftpd.nix { };
   waagent = handleTest ./waagent.nix { };
   wakapi = runTest ./wakapi.nix;
diff --git a/nixos/tests/void-editor.nix b/nixos/tests/void-editor.nix
new file mode 100644
index 000000000000..aa3dd2049673
--- /dev/null
+++ b/nixos/tests/void-editor.nix
@@ -0,0 +1,90 @@
+let
+  tests = {
+    wayland =
+      { pkgs, ... }:
+      {
+        imports = [ ./common/wayland-cage.nix ];
+
+        # We scale void-editor to help OCR find the small "Untitled" text.
+        services.cage.program = "${pkgs.void-editor}/bin/void --force-device-scale-factor=2";
+
+        environment.variables.NIXOS_OZONE_WL = "1";
+        environment.variables.DISPLAY = "do not use";
+
+        fonts.packages = with pkgs; [ dejavu_fonts ];
+      };
+    xorg =
+      { pkgs, ... }:
+      {
+        imports = [
+          ./common/user-account.nix
+          ./common/x11.nix
+        ];
+
+        virtualisation.memorySize = 2047;
+        services.xserver.enable = true;
+        services.xserver.displayManager.sessionCommands = ''
+          ${pkgs.void-editor}/bin/void --force-device-scale-factor=2
+        '';
+        test-support.displayManager.auto.user = "alice";
+      };
+  };
+
+  mkTest =
+    name: machine:
+    import ./make-test-python.nix (
+      { pkgs, ... }:
+      {
+        inherit name;
+
+        nodes = {
+          "${name}" = machine;
+        };
+
+        enableOCR = true;
+
+        testScript = ''
+          @polling_condition
+          def void_running():
+              machine.succeed('pgrep -x void')
+
+
+          start_all()
+
+          machine.wait_for_unit('graphical.target')
+
+          void_running.wait() # type: ignore[union-attr]
+          with void_running: # type: ignore[union-attr]
+              # Wait until void is visible. "File" is in the menu bar.
+              machine.wait_for_text('Get Started with')
+              machine.screenshot('start_screen')
+
+              test_string = 'testfile'
+
+              # Create a new file
+              machine.send_key('ctrl-n')
+              machine.wait_for_text('Untitled')
+              machine.screenshot('empty_editor')
+
+              # Type a string
+              machine.send_chars(test_string)
+              machine.wait_for_text(test_string)
+              machine.screenshot('editor')
+
+              # Save the file
+              machine.send_key('ctrl-s')
+              machine.wait_for_text('(Save|Desktop|alice|Size)')
+              machine.screenshot('save_window')
+              machine.send_key('ret')
+
+              # (the default filename is the first line of the file)
+              machine.wait_for_file(f'/home/alice/{test_string}')
+
+          # machine.send_key('ctrl-q')
+          # machine.wait_until_fails('pgrep -x codium')
+        '';
+      }
+    );
+
+in
+builtins.mapAttrs (k: v: mkTest k v) tests
