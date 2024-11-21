From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python312Packages.aiocache: use redisTestHook, memcachedTestHook
Date: Thu, 21 Nov 2024 12:04:34 +0000
Message-ID: <357879.patch.13e3deeaed09@nixpkgs.nixlore.dev>
In-Reply-To: <357879@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879/commits/13e3deeaed093472b8d438ecd2f3eef16fc2e2de
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiocache/default.nix        | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/aiocache/default.nix b/pkgs/development/python-modules/aiocache/default.nix
index d1e7c8b53319..82452e6b1a03 100644
--- a/pkgs/development/python-modules/aiocache/default.nix
+++ b/pkgs/development/python-modules/aiocache/default.nix
@@ -5,8 +5,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   marshmallow,
+  memcachedTestHook,
   msgpack,
-  pkgs,
   pytest-asyncio,
   pytest-cov-stub,
   pytest-mock,
@@ -14,6 +14,7 @@
   pythonAtLeast,
   pythonOlder,
   redis,
+  redisTestHook,
   setuptools,
 }:
 
@@ -42,10 +43,12 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     aiohttp
     marshmallow
+    memcachedTestHook
     pytest-asyncio
     pytest-cov-stub
     pytest-mock
     pytestCheckHook
+    redisTestHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   pytestFlagsArray = [
@@ -70,19 +73,6 @@ buildPythonPackage rec {
     "tests/performance/"
   ];
 
-  preCheck = ''
-    ${lib.getBin pkgs.redis}/bin/redis-server &
-    REDIS_PID=$!
-
-    ${lib.getBin pkgs.memcached}/bin/memcached &
-    MEMCACHED_PID=$!
-  '';
-
-  postCheck = ''
-    kill $REDIS_PID
-    kill $MEMCACHED_PID
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "aiocache" ];
