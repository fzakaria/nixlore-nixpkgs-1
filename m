From: "Dmytro Kyrychuk" <dmytro@kyrych.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/spice-vdagent: init
Date: Tue, 07 Nov 2023 15:37:57 +0000
Message-ID: <266080.patch.ba2b641657b6@nixpkgs.nixlore.dev>
In-Reply-To: <266080@nixpkgs.nixlore.dev>
References: <266080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266080/commits/ba2b641657b66127b47494041af0bfa5d953d8a1
X-GitHub-Login: dmytrokyrychuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a simple test that verifies that both spice-vdagent and
spice-vdagentd services start when enabled.
---
 nixos/tests/all-tests.nix     |  1 +
 nixos/tests/spice-vdagent.nix | 39 +++++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 nixos/tests/spice-vdagent.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 89e850d57376..98560030d945 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -744,6 +744,7 @@ in {
   sourcehut = handleTest ./sourcehut.nix {};
   spacecookie = handleTest ./spacecookie.nix {};
   spark = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./spark {};
+  spice-vdagent = handleTest ./spice-vdagent.nix {};
   sqlite3-to-mysql = handleTest ./sqlite3-to-mysql.nix {};
   sslh = handleTest ./sslh.nix {};
   sssd = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd.nix {};
diff --git a/nixos/tests/spice-vdagent.nix b/nixos/tests/spice-vdagent.nix
new file mode 100644
index 000000000000..a3e83f0bd4b7
--- /dev/null
+++ b/nixos/tests/spice-vdagent.nix
@@ -0,0 +1,39 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }:
+{
+  name = "spice-vdagent";
+  meta.maintainers = with lib.maintainers; [ dmytrokyrychuk ];
+
+  nodes = {
+    machine =
+      { pkgs, ... }:
+      {
+        imports = [
+          ./common/user-account.nix
+        ];
+
+
+        services.xserver.enable = true;
+        services.xserver.displayManager.sddm.enable = true;
+        services.xserver.desktopManager.plasma5.enable = true;
+        services.xserver.displayManager.autoLogin = {
+          enable = true;
+          user = "alice";
+        };
+
+        services.spice-vdagentd.enable = true;
+        services.spice-vdagent.enable = true;
+      };
+  };
+
+  testScript = { nodes }:
+    let
+      user = nodes.machine.users.users.alice;
+    in
+    ''
+      machine.wait_for_unit("spice-vdagentd")
+
+      # Expecting the service to fail on startup because the test VM is missing
+      # the required virtio channel.
+      machine.wait_until_succeeds("su -c journalctl ${user.name} | grep 'vdagent virtio channel /dev/virtio-ports/com.redhat.spice.0 does not exist, exiting'")
+    '';
+})
