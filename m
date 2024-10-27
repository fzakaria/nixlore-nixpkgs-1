From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Revert "check ofborg df"
Date: Sun, 27 Oct 2024 15:04:20 +0000
Message-ID: <351681.patch.08fcc90f9225@nixpkgs.nixlore.dev>
In-Reply-To: <351681@nixpkgs.nixlore.dev>
References: <351681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351681/commits/08fcc90f9225da97213065f75694b172236a0567
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 05ef5af5cd8e7f64a30c6d8f2ee7d0d1e316bc25.
---
 nixos/tests/swapspace.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/swapspace.nix b/nixos/tests/swapspace.nix
index 7c3b5dc835e3..6198cfc21af2 100644
--- a/nixos/tests/swapspace.nix
+++ b/nixos/tests/swapspace.nix
@@ -12,7 +12,8 @@ import ./make-test-python.nix (
     };
 
     nodes.machine = {
-      virtualisation.memorySize = 512;
+      # aarch64-linux on ofborg is 129M
+      virtualisation.memorySize = 1024;
 
       services.swapspace = {
         enable = true;
@@ -23,22 +24,37 @@ import ./make-test-python.nix (
           cooldown = 1;
         };
       };
+
+      swapDevices = lib.mkOverride 0 [
+        {
+          size = 127;
+          device = "/root/swapfile";
+        }
+      ];
+      boot.kernel.sysctl."vm.swappiness" = 30;
     };
 
     testScript = ''
       machine.wait_for_unit("multi-user.target")
       machine.wait_for_unit("swapspace.service")
+      machine.wait_for_unit("root-swapfile.swap")
+
+      # sent usr1 and usr2 signals, kind of works outside but not in test
+      print(machine.succeed("journalctl -b -u swapspace.service"))
+      print(machine.succeed("swapon --show"))
 
       swamp = False
       with subtest("swapspace works"):
-        for i in range(50):
-          print(machine.succeed("df -h"))
-          print(machine.succeed("free -h"))
+        machine.execute("mkdir /root/memfs")
+        machine.execute("mount -o size=1G -t tmpfs none /root/memfs")
+        for i in range(35):
           out = machine.succeed("swapon --show")
           swamp = "/swamp" in out
           print(out)
           if swamp:
+            machine.succeed("rm -f /root/memfs/*")
             break
+          machine.execute(f"dd if=/dev/zero of=/root/memfs/{i} bs=4238K count=1")
 
       print(machine.succeed("swapspace -e -s /swamp"))
       assert "/swamp" not in machine.execute("swapon --show")
