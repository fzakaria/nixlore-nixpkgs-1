From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python312Packages.fakeredis: use redisTestHook
Date: Thu, 21 Nov 2024 12:04:36 +0000
Message-ID: <357879.patch.9eded4952e0a@nixpkgs.nixlore.dev>
In-Reply-To: <357879@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879/commits/9eded4952e0a0724ff703dff5a9b33cb454232de
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fakeredis/default.nix | 10 +++-------
 pkgs/top-level/python-packages.nix                    |  4 +---
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
index 0b03acd92b1f..f7b9345b4edf 100644
--- a/pkgs/development/python-modules/fakeredis/default.nix
+++ b/pkgs/development/python-modules/fakeredis/default.nix
@@ -12,7 +12,7 @@
   pytestCheckHook,
   pythonOlder,
   redis,
-  redis-server,
+  redisTestHook,
   sortedcontainers,
 }:
 
@@ -50,6 +50,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-mock
     pytestCheckHook
+    redisTestHook
   ];
 
   pythonImportsCheck = [ "fakeredis" ];
@@ -57,12 +58,7 @@ buildPythonPackage rec {
   pytestFlagsArray = [ "-m 'not slow'" ];
 
   preCheck = ''
-    ${lib.getExe' redis-server "redis-server"} --port 6390 &
-    REDIS_PID=$!
-  '';
-
-  postCheck = ''
-    kill $REDIS_PID
+    redisTestPort=6390
   '';
 
   meta = with lib; {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1d045dac0f07..5bfe1284b9c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4543,9 +4543,7 @@ self: super: with self; {
 
   faker = callPackage ../development/python-modules/faker { };
 
-  fakeredis = callPackage ../development/python-modules/fakeredis {
-    redis-server = pkgs.redis;
-  };
+  fakeredis = callPackage ../development/python-modules/fakeredis { };
 
   falcon = callPackage ../development/python-modules/falcon { };
 
