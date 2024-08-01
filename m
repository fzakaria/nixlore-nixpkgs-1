From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] fixup format nixostest
Date: Thu, 01 Aug 2024 13:10:30 +0000
Message-ID: <331524.patch.7f56ff9834f3@nixpkgs.nixlore.dev>
In-Reply-To: <331524@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524/commits/7f56ff9834f33d67e0cb9949ac28a0aa533887aa
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 nixos/tests/firefly-iii-data-importer.nix | 36 +++++++++++------------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/nixos/tests/firefly-iii-data-importer.nix b/nixos/tests/firefly-iii-data-importer.nix
index a7fb27dc2c46..f620fdb1c939 100644
--- a/nixos/tests/firefly-iii-data-importer.nix
+++ b/nixos/tests/firefly-iii-data-importer.nix
@@ -1,24 +1,22 @@
-import ./make-test-python.nix ({ pkgs, ...} :
+import ./make-test-python.nix ({ pkgs, ... }:
 
-{
-  name = "firefly-iii-data-importer";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ litchipi ];
-  };
+  {
+    name = "firefly-iii-data-importer";
+    meta = with pkgs.lib.maintainers; { maintainers = [ litchipi ]; };
 
-  nodes = {
-    server = {
-      services.firefly-iii.data-importer = {
-        enable = true;
-        port = 9001;
+    nodes = {
+      server = {
+        services.firefly-iii.data-importer = {
+          enable = true;
+          port = 9001;
+        };
       };
     };
-  };
 
-  testScript = ''
-    start_all()
-    server.wait_for_unit("firefly-iii-data-importer.service")
-    server.wait_for_open_port(9001)
-    server.succeed("curl --fail http://localhost:9001")
-  '';
-})
+    testScript = ''
+      start_all()
+      server.wait_for_unit("firefly-iii-data-importer.service")
+      server.wait_for_open_port(9001)
+      server.succeed("curl --fail http://localhost:9001")
+    '';
+  })
