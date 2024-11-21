From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.artalk: add auth test
Date: Thu, 21 Nov 2024 04:53:40 +0000
Message-ID: <357762.patch.8a7f909947a8@nixpkgs.nixlore.dev>
In-Reply-To: <357762@nixpkgs.nixlore.dev>
References: <357762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357762/commits/8a7f909947a836f93a068cb26754a3ff4e69f6a9
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/artalk.nix    | 68 +++++++++++++++++++++++++++------------
 2 files changed, 49 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6ce214cc4ed6..3ff13868939b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -135,7 +135,7 @@ in {
   archi = handleTest ./archi.nix {};
   aria2 = handleTest ./aria2.nix {};
   armagetronad = handleTest ./armagetronad.nix {};
-  artalk = handleTest ./artalk.nix {};
+  artalk = runTest ./artalk.nix;
   atd = handleTest ./atd.nix {};
   atop = handleTest ./atop.nix {};
   atticd = runTest ./atticd.nix;
diff --git a/nixos/tests/artalk.nix b/nixos/tests/artalk.nix
index 1338e5cd380c..336392ed67e3 100644
--- a/nixos/tests/artalk.nix
+++ b/nixos/tests/artalk.nix
@@ -1,28 +1,56 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
+{ lib, pkgs, ... }:
+{
 
-    name = "artalk";
+  name = "artalk";
 
-    meta = {
-      maintainers = with lib.maintainers; [ moraxyc ];
-    };
+  meta = {
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
 
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        environment.systemPackages = [ pkgs.curl ];
-        services.artalk = {
-          enable = true;
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [
+        pkgs.curl
+        pkgs.artalk
+        pkgs.sudo
+      ];
+      services.artalk = {
+        enable = true;
+        settings = {
+          cache.enabled = true;
+          admin_users = [
+            {
+              name = "admin";
+              email = "admin@example.org";
+              # md5 for 'password'
+              password = "(md5)5F4DCC3B5AA765D61D8327DEB882CF99";
+            }
+          ];
         };
       };
+    };
+
+  testScript = ''
+    import json
+    machine.wait_for_unit("artalk.service")
+
+    machine.wait_for_open_port(23366)
 
-    testScript = ''
-      machine.wait_for_unit("artalk.service")
+    assert '${pkgs.artalk.version}' in machine.succeed("curl --fail --max-time 10 http://127.0.0.1:23366/api/v2/version")
 
-      machine.wait_for_open_port(23366)
+    # Get token
+    result = json.loads(machine.succeed("""
+      curl --fail -X POST --json '{
+              "email": "admin@example.org",
+              "password": "password"
+              }' 'http://127.0.0.1:23366/api/v2/auth/email/login'
+      """))
+    token = result['token']
 
-      machine.succeed("curl --fail --max-time 10 http://127.0.0.1:23366/")
-    '';
-  }
-)
+    # Test admin
+    machine.succeed(f"""
+      curl --fail -X POST --header 'Authorization: {token}' 'http://127.0.0.1:23366/api/v2/cache/flush'
+      """)
+  '';
+}
