From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] nixos/tests/chrony: use specializations instead of multiple machines
Date: Sun, 08 Sep 2024 05:30:15 +0000
Message-ID: <340445.patch.7dd3489daba3@nixpkgs.nixlore.dev>
In-Reply-To: <340445@nixpkgs.nixlore.dev>
References: <340445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340445/commits/7dd3489daba39a590dc9e535aa09314f115819a0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/chrony.nix | 30 ++++++++++++++----------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/chrony.nix b/nixos/tests/chrony.nix
index 578b1e32d50c..ff8bb271f237 100644
--- a/nixos/tests/chrony.nix
+++ b/nixos/tests/chrony.nix
@@ -7,25 +7,23 @@ import ./make-test-python.nix ({ lib, ... }:
   };
 
   nodes = {
-    default = {
+    machine = {
       services.chrony.enable = true;
-    };
-    graphene-hardened = {
-      services.chrony.enable = true;
-      services.chrony.enableMemoryLocking = true;
-      environment.memoryAllocator.provider = "graphene-hardened";
-      # dhcpcd privsep is incompatible with graphene-hardened
-      networking.useNetworkd = true;
+
+      specialisation.hardened.configuration = {
+        services.chrony.enableMemoryLocking = true;
+        environment.memoryAllocator.provider = "graphene-hardened";
+        # dhcpcd privsep is incompatible with graphene-hardened
+        networking.useNetworkd = true;
+      };
     };
   };
 
-  testScript = {nodes, ...} : let
-    graphene-hardened = nodes.graphene-hardened.system.build.toplevel;
-  in ''
-    default.start()
-    default.wait_for_unit('multi-user.target')
-    default.succeed('systemctl is-active chronyd.service')
-    default.succeed('${graphene-hardened}/bin/switch-to-configuration test')
-    default.succeed('systemctl is-active chronyd.service')
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit('multi-user.target')
+    machine.succeed('systemctl is-active chronyd.service')
+    machine.succeed('/run/current-system/specialisation/hardened/bin/switch-to-configuration test')
+    machine.succeed('systemctl is-active chronyd.service')
   '';
 })
