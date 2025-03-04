From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/zipline: add interactive config
Date: Tue, 04 Mar 2025 22:03:36 +0000
Message-ID: <387119.patch.0deb1b285f9e@nixpkgs.nixlore.dev>
In-Reply-To: <387119@nixpkgs.nixlore.dev>
References: <387119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387119/commits/0deb1b285f9ebf5b51e74041b65a5f0fef0b0e82
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zipline.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/tests/zipline.nix b/nixos/tests/zipline.nix
index dfda9230ea7c..023c4484a810 100644
--- a/nixos/tests/zipline.nix
+++ b/nixos/tests/zipline.nix
@@ -1,4 +1,5 @@
 { lib, ... }:
+
 {
   name = "zipline";
   meta.maintainers = with lib.maintainers; [ defelo ];
@@ -20,6 +21,18 @@
     networking.hosts."127.0.0.1" = [ "zipline.local" ];
   };
 
+  interactive.nodes.machine = {
+    services.zipline.settings.CORE_HOSTNAME = lib.mkForce "0.0.0.0";
+    networking.firewall.allowedTCPPorts = [ 8000 ];
+    virtualisation.forwardPorts = [
+      {
+        from = "host";
+        host.port = 8000;
+        guest.port = 8000;
+      }
+    ];
+  };
+
   testScript = ''
     import json
     import re
