From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] check ofborg df
Date: Sun, 27 Oct 2024 15:04:19 +0000
Message-ID: <351681.patch.05ef5af5cd8e@nixpkgs.nixlore.dev>
In-Reply-To: <351681@nixpkgs.nixlore.dev>
References: <351681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351681/commits/05ef5af5cd8e7f64a30c6d8f2ee7d0d1e316bc25
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/swapspace.nix | 24 ++++--------------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/nixos/tests/swapspace.nix b/nixos/tests/swapspace.nix
index 6198cfc21af2..7c3b5dc835e3 100644
--- a/nixos/tests/swapspace.nix
+++ b/nixos/tests/swapspace.nix
@@ -12,8 +12,7 @@ import ./make-test-python.nix (
     };
 
     nodes.machine = {
-      # aarch64-linux on ofborg is 129M
-      virtualisation.memorySize = 1024;
+      virtualisation.memorySize = 512;
 
       services.swapspace = {
         enable = true;
@@ -24,37 +23,22 @@ import ./make-test-python.nix (
           cooldown = 1;
         };
       };
-
-      swapDevices = lib.mkOverride 0 [
-        {
-          size = 127;
-          device = "/root/swapfile";
-        }
-      ];
-      boot.kernel.sysctl."vm.swappiness" = 30;
     };
 
     testScript = ''
       machine.wait_for_unit("multi-user.target")
       machine.wait_for_unit("swapspace.service")
-      machine.wait_for_unit("root-swapfile.swap")
-
-      # sent usr1 and usr2 signals, kind of works outside but not in test
-      print(machine.succeed("journalctl -b -u swapspace.service"))
-      print(machine.succeed("swapon --show"))
 
       swamp = False
       with subtest("swapspace works"):
-        machine.execute("mkdir /root/memfs")
-        machine.execute("mount -o size=1G -t tmpfs none /root/memfs")
-        for i in range(35):
+        for i in range(50):
+          print(machine.succeed("df -h"))
+          print(machine.succeed("free -h"))
           out = machine.succeed("swapon --show")
           swamp = "/swamp" in out
           print(out)
           if swamp:
-            machine.succeed("rm -f /root/memfs/*")
             break
-          machine.execute(f"dd if=/dev/zero of=/root/memfs/{i} bs=4238K count=1")
 
       print(machine.succeed("swapspace -e -s /swamp"))
       assert "/swamp" not in machine.execute("swapon --show")
