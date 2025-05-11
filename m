From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiocache: fixes
Date: Sun, 11 May 2025 03:18:59 +0000
Message-ID: <406045.patch.b802fc2d76e2@nixpkgs.nixlore.dev>
In-Reply-To: <406045@nixpkgs.nixlore.dev>
References: <406045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406045/commits/b802fc2d76e258c82fcba1227d507e6f41eb52ef
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiocache/default.nix       | 19 ++++++++++++-------
 .../ploomber-extension/default.nix            |  4 ++++
 2 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiocache/default.nix b/pkgs/development/python-modules/aiocache/default.nix
index 82452e6b1a03..1dc2c64a611a 100644
--- a/pkgs/development/python-modules/aiocache/default.nix
+++ b/pkgs/development/python-modules/aiocache/default.nix
@@ -12,10 +12,10 @@
   pytest-mock,
   pytestCheckHook,
   pythonAtLeast,
-  pythonOlder,
   redis,
   redisTestHook,
   setuptools,
+  stdenvNoCC,
 }:
 
 buildPythonPackage rec {
@@ -23,8 +23,6 @@ buildPythonPackage rec {
   version = "0.12.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiocache";
@@ -66,6 +64,10 @@ buildPythonPackage rec {
     ++ lib.optionals (pythonAtLeast "3.13") [
       # https://github.com/aio-libs/aiocache/issues/863
       "test_cache_write_doesnt_wait_for_future"
+    ]
+    ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+      # flaky / timing dependent
+      "test_cached_stampede"
     ];
 
   disabledTestPaths = [
@@ -73,15 +75,18 @@ buildPythonPackage rec {
     "tests/performance/"
   ];
 
+  # Disable checks on Darwin due to redisTestHook hanging indefinitely
+  doCheck = stdenvNoCC.hostPlatform.isLinux;
+
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "aiocache" ];
 
-  meta = with lib; {
-    description = "Python API Rate Limit Decorator";
+  meta = {
+    description = "Asyncio cache supporting multiple backends (memory, redis, memcached, etc.)";
     homepage = "https://github.com/aio-libs/aiocache";
     changelog = "https://github.com/aio-libs/aiocache/releases/tag/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
diff --git a/pkgs/development/python-modules/ploomber-extension/default.nix b/pkgs/development/python-modules/ploomber-extension/default.nix
index c19c0267fe41..fa1023f08094 100644
--- a/pkgs/development/python-modules/ploomber-extension/default.nix
+++ b/pkgs/development/python-modules/ploomber-extension/default.nix
@@ -10,6 +10,8 @@
   ploomber-core,
   pytestCheckHook,
   pytest-jupyter,
+  redisTestHook,
+  valkey,
 }:
 
 buildPythonPackage rec {
@@ -38,6 +40,8 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-jupyter
+    redisTestHook
+    valkey
   ];
 
   pythonImportsCheck = [ "ploomber_extension" ];
