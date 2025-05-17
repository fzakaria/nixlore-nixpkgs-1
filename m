From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiocache: disable time-sensitive tests on Darwin
Date: Sat, 17 May 2025 20:34:18 +0000
Message-ID: <408123.patch.4a94acefbafb@nixpkgs.nixlore.dev>
In-Reply-To: <408123@nixpkgs.nixlore.dev>
References: <408123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408123/commits/4a94acefbafb0b41530b2fcfc7dca6adb1b2251e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d78e808b417c3774e9318bd7cac367cf99658b6e)
---
 pkgs/development/python-modules/aiocache/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/aiocache/default.nix b/pkgs/development/python-modules/aiocache/default.nix
index 70f75ca6f7b7..1d837754cb93 100644
--- a/pkgs/development/python-modules/aiocache/default.nix
+++ b/pkgs/development/python-modules/aiocache/default.nix
@@ -53,12 +53,19 @@ buildPythonPackage rec {
     "ignore::DeprecationWarning"
     # TypeError: object MagicMock can't be used in 'await' expression
     "--deselect=tests/ut/backends/test_redis.py::TestRedisBackend::test_close"
+    # Tests can time out and leave redis/valkey in an unusable state for later tests
+    "-x"
   ];
 
   disabledTests =
     [
       # Test calls apache benchmark and fails, no usable output
       "test_concurrency_error_rates"
+      # susceptible to timing out / short ttl
+      "test_cached_stampede"
+      "test_locking_dogpile_lease_expiration"
+      "test_set_ttl_handle"
+      "test_set_cancel_previous_ttl_handle"
     ]
     ++ lib.optionals (pythonAtLeast "3.13") [
       # https://github.com/aio-libs/aiocache/issues/863
@@ -68,6 +75,8 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Benchmark and performance tests are not relevant for Nixpkgs
     "tests/performance/"
+    # Full of timing-sensitive tests
+    "tests/ut/backends/test_redis.py"
   ];
 
   __darwinAllowLocalNetworking = true;
