From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.scrutiny: add test for notification feature
Date: Tue, 18 Jun 2024 02:19:25 +0000
Message-ID: <320672.patch.a9085572f2a0@nixpkgs.nixlore.dev>
In-Reply-To: <320672@nixpkgs.nixlore.dev>
References: <320672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320672/commits/a9085572f2a0d645b20a404262554991405119fa
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/scrutiny.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/scrutiny.nix b/nixos/tests/scrutiny.nix
index a81dd60d8518..93a28c861dcf 100644
--- a/nixos/tests/scrutiny.nix
+++ b/nixos/tests/scrutiny.nix
@@ -15,7 +15,18 @@ import ./make-test-python.nix (
         }:
         {
           services = {
-            scrutiny.enable = true;
+            scrutiny = {
+              enable = true;
+              settings = {
+                notify.urls = [
+                  {
+                    _secret = pkgs.writeText "notify-script" "script://${pkgs.writeShellScript "touch-test-file" ''
+                      echo "HelloWorld" > /run/scrutiny/hello
+                    ''}";
+                  }
+                ];
+              };
+            };
             scrutiny.collector.enable = true;
           };
 
@@ -78,6 +89,12 @@ import ./make-test-python.nix (
 
       # Ensure the application is actually rendered by the Javascript
       machine.succeed("PYTHONUNBUFFERED=1 selenium-script")
+
+      # Test notification and genJqSecretsReplacementSnippet
+      machine.succeed("curl -X POST http://localhost:8080/api/health/notify")
+      machine.wait_for_file("/run/scrutiny/hello")
+      output = machine.succeed("cat /run/scrutiny/hello")
+      assert "HelloWorld" in output
     '';
   }
 )
