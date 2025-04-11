From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/mongodb: support replica set at auth-setup time
Date: Fri, 11 Apr 2025 09:39:30 +0000
Message-ID: <397900.patch.89bc9389ee2f@nixpkgs.nixlore.dev>
In-Reply-To: <397900@nixpkgs.nixlore.dev>
References: <397900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397900/commits/89bc9389ee2fc4e2844faa78b5dd187deedffd6e
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this takes care of two issues.

if enableAuth is true and the replSetName is defined, both need to be
removed for the auth setup to succeed.

the root user needs the root role on the admin db to configure the
replica set.

the test is adapted to verify that replica set initialization works,as
well as authentication which is a prer-equesite.
---
 nixos/modules/services/databases/mongodb.nix |  4 ++-
 nixos/tests/mongodb.nix                      | 34 +++++++++++++++++---
 2 files changed, 33 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
index 129b679d73f8..167647201627 100644
--- a/nixos/modules/services/databases/mongodb.nix
+++ b/nixos/modules/services/databases/mongodb.nix
@@ -158,6 +158,7 @@ in
           cfg_ = cfg // {
             enableAuth = false;
             bind_ip = "127.0.0.1";
+            replSetName = "";
           };
         in
         ''
@@ -185,6 +186,7 @@ in
                 user: "root",
                 pwd: "$initialRootPassword",
                 roles: [
+                  { role: "root", db: "admin" },
                   { role: "userAdminAnyDatabase", db: "admin" },
                   { role: "dbAdminAnyDatabase", db: "admin" },
                   { role: "readWriteAnyDatabase", db: "admin" }
@@ -200,7 +202,7 @@ in
         if test -e "${cfg.dbpath}/.first_startup"; then
           ${lib.optionalString (cfg.initialScript != null) ''
             initialRootPassword=$(<${cfg.initialRootPasswordFile})
-            ${mongoshExe} ${lib.optionalString (cfg.enableAuth) "-u root -p $initialRootPassword"} admin "${cfg.initialScript}"
+            ${mongoshExe} ${lib.optionalString cfg.enableAuth "-u root -p $initialRootPassword"} admin "${cfg.initialScript}"
           ''}
           rm -f "${cfg.dbpath}/.first_startup"
         fi
diff --git a/nixos/tests/mongodb.nix b/nixos/tests/mongodb.nix
index 2b4b0fbe6a50..684a3d466cc6 100644
--- a/nixos/tests/mongodb.nix
+++ b/nixos/tests/mongodb.nix
@@ -8,6 +8,7 @@ let
     print(db.greetings.findOne().greeting);
   '';
   mongoshExe = lib.getExe pkgs.mongosh;
+  rootPw = "notagoodpw";
 in
 {
   name = "mongodb";
@@ -18,9 +19,33 @@ in
     niklaskorz
   ];
 
-  nodes.mongodb = {
-    services.mongodb.enable = true;
-  };
+  nodes.mongodb =
+    { config, ... }:
+    let
+      mongodKeyFileEtcPath = "mongod.keyFile";
+    in
+    {
+      environment.etc."${mongodKeyFileEtcPath}" = {
+        source = pkgs.runCommand "keyfile" { } ''
+          ${lib.getExe pkgs.openssl} rand -base64 756 > $out
+        '';
+        mode = "0400";
+        user = config.services.mongodb.user;
+      };
+
+      services.mongodb = {
+        enable = true;
+        enableAuth = true;
+        replSetName = "rs0";
+        initialRootPasswordFile = builtins.toFile "pw" rootPw;
+        extraConfig = ''
+          security.keyFile: /etc/${mongodKeyFileEtcPath}
+        '';
+        initialScript = builtins.toFile "initial.js" ''
+          rs.initiate()
+        '';
+      };
+    };
 
   testScript = ''
     start_all()
@@ -30,8 +55,9 @@ in
         mongodb.wait_for_open_port(27017)
 
     with subtest("insert and find a document"):
-        result = mongodb.succeed("${mongoshExe} ${testQuery}")
+        result = mongodb.succeed("${mongoshExe} -u root -p ${rootPw} ${testQuery}")
         print("Test output:", result)
         assert result.strip() == "hello"
   '';
+
 }
