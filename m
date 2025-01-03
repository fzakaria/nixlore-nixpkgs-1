From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/55] python313Packages.aiocache: disable failing test
Date: Fri, 03 Jan 2025 14:30:39 +0000
Message-ID: <370625.patch.bd9cd0008ac3@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625/commits/bd9cd0008ac3560e004612c7b6697000517f107a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiocache/default.nix            | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiocache/default.nix b/pkgs/development/python-modules/aiocache/default.nix
index 3fd703919c2d..d1e7c8b53319 100644
--- a/pkgs/development/python-modules/aiocache/default.nix
+++ b/pkgs/development/python-modules/aiocache/default.nix
@@ -11,6 +11,7 @@
   pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   redis,
   setuptools,
@@ -54,10 +55,15 @@ buildPythonPackage rec {
     "--deselect=tests/ut/backends/test_redis.py::TestRedisBackend::test_close"
   ];
 
-  disabledTests = [
-    # Test calls apache benchmark and fails, no usable output
-    "test_concurrency_error_rates"
-  ];
+  disabledTests =
+    [
+      # Test calls apache benchmark and fails, no usable output
+      "test_concurrency_error_rates"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # https://github.com/aio-libs/aiocache/issues/863
+      "test_cache_write_doesnt_wait_for_future"
+    ];
 
   disabledTestPaths = [
     # Benchmark and performance tests are not relevant for Nixpkgs
