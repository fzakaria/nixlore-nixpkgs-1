From: "Connor Baker" <connorbaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.valkey: disable failing tests on Darwin
Date: Tue, 24 Jun 2025 23:27:30 +0000
Message-ID: <419715.patch.97151eb1f007@nixpkgs.nixlore.dev>
In-Reply-To: <419715@nixpkgs.nixlore.dev>
References: <419715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419715/commits/97151eb1f0072e41d823474be07372156dc71ca4
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <connorbaker01@gmail.com>
---
 .../python-modules/valkey/default.nix         | 29 ++++++++++++++-----
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/valkey/default.nix b/pkgs/development/python-modules/valkey/default.nix
index 3f56124ed71d..7797304e220a 100644
--- a/pkgs/development/python-modules/valkey/default.nix
+++ b/pkgs/development/python-modules/valkey/default.nix
@@ -23,6 +23,7 @@
   pytest-asyncio,
   pytest-timeout,
   redisTestHook,
+  stdenv,
   ujson,
   uvloop,
 }:
@@ -78,13 +79,27 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [ "-m 'not onlycluster and not ssl'" ];
 
-  disabledTests = [
-    # valkey.sentinel.MasterNotFoundError: No master found for 'valkey-py-test'
-    "test_get_from_cache"
-    "test_cache_decode_response"
-    # Expects another valkey instance on port 6380 *shrug*
-    "test_psync"
-  ];
+  disabledTests =
+    [
+      # valkey.sentinel.MasterNotFoundError: No master found for 'valkey-py-test'
+      "test_get_from_cache"
+      "test_cache_decode_response"
+      # Expects another valkey instance on port 6380 *shrug*
+      "test_psync"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # OSError: AF_UNIX path too long
+      "test_uds_connect"
+      # Connection refused
+      "test_network_connection_failure"
+      # The following belong to TestMultiprocessing and throw AttributeErrors because they can't get local objects off
+      # the TestMultiprocessing object.
+      "test_close_connection_in_child"
+      "test_close_connection_in_parent"
+      "test_pool"
+      "test_close_pool_in_main"
+      "test_valkey_client"
+    ];
 
   meta = with lib; {
     description = "Python client for Redis key-value store";
