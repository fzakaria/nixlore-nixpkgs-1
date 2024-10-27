From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] works on x86-64 test on aarch
Date: Sun, 27 Oct 2024 15:04:21 +0000
Message-ID: <351681.patch.c8037dca6ec5@nixpkgs.nixlore.dev>
In-Reply-To: <351681@nixpkgs.nixlore.dev>
References: <351681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351681/commits/c8037dca6ec5163fc9b529e55245304902bc9352
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/swapspace.nix | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/swapspace.nix b/nixos/tests/swapspace.nix
index 6198cfc21af2..e775f535b52d 100644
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
@@ -31,7 +30,7 @@ import ./make-test-python.nix (
           device = "/root/swapfile";
         }
       ];
-      boot.kernel.sysctl."vm.swappiness" = 30;
+      boot.kernel.sysctl."vm.swappiness" = 60;
     };
 
     testScript = ''
@@ -39,22 +38,27 @@ import ./make-test-python.nix (
       machine.wait_for_unit("swapspace.service")
       machine.wait_for_unit("root-swapfile.swap")
 
-      # sent usr1 and usr2 signals, kind of works outside but not in test
-      print(machine.succeed("journalctl -b -u swapspace.service"))
-      print(machine.succeed("swapon --show"))
-
       swamp = False
       with subtest("swapspace works"):
         machine.execute("mkdir /root/memfs")
-        machine.execute("mount -o size=1G -t tmpfs none /root/memfs")
-        for i in range(35):
+        machine.execute("mount -o size=2G -t tmpfs none /root/memfs")
+        i = 0
+        while i < 14:
+          print(machine.succeed("free -h"))
+          out = machine.succeed("sh -c 'swapon --show --noheadings --raw --bytes | grep /root/swapfile'")
+          row = out.split(' ')
+          freebytes=int(row[2]) - int(row[3]) - 1*1024*1024
+          machine.succeed(f"dd if=/dev/random of=/root/memfs/{i} bs={freebytes} count=1")
+          machine.sleep(1)
           out = machine.succeed("swapon --show")
-          swamp = "/swamp" in out
           print(out)
-          if swamp:
+          swamp = "/swamp" in out
+          if not swamp:
+            i += 1
+          else:
+            print("*"*10, "SWAPED", "*"*10)
             machine.succeed("rm -f /root/memfs/*")
             break
-          machine.execute(f"dd if=/dev/zero of=/root/memfs/{i} bs=4238K count=1")
 
       print(machine.succeed("swapspace -e -s /swamp"))
       assert "/swamp" not in machine.execute("swapon --show")
