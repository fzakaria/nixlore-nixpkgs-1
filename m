From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python312Packages.mocket: use redisTestHook
Date: Thu, 21 Nov 2024 12:04:38 +0000
Message-ID: <357879.patch.7fb0f8c5485a@nixpkgs.nixlore.dev>
In-Reply-To: <357879@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879/commits/7fb0f8c5485a6020466014bc64d7f46773e6f77e
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mocket/default.nix            | 16 ++--------------
 pkgs/top-level/python-packages.nix               |  4 +---
 2 files changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
index c4d163588398..4eb8f2ab379b 100644
--- a/pkgs/development/python-modules/mocket/default.nix
+++ b/pkgs/development/python-modules/mocket/default.nix
@@ -2,8 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
-  stdenv,
 
   # build-system
   hatchling,
@@ -29,7 +27,7 @@
   pytest-cov-stub,
   pytestCheckHook,
   redis,
-  redis-server,
+  redisTestHook,
   requests,
   sure,
 
@@ -70,19 +68,11 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytestCheckHook
     redis
+    redisTestHook
     requests
     sure
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
-    ${redis-server}/bin/redis-server &
-    REDIS_PID=$!
-  '';
-
-  postCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
-    kill $REDIS_PID
-  '';
-
   # Skip http tests, they require network access
   env.SKIP_TRUE_HTTP = true;
 
@@ -98,8 +88,6 @@ buildPythonPackage rec {
     "test_no_dangling_fds"
   ];
 
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [ "tests/test_redis.py" ];
-
   pythonImportsCheck = [ "mocket" ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5bfe1284b9c0..88d330fa8dac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8561,9 +8561,7 @@ self: super: with self; {
 
   mobly = callPackage ../development/python-modules/mobly { };
 
-  mocket = callPackage ../development/python-modules/mocket {
-    redis-server = pkgs.redis;
-  };
+  mocket = callPackage ../development/python-modules/mocket { };
 
   mock = callPackage ../development/python-modules/mock { };
 
