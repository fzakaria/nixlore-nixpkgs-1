From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.mealie: use 'database.createLocally'
Date: Fri, 02 May 2025 16:34:42 +0000
Message-ID: <403670.patch.b8e36dd3936d@nixpkgs.nixlore.dev>
In-Reply-To: <403670@nixpkgs.nixlore.dev>
References: <403670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403670/commits/b8e36dd3936db1c11e89f4c45b2f7dbe46454cf6
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mealie.nix | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/mealie.nix b/nixos/tests/mealie.nix
index 57bff29731d8..21e96dea4114 100644
--- a/nixos/tests/mealie.nix
+++ b/nixos/tests/mealie.nix
@@ -10,20 +10,35 @@ import ./make-test-python.nix (
       ];
     };
 
-    nodes = {
-      server = {
-        services.mealie = {
-          enable = true;
-          port = 9001;
+    nodes =
+      let
+        sqlite = {
+          services.mealie = {
+            enable = true;
+            port = 9001;
+          };
         };
+        postgres = {
+          imports = [ sqlite ];
+          services.mealie.database.createLocally = true;
+        };
+      in
+      {
+        inherit sqlite postgres;
       };
-    };
 
     testScript = ''
       start_all()
-      server.wait_for_unit("mealie.service")
-      server.wait_for_open_port(9001)
-      server.succeed("curl --fail http://localhost:9001")
+
+      def test_mealie(node):
+        node.wait_for_unit("mealie.service")
+        node.wait_for_open_port(9001)
+        node.succeed("curl --fail http://localhost:9001")
+
+      test_mealie(sqlite)
+      simple.send_monitor_command("quit")
+      simple.wait_for_shutdown()
+      test_mealie(postgres)
     '';
   }
 )
