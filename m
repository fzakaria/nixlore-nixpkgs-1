From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python312Packages.flask-session: use redisTestHook, memcachedTestHook
Date: Thu, 21 Nov 2024 12:04:37 +0000
Message-ID: <357879.patch.844905285628@nixpkgs.nixlore.dev>
In-Reply-To: <357879@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879/commits/8449052856285155f38fe7e0b29c53dec8c1f106
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-session/default.nix      | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/flask-session/default.nix b/pkgs/development/python-modules/flask-session/default.nix
index 3439deca8c65..3f73e276b9c5 100644
--- a/pkgs/development/python-modules/flask-session/default.nix
+++ b/pkgs/development/python-modules/flask-session/default.nix
@@ -15,12 +15,13 @@
   # tests
   boto3,
   flask-sqlalchemy,
+  memcachedTestHook,
   pytestCheckHook,
   redis,
+  redisTestHook,
   pymongo,
   pymemcache,
   python-memcached,
-  pkgs,
 }:
 
 buildPythonPackage rec {
@@ -45,24 +46,16 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     flask-sqlalchemy
+    memcachedTestHook
     pytestCheckHook
     redis
+    redisTestHook
     pymongo
     pymemcache
     python-memcached
     boto3
   ];
 
-  preCheck = ''
-    ${lib.getExe' pkgs.redis "redis-server"} &
-    ${lib.getExe pkgs.memcached} &
-  '';
-
-  postCheck = ''
-    kill %%
-    kill %%
-  '';
-
   disabledTests = [
     # unfree
     "test_mongo_default"
