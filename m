From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python313Packages.python-binance: disable failing tests
Date: Sat, 08 Feb 2025 12:35:39 +0000
Message-ID: <380346.patch.3c463d5d94d8@nixpkgs.nixlore.dev>
In-Reply-To: <380346@nixpkgs.nixlore.dev>
References: <380346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380346/commits/3c463d5d94d8df10413a4bb9dfbf5a8b25a689fc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-binance/default.nix | 40 ++++++++++++++-----
 1 file changed, 29 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/python-binance/default.nix b/pkgs/development/python-modules/python-binance/default.nix
index 9d7f575ebd0f..4785b79d2195 100644
--- a/pkgs/development/python-modules/python-binance/default.nix
+++ b/pkgs/development/python-modules/python-binance/default.nix
@@ -1,15 +1,16 @@
 {
   lib,
   aiohttp,
+  aioresponses,
   buildPythonPackage,
   dateparser,
   fetchFromGitHub,
-  fetchpatch,
   pycryptodome,
+  pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
-  requests,
   requests-mock,
+  requests,
   six,
   ujson,
   websockets,
@@ -29,14 +30,6 @@ buildPythonPackage rec {
     hash = "sha256-nsJuHxPXhMBRY4BUDDLj5sHK/GuJA0pBU3RGUDxVm50=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-unable-to-determine-version-error.patch";
-      url = "https://github.com/sammchardy/python-binance/commit/1b9dd4853cafccf6cdacc13bb64a18632a79a6f1.patch";
-      hash = "sha256-6KRHm2cZRcdD6qMdRAwlea4qLZ1/1YFzZAQ7Ph4XMCs=";
-    })
-  ];
-
   propagatedBuildInputs = [
     aiohttp
     dateparser
@@ -48,6 +41,8 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
     pytestCheckHook
     requests-mock
   ];
@@ -55,7 +50,30 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Tests require network access
     "tests/test_api_request.py"
-    "tests/test_historical_klines.py"
+    "tests/test_async_client.py"
+    "tests/test_async_client_futures.py"
+    "tests/test_async_client_margin.py"
+    "tests/test_async_client_options.py"
+    "tests/test_async_client_portfolio.py"
+    "tests/test_async_client_ws_api.py"
+    "tests/test_async_client_ws_futures_requests.py"
+    "tests/test_client.py"
+    "tests/test_client_futures.py"
+    "tests/test_client_gift_card.py"
+    "tests/test_client_margin.py"
+    "tests/test_client_options.py"
+    "tests/test_client_portfolio.py"
+    "tests/test_client_ws_api.py"
+    "tests/test_client_ws_futures_requests.py"
+    "tests/test_depth_cache.py"
+    "tests/test_get_order_book.py"
+    "tests/test_ping.py"
+    "tests/test_reconnecting_websocket.py"
+    "tests/test_socket_manager.py"
+    "tests/test_streams.py"
+    "tests/test_threaded_socket_manager.py"
+    "tests/test_threaded_stream.py"
+    "tests/test_ws_api.py"
   ];
 
   pythonImportsCheck = [ "binance" ];
