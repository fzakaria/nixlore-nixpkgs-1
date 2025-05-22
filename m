From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/livekit: test local ingress service integration
Date: Thu, 22 May 2025 12:58:43 +0000
Message-ID: <409757.patch.b9559be8c40e@nixpkgs.nixlore.dev>
In-Reply-To: <409757@nixpkgs.nixlore.dev>
References: <409757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409757/commits/b9559be8c40ed77f89706e8b420da498d90db290
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/networking/livekit.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/networking/livekit.nix b/nixos/tests/networking/livekit.nix
index 3f72ee5a050c..83fb3391a1f1 100644
--- a/nixos/tests/networking/livekit.nix
+++ b/nixos/tests/networking/livekit.nix
@@ -1,6 +1,7 @@
 {
-  pkgs,
+  config,
   lib,
+  pkgs,
   ...
 }:
 {
@@ -15,11 +16,28 @@
       };
       settings.port = 8000;
     };
+
+    specialisation.ingress = {
+      inheritParentConfig = true;
+      configuration = {
+        services.livekit = {
+          ingress.enable = true;
+          redis.port = 6379;
+        };
+      };
+    };
   };
 
   testScript = ''
-    machine.wait_for_unit("livekit.service")
-    machine.wait_for_open_port(8000)
-    machine.succeed("curl 127.0.0.1:8000 -L --fail")
+    with subtest("Test livekit service"):
+      machine.wait_for_unit("livekit.service")
+      machine.wait_for_open_port(8000)
+      machine.succeed("curl 127.0.0.1:8000 -L --fail")
+
+    with subtest("Test locally distributed livekit service with ingress component"):
+      machine.succeed("${config.nodes.machine.system.build.toplevel}/specialisation/ingress/bin/switch-to-configuration test")
+      machine.wait_for_unit("livekit-ingress.service")
+      machine.wait_for_open_port(8080)
+      machine.log(machine.succeed("curl --fail -X OPTIONS 127.0.0.1:8080/whip/test"))
   '';
 }
