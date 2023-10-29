From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.mocket: refactor to pytestCheckXfailHook, increase test coverage
Date: Sun, 29 Oct 2023 14:21:57 +0000
Message-ID: <264175.patch.f284a67fafd4@nixpkgs.nixlore.dev>
In-Reply-To: <264175@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175/commits/f284a67fafd4d354ae3c4b67b50ff5e30a95b33e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mocket/default.nix         | 23 +++++--------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
index 49125a286e90..050ab0f77c72 100644
--- a/pkgs/development/python-modules/mocket/default.nix
+++ b/pkgs/development/python-modules/mocket/default.nix
@@ -10,8 +10,9 @@
 , httpx
 , isPy3k
 , pook
+, pytest-asyncio
 , pytest-mock
-, pytestCheckHook
+, pytestCheckXfailHook
 , python-magic
 , pythonOlder
 , redis
@@ -51,8 +52,9 @@ buildPythonPackage rec {
     fastapi
     gevent
     httpx
+    pytest-asyncio
     pytest-mock
-    pytestCheckHook
+    pytestCheckXfailHook
     redis
     requests
     sure
@@ -64,21 +66,8 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Requires a live Redis instance
     "tests/main/test_redis.py"
-  ];
-
-  disabledTests = [
-    # tests that require network access (like DNS lookups)
-    "test_truesendall"
-    "test_truesendall_with_chunk_recording"
-    "test_truesendall_with_gzip_recording"
-    "test_truesendall_with_recording"
-    "test_wrongpath_truesendall"
-    "test_truesendall_with_dump_from_recording"
-    "test_truesendall_with_recording_https"
-    "test_truesendall_after_mocket_session"
-    "test_real_request_session"
-    "test_asyncio_record_replay"
-    "test_gethostbyname"
+    # 100% network tests
+    "tests/main/test_httpretty.py"
   ];
 
   pythonImportsCheck = [
