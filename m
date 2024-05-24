From: "Bryn Sinclair" <67189813+fred21O4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add test for /etc symlink cleanup/creation
Date: Fri, 24 May 2024 05:41:55 +0000
Message-ID: <314192.patch.287b1cc01ccc@nixpkgs.nixlore.dev>
In-Reply-To: <314192@nixpkgs.nixlore.dev>
References: <314192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314192/commits/287b1cc01ccc1c21b49cd1c30b68d8a38f77af23
X-GitHub-Login: fred21O4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix   |   1 +
 nixos/tests/etc-cleanup.nix | 110 ++++++++++++++++++++++++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 nixos/tests/etc-cleanup.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 98ba04119ea5..0519a86a71d7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -293,6 +293,7 @@ in {
   eris-server = handleTest ./eris-server.nix {};
   esphome = handleTest ./esphome.nix {};
   etc = pkgs.callPackage ../modules/system/etc/test.nix { inherit evalMinimalConfig; };
+  etc-cleanup = handleTest ./etc-cleanup.nix {};
   activation = pkgs.callPackage ../modules/system/activation/test.nix { };
   activation-var = runTest ./activation/var.nix;
   activation-nix-channel = runTest ./activation/nix-channel.nix;
diff --git a/nixos/tests/etc-cleanup.nix b/nixos/tests/etc-cleanup.nix
new file mode 100644
index 000000000000..d3be527223b0
--- /dev/null
+++ b/nixos/tests/etc-cleanup.nix
@@ -0,0 +1,110 @@
+# Test the etc modules file cleanup.
+
+import ./make-test-python.nix ( { ... } : {
+  name = "etc-cleanup";
+  meta = {
+    maintainers = [ ];
+  };
+
+  nodes =
+    { initial =
+        { ... }:
+        {
+          environment.etc = {
+            "remove" = {
+              # this symlink should be removed after switching
+              text = "remove";
+            };
+
+            "change" = {
+              # this symlinks contents should change after switching
+              text = "previous";
+            };
+
+            "persist" = {
+              # this symlinks contents should stay the same after switching
+              text = "persist";
+            };
+
+            # test direct symlinks get updated
+            # non direct symlinks dont need to be updated as the point to /etc/static/*
+            # which contains the updated files after a rebuild, however direct symlinks dont have this indirection
+            "direct-change" = {
+              text = "state1";
+              mode = "direct-symlink";
+            };
+          };
+        };
+
+      # Dummy configuration to check whether firewall.service will be honored
+      # during system activation. This only needs to be different to the
+      # original walled configuration so that there is a change in the service
+      # file.
+      swap =
+        { ... }:
+        {
+          environment.etc = {
+            "created" = {
+              # this symlink should be added after switching
+              text = "created";
+            };
+
+            "change" = {
+              text = "next";
+            };
+
+            "persist" = {
+              text = "persist";
+            };
+
+            "direct-change" = {
+              text = "state2";
+              mode = "direct-symlink";
+            };
+          };
+        };
+    };
+
+  testScript = { nodes, ... }: let
+    newSystem = nodes.swap.system.build.toplevel;
+  in ''
+    # wait for startup
+    initial.wait_for_file("/etc/remove")
+
+    # test that symlinks get created
+    initial.succeed("test -L /etc/remove")
+    initial.succeed("test -L /etc/change")
+    initial.succeed("test -L /etc/persist")
+
+    # test that symlinks that get added after switching
+    # are not already present
+    initial.succeed("test ! -L /etc/added")
+
+    initial.succeed("test -L /etc/direct-change")
+    initial.succeed("grep state1 /etc/direct-change")
+
+    # switch
+    initial.succeed("${newSystem}/bin/switch-to-configuration test")
+
+    # test that the expected changes happend
+
+    # test for removal
+    initial.succeed("test ! -L /etc/remove")
+
+    # test for creation
+    initial.succeed("test -L /etc/created")
+    initial.succeed("grep 'created' /etc/created")
+
+    # test for persistence
+    initial.succeed("test -L /etc/persist")
+    initial.succeed("grep 'persist' /etc/persist")
+
+    # test for modification
+    initial.succeed("test -L /etc/change")
+    initial.succeed("grep 'next' /etc/change")
+
+    # test direct-symlink
+    initial.succeed("test -L /etc/direct-change")
+    initial.succeed("grep state2 /etc/direct-change")
+  '';
+})
