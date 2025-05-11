From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/dotool: add test
Date: Sun, 11 May 2025 20:29:11 +0000
Message-ID: <406262.patch.656bd5265f97@nixpkgs.nixlore.dev>
In-Reply-To: <406262@nixpkgs.nixlore.dev>
References: <406262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406262/commits/656bd5265f9735acddc90ca96ff8f8b90411129f
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/dotool.nix    | 28 ++++++++++++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 nixos/tests/dotool.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a50c15852666..21b13908d1e3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -456,6 +456,7 @@ in
   dokuwiki = runTest ./dokuwiki.nix;
   dolibarr = runTest ./dolibarr.nix;
   domination = runTest ./domination.nix;
+  dotool = runTest ./dotool.nix;
   dovecot = runTest ./dovecot.nix;
   drawterm = discoverTests (import ./drawterm.nix);
   draupnir = runTest ./matrix/draupnir.nix;
diff --git a/nixos/tests/dotool.nix b/nixos/tests/dotool.nix
new file mode 100644
index 000000000000..982f8d2b9b3a
--- /dev/null
+++ b/nixos/tests/dotool.nix
@@ -0,0 +1,28 @@
+{ lib, ... }:
+{
+  name = "dotool";
+  meta.maintainers = with lib.maintainers; [ dtomvan ];
+
+  enableOCR = true;
+
+  nodes.machine = {
+    imports = [ ./common/user-account.nix ];
+
+    programs.dotool = {
+      enable = true;
+      allowedUsers = [ "alice" ];
+    };
+
+    services.getty.autologinUser = "alice";
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_text("alice")
+    machine.succeed("echo 'type echo \"Hello world\" > /tmp/output' | sudo -u alice -i dotool")
+    machine.succeed("echo 'key enter' | sudo -u alice -i dotool")
+    machine.wait_until_succeeds("grep -F 'Hello world' /tmp/output")
+  '';
+}
