From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atuin: switch to runTest to run the VM test
Date: Mon, 30 Dec 2024 08:21:46 +0000
Message-ID: <369322.patch.5917e244b672@nixpkgs.nixlore.dev>
In-Reply-To: <369322@nixpkgs.nixlore.dev>
References: <369322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369322/commits/5917e244b67216d88f446c469db3eb51fad14755
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/atuin.nix     | 79 ++++++++++++++++++++++-----------------
 2 files changed, 45 insertions(+), 36 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e932f8ab686d..253c284b3eea 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -140,7 +140,7 @@ in {
   atd = handleTest ./atd.nix {};
   atop = handleTest ./atop.nix {};
   atticd = runTest ./atticd.nix;
-  atuin = handleTest ./atuin.nix {};
+  atuin = runTest ./atuin.nix;
   audiobookshelf = handleTest ./audiobookshelf.nix {};
   auth-mysql = handleTest ./auth-mysql.nix {};
   authelia = handleTest ./authelia.nix {};
diff --git a/nixos/tests/atuin.nix b/nixos/tests/atuin.nix
index b637d7eafb2e..ddaeedf10dca 100644
--- a/nixos/tests/atuin.nix
+++ b/nixos/tests/atuin.nix
@@ -1,36 +1,46 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
+{ lib, ... }:
 
-  let
-    testPort = 8888;
-    testUser = "testerman";
-    testPass = "password";
-    testEmail = "test.testerman@test.com";
-  in
-  {
-    name = "atuin";
-    meta.maintainers = with lib.maintainers; [ devusb ];
+let
+  testPort = 8888;
+  testUser = "testerman";
+  testPass = "password";
+  testEmail = "test.testerman@test.com";
+in
+{
+  name = "atuin";
+  meta.maintainers = with lib.maintainers; [ devusb ];
 
-    nodes = {
-      server =
-        { ... }:
-        {
-          services.postgresql.enable = true;
+  defaults =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [
+        pkgs.atuin
+      ];
+    };
+
+  nodes = {
+    server =
+      { ... }:
+      {
+        services.postgresql.enable = true;
 
-          services.atuin = {
-            enable = true;
-            port = testPort;
-            host = "0.0.0.0";
-            openFirewall = true;
-            openRegistration = true;
-          };
+        services.atuin = {
+          enable = true;
+          port = testPort;
+          host = "0.0.0.0";
+          openFirewall = true;
+          openRegistration = true;
         };
+      };
 
-      client = { ... }: { };
+    client = { ... }: { };
 
-    };
+  };
 
-    testScript = with pkgs; ''
+  testScript =
+    { nodes, ... }:
+    #python
+    ''
       start_all()
 
       # wait for atuin server startup
@@ -42,25 +52,24 @@ import ./make-test-python.nix (
       server.execute("echo 'sync_address = \"http://localhost:${toString testPort}\"' > ~/.config/atuin/config.toml")
 
       # register with atuin server on server node
-      server.succeed("${atuin}/bin/atuin register -u ${testUser} -p ${testPass} -e ${testEmail}")
-      _, key = server.execute("${atuin}/bin/atuin key")
+      server.succeed("atuin register -u ${testUser} -p ${testPass} -e ${testEmail}")
+      _, key = server.execute("atuin key")
 
       # store test record in atuin server and sync
-      server.succeed("ATUIN_SESSION=$(${atuin}/bin/atuin uuid) ${atuin}/bin/atuin history start 'shazbot'")
-      server.succeed("ATUIN_SESSION=$(${atuin}/bin/atuin uuid) ${atuin}/bin/atuin sync")
+      server.succeed("ATUIN_SESSION=$(atuin uuid) atuin history start 'shazbot'")
+      server.succeed("ATUIN_SESSION=$(atuin uuid) atuin sync")
 
       # configure atuin client on client node
       client.execute("mkdir -p ~/.config/atuin")
       client.execute("echo 'sync_address = \"http://server:${toString testPort}\"' > ~/.config/atuin/config.toml")
 
       # log in to atuin server on client node
-      client.succeed(f"${atuin}/bin/atuin login -u ${testUser} -p ${testPass} -k \"{key}\"")
+      client.succeed(f"atuin login -u ${testUser} -p ${testPass} -k \"{key}\"")
 
       # pull records from atuin server
-      client.succeed("${atuin}/bin/atuin sync -f")
+      client.succeed("atuin sync -f")
 
       # check for test record
-      client.succeed("ATUIN_SESSION=$(${atuin}/bin/atuin uuid) ${atuin}/bin/atuin history list | grep shazbot")
+      client.succeed("ATUIN_SESSION=$(atuin uuid) atuin history list | grep shazbot")
     '';
-  }
-)
+}
