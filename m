From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/swapspace: add tests
Date: Sun, 27 Oct 2024 15:04:16 +0000
Message-ID: <351681.patch.a19a78777083@nixpkgs.nixlore.dev>
In-Reply-To: <351681@nixpkgs.nixlore.dev>
References: <351681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351681/commits/a19a787770835237a3a63e0f2985c864e0fc6dc0
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/swapspace.nix | 83 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 84 insertions(+)
 create mode 100644 nixos/tests/swapspace.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 77632ca4b33b..11f1a9aff746 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -957,6 +957,7 @@ in {
   swap-file-btrfs = handleTest ./swap-file-btrfs.nix {};
   swap-partition = handleTest ./swap-partition.nix {};
   swap-random-encryption = handleTest ./swap-random-encryption.nix {};
+  swapspace = handleTestOn ["aarch64-linux" "x86_64-linux"] ./swapspace.nix {};
   sway = handleTest ./sway.nix {};
   swayfx = handleTest ./swayfx.nix {};
   switchTest = handleTest ./switch-test.nix { ng = false; };
diff --git a/nixos/tests/swapspace.nix b/nixos/tests/swapspace.nix
new file mode 100644
index 000000000000..80a52f5485ed
--- /dev/null
+++ b/nixos/tests/swapspace.nix
@@ -0,0 +1,83 @@
+import ./make-test-python.nix (
+  { pkgs, lib, ... }:
+
+  {
+    name = "swapspace";
+
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [
+        Luflosi
+        phanirithvij
+      ];
+    };
+
+    nodes.machine = {
+      virtualisation.memorySize = 256;
+      systemd.oomd.extraConfig.DefaultMemoryPressureDurationSec = "1s";
+
+      services.swapspace = {
+        enable = true;
+        extraArgs = [ "-v" ];
+        settings = {
+          # test outside /var/lib/swapspace
+          swappath = "/root/swamp";
+          cooldown = 1;
+        };
+      };
+
+      swapDevices = lib.mkOverride 0 [
+        {
+          device = "/root/swapfile";
+          size = 128;
+        }
+      ];
+
+      # adopted from systemd-oomd test
+      systemd.slices.workload = {
+        description = "Test slice for memory pressure kills";
+        sliceConfig = {
+          MemoryAccounting = true;
+          ManagedOOMMemoryPressure = "kill";
+          ManagedOOMMemoryPressureLimit = "70%";
+        };
+      };
+
+      systemd.services.testbloat = {
+        description = "Create a lot of memory pressure";
+        serviceConfig = {
+          Slice = "workload.slice";
+          MemoryHigh = "128M";
+          ExecStart = "${pkgs.coreutils}/bin/tail /dev/zero";
+        };
+      };
+    };
+
+    testScript = ''
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_unit("swapspace.service")
+      machine.wait_for_unit("root-swapfile.swap")
+
+      print(machine.succeed("systemctl status swapspace.service"))
+      print(machine.succeed("swapon --show"))
+
+      swamp = False
+      with subtest("swapspace works and oom is a safeguard"):
+        machine.succeed("systemctl start testbloat.service")
+        # wait for a maximum of 45sec
+        for i in range(1, 11):
+          print(machine.succeed("free -h"))
+          out = machine.succeed("swapon --show")
+          swamp = "/root/swamp" in out
+          print(out)
+          if swamp:
+            machine.succeed("systemctl kill --wait testbloat.service")
+            break
+          machine.sleep(i)
+
+      print(machine.succeed("swapspace -e -s /root/swamp"))
+      machine.succeed("swapoff /root/swapfile")
+      assert machine.succeed("swapon --show") == ""
+      assert swamp
+    '';
+  }
+)
