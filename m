From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixosTests.mongodb: actually use mongodb service module and add support for mongodb-ce
Date: Tue, 21 Jan 2025 16:47:34 +0000
Message-ID: <375587.patch.ac16c51570b9@nixpkgs.nixlore.dev>
In-Reply-To: <375587@nixpkgs.nixlore.dev>
References: <375587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375587/commits/ac16c51570b99aa0e2afc3b076c852caf24fae8e
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mongodb.nix | 71 +++++++++++++++--------------------------
 1 file changed, 26 insertions(+), 45 deletions(-)

diff --git a/nixos/tests/mongodb.nix b/nixos/tests/mongodb.nix
index c1dac415234f..2b4b0fbe6a50 100644
--- a/nixos/tests/mongodb.nix
+++ b/nixos/tests/mongodb.nix
@@ -1,56 +1,37 @@
-# This test start mongodb, runs a query using mongo shell
-{ pkgs, ... }:
+# This test starts mongodb and runs a query using mongo shell
+{ config, lib, ... }:
 let
+  # required for test execution on darwin
+  pkgs = config.node.pkgs;
   testQuery = pkgs.writeScript "nixtest.js" ''
-    db.greetings.insert({ "greeting": "hello" });
+    db.greetings.insertOne({ "greeting": "hello" });
     print(db.greetings.findOne().greeting);
   '';
-
-  runMongoDBTest = pkg: ''
-    node.execute("(rm -rf data || true) && mkdir data")
-    node.execute(
-        "${pkg}/bin/mongod --fork --logpath logs --dbpath data"
-    )
-    node.wait_for_open_port(27017)
-
-    assert "hello" in node.succeed(
-        "${pkg}/bin/mongo ${testQuery}"
-    )
-
-    node.execute(
-        "${pkg}/bin/mongod --shutdown --dbpath data"
-    )
-    node.wait_for_closed_port(27017)
-  '';
-
+  mongoshExe = lib.getExe pkgs.mongosh;
 in
 {
   name = "mongodb";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [
-      bluescreen303
-      offline
-      phile314
-    ];
-  };
+  meta.maintainers = with pkgs.lib.maintainers; [
+    bluescreen303
+    offline
+    phile314
+    niklaskorz
+  ];
 
-  nodes = {
-    node =
-      { ... }:
-      {
-        environment.systemPackages = with pkgs; [
-          # remember to update mongodb.passthru.tests if you change this
-          mongodb-7_0
-        ];
-      };
+  nodes.mongodb = {
+    services.mongodb.enable = true;
   };
 
-  testScript =
-    ''
-      node.start()
-    ''
-    + runMongoDBTest pkgs.mongodb-7_0
-    + ''
-      node.shutdown()
-    '';
+  testScript = ''
+    start_all()
+
+    with subtest("start mongodb"):
+        mongodb.wait_for_unit("mongodb.service")
+        mongodb.wait_for_open_port(27017)
+
+    with subtest("insert and find a document"):
+        result = mongodb.succeed("${mongoshExe} ${testQuery}")
+        print("Test output:", result)
+        assert result.strip() == "hello"
+  '';
 }
