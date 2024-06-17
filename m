From: "Jules Lefebvre" <jules@julesdecube.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/redis: Add test for state persistance
Date: Mon, 17 Jun 2024 20:23:57 +0000
Message-ID: <320607.patch.933a478e1b7f@nixpkgs.nixlore.dev>
In-Reply-To: <320607@nixpkgs.nixlore.dev>
References: <320607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320607/commits/933a478e1b7f142e98fe63377842d321f70ec3a6
X-GitHub-Login: JulesdeCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modify the redis database test to test the dir redis server option introduce
inside cf07dbe185171d9f8a5c6e5635f55e816c79a24a
---
 nixos/tests/redis.nix | 35 +++++++++++++++++++++++++----------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/redis.nix b/nixos/tests/redis.nix
index 6c84701c9c0a..38289349b6ae 100644
--- a/nixos/tests/redis.nix
+++ b/nixos/tests/redis.nix
@@ -1,9 +1,8 @@
-{
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../../.. { inherit system config; },
-
-  lib ? pkgs.lib,
+{ system ? builtins.currentSystem
+, config ? { }
+, pkgs ? import ../../.. { inherit system config; }
+, lib ? pkgs.lib
+,
 }:
 let
   makeTest = import ./make-test-python.nix;
@@ -13,9 +12,9 @@ let
     inherit (pkgs) redis keydb;
   };
   makeRedisTest =
-    {
-      package,
-      name ? mkTestName package,
+    { package
+    , name ? mkTestName package
+    ,
     }:
     makeTest {
       inherit name;
@@ -34,6 +33,10 @@ let
                 inherit package;
                 servers."".enable = true;
                 servers."test".enable = true;
+                servers."test-state" = {
+                  enable = true;
+                  dir = "/data/redis";
+                };
               };
             };
 
@@ -51,6 +54,7 @@ let
                 [
                   ""
                   "-test"
+                  "-test-state"
                 ]
             );
           };
@@ -62,7 +66,8 @@ let
           inherit (nodes.machine.services) redis;
         in
         ''
-          start_all()
+          machine.start(allow_reboot = True)
+
           machine.wait_for_unit("redis")
           machine.wait_for_unit("redis-test")
 
@@ -71,16 +76,26 @@ let
 
           machine.wait_for_file("${redis.servers."".unixSocket}")
           machine.wait_for_file("${redis.servers."test".unixSocket}")
+          machine.wait_for_file("${redis.servers."test-state".unixSocket}")
 
           # The unix socket is accessible to the redis group
           machine.succeed('su member -c "${pkgs.redis}/bin/redis-cli ping | grep PONG"')
           machine.succeed('su member-test -c "${pkgs.redis}/bin/redis-cli ping | grep PONG"')
+          machine.succeed('su member-test-state -c "${pkgs.redis}/bin/redis-cli ping | grep PONG"')
+
+          machine.succeed('su member-test-state -c "${pkgs.redis}/bin/redis-cli set a 1 | grep OK"')
 
           machine.succeed("${pkgs.redis}/bin/redis-cli ping | grep PONG")
           machine.succeed("${pkgs.redis}/bin/redis-cli -s ${redis.servers."".unixSocket} ping | grep PONG")
           machine.succeed("${pkgs.redis}/bin/redis-cli -s ${
             redis.servers."test".unixSocket
           } ping | grep PONG")
+
+          machine.reboot()
+
+          # Check for persistance
+          machine.wait_for_file("${redis.servers."test-state".unixSocket}")
+          machine.succeed('su member-test-state -c "${pkgs.redis}/bin/redis-cli get a | grep 1"')
         '';
     };
 in
