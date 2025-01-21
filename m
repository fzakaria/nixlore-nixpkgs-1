From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixosTests.mongodb: migrate from handleTest to runTest
Date: Tue, 21 Jan 2025 16:47:33 +0000
Message-ID: <375587.patch.fd348f435439@nixpkgs.nixlore.dev>
In-Reply-To: <375587@nixpkgs.nixlore.dev>
References: <375587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375587/commits/fd348f4354390ae87836e879730d4465449cd239
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/mongodb.nix   | 101 ++++++++++++++++++--------------------
 2 files changed, 50 insertions(+), 53 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a8c334f62b84..467263d37dc4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -622,7 +622,7 @@ in {
   monado = handleTest ./monado.nix {};
   monetdb = handleTest ./monetdb.nix {};
   monica = handleTest ./web-apps/monica.nix {};
-  mongodb = handleTest ./mongodb.nix {};
+  mongodb = runTest ./mongodb.nix;
   moodle = handleTest ./moodle.nix {};
   moonraker = handleTest ./moonraker.nix {};
   mopidy = handleTest ./mopidy.nix {};
diff --git a/nixos/tests/mongodb.nix b/nixos/tests/mongodb.nix
index a42ba0abf423..c1dac415234f 100644
--- a/nixos/tests/mongodb.nix
+++ b/nixos/tests/mongodb.nix
@@ -1,59 +1,56 @@
 # This test start mongodb, runs a query using mongo shell
+{ pkgs, ... }:
+let
+  testQuery = pkgs.writeScript "nixtest.js" ''
+    db.greetings.insert({ "greeting": "hello" });
+    print(db.greetings.findOne().greeting);
+  '';
 
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  let
-    testQuery = pkgs.writeScript "nixtest.js" ''
-      db.greetings.insert({ "greeting": "hello" });
-      print(db.greetings.findOne().greeting);
-    '';
-
-    runMongoDBTest = pkg: ''
-      node.execute("(rm -rf data || true) && mkdir data")
-      node.execute(
-          "${pkg}/bin/mongod --fork --logpath logs --dbpath data"
-      )
-      node.wait_for_open_port(27017)
+  runMongoDBTest = pkg: ''
+    node.execute("(rm -rf data || true) && mkdir data")
+    node.execute(
+        "${pkg}/bin/mongod --fork --logpath logs --dbpath data"
+    )
+    node.wait_for_open_port(27017)
 
-      assert "hello" in node.succeed(
-          "${pkg}/bin/mongo ${testQuery}"
-      )
+    assert "hello" in node.succeed(
+        "${pkg}/bin/mongo ${testQuery}"
+    )
 
-      node.execute(
-          "${pkg}/bin/mongod --shutdown --dbpath data"
-      )
-      node.wait_for_closed_port(27017)
-    '';
+    node.execute(
+        "${pkg}/bin/mongod --shutdown --dbpath data"
+    )
+    node.wait_for_closed_port(27017)
+  '';
 
-  in
-  {
-    name = "mongodb";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [
-        bluescreen303
-        offline
-        phile314
-      ];
-    };
+in
+{
+  name = "mongodb";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [
+      bluescreen303
+      offline
+      phile314
+    ];
+  };
 
-    nodes = {
-      node =
-        { ... }:
-        {
-          environment.systemPackages = with pkgs; [
-            # remember to update mongodb.passthru.tests if you change this
-            mongodb-7_0
-          ];
-        };
-    };
+  nodes = {
+    node =
+      { ... }:
+      {
+        environment.systemPackages = with pkgs; [
+          # remember to update mongodb.passthru.tests if you change this
+          mongodb-7_0
+        ];
+      };
+  };
 
-    testScript =
-      ''
-        node.start()
-      ''
-      + runMongoDBTest pkgs.mongodb-7_0
-      + ''
-        node.shutdown()
-      '';
-  }
-)
+  testScript =
+    ''
+      node.start()
+    ''
+    + runMongoDBTest pkgs.mongodb-7_0
+    + ''
+      node.shutdown()
+    '';
+}
