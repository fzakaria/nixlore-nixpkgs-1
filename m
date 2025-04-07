From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTest.homebox: test postgres provisioning
Date: Mon, 07 Apr 2025 20:49:50 +0000
Message-ID: <396915.patch.52cb257ea6b3@nixpkgs.nixlore.dev>
In-Reply-To: <396915@nixpkgs.nixlore.dev>
References: <396915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396915/commits/52cb257ea6b3da911b134143117d9c7480c4a312
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/homebox.nix | 39 ++++++++++++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/homebox.nix b/nixos/tests/homebox.nix
index 2d14a153c976..aadcd4269774 100644
--- a/nixos/tests/homebox.nix
+++ b/nixos/tests/homebox.nix
@@ -8,19 +8,36 @@ import ./make-test-python.nix (
     meta = with pkgs.lib.maintainers; {
       maintainers = [ patrickdag ];
     };
-    nodes.machine = {
-      services.homebox = {
-        enable = true;
-        settings.HBOX_WEB_PORT = port;
-      };
-    };
+    nodes =
+      let
+        self = {
+          simple = {
+            services.homebox = {
+              enable = true;
+              settings.HBOX_WEB_PORT = port;
+            };
+          };
+
+          postgres = {
+            imports = [ self.simple ];
+            services.homebox.database.createLocally = true;
+          };
+        };
+      in
+      self;
     testScript = ''
-      machine.wait_for_unit("homebox.service")
-      machine.wait_for_open_port(${port})
+      def test_homebox(node):
+        node.wait_for_unit("homebox.service")
+        node.wait_for_open_port(${port})
+
+        node.succeed("curl --fail -X GET 'http://localhost:${port}/'")
+        out = node.succeed("curl --fail 'http://localhost:${port}/api/v1/status'")
+        assert '"health":true' in out
 
-      machine.succeed("curl --fail -X GET 'http://localhost:${port}/'")
-      out = machine.succeed("curl --fail 'http://localhost:${port}/api/v1/status'")
-      assert '"health":true' in out
+      test_homebox(simple)
+      simple.send_monitor_command("quit")
+      simple.wait_for_shutdown()
+      test_homebox(postgres)
     '';
   }
 )
