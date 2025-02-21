From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sentry-sdk_2: 2.15.0 -> 2.22.0
Date: Fri, 21 Feb 2025 02:51:07 +0000
Message-ID: <383825.patch.778798b8fd38@nixpkgs.nixlore.dev>
In-Reply-To: <383825@nixpkgs.nixlore.dev>
References: <383825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383825/commits/778798b8fd387bc001898a34a8ecee22ae3acb1e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/getsentry/sentry-python/blob/refs/tags/2.22.0/CHANGELOG.md
---
 .../python-modules/sentry-sdk/default.nix     | 36 ++++++++++++-------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index 820a809ac8d4..58b1f6da751a 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -13,31 +13,32 @@
   # optional-dependencies
   aiohttp,
   anthropic,
-  asyncpg,
   apache-beam,
+  asttokens,
+  asyncpg,
+  blinker,
   bottle,
   celery,
   celery-redbeat,
   chalice,
   clickhouse-driver,
   django,
+  executing,
   falcon,
   fastapi,
   flask,
-  blinker,
-  markupsafe,
   grpcio,
-  protobuf,
+  httpcore,
   httpx,
   huey,
   huggingface-hub,
   langchain,
+  litestar,
   loguru,
+  markupsafe,
   openai,
-  tiktoken,
+  protobuf,
   pure-eval,
-  executing,
-  asttokens,
   pymongo,
   pyspark,
   quart,
@@ -45,10 +46,11 @@
   sanic,
   sqlalchemy,
   starlette,
+  tiktoken,
   tornado,
 
   # checks
-  ipdb,
+  brotli,
   jsonschema,
   pip,
   pyrsistent,
@@ -64,14 +66,14 @@
 
 buildPythonPackage rec {
   pname = "sentry-sdk";
-  version = "2.15.0";
+  version = "2.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = "sentry-python";
     tag = version;
-    hash = "sha256-jrApaDZ+R/bMOqOuQZguP9ySt6nKJeJYNpJTNTxq3no=";
+    hash = "sha256-DwjqEhrG16yDUdADBUwF9TMNsoFp4JpOeiIYp9fug9s=";
   };
 
   postPatch = ''
@@ -110,15 +112,19 @@ buildPythonPackage rec {
       grpcio
       protobuf
     ];
+    http2 = [ httpcore ] ++ httpcore.optional-dependencies.http2;
     httpx = [ httpx ];
     huey = [ huey ];
     huggingface-hub = [ huggingface-hub ];
     langchain = [ langchain ];
+    # TODO: launchdarkly
+    litestar = [ litestar ];
     loguru = [ loguru ];
     openai = [
       openai
       tiktoken
     ];
+    # TODO: openfeature
     # TODO: opentelemetry
     # TODO: opentelemetry-experimental
     pure_eval = [
@@ -137,11 +143,13 @@ buildPythonPackage rec {
     sqlalchemy = [ sqlalchemy ];
     starlette = [ starlette ];
     # TODO: starlite
+    # TODO: statsig
     tornado = [ tornado ];
+    # TODO: unleash
   };
 
   nativeCheckInputs = [
-    ipdb
+    brotli
     pyrsistent
     responses
     pysocks
@@ -155,7 +163,7 @@ buildPythonPackage rec {
     pytest-xdist
     pytest-watch
     pytestCheckHook
-  ];
+  ] ++ optional-dependencies.http2;
 
   __darwinAllowLocalNetworking = true;
 
@@ -191,6 +199,10 @@ buildPythonPackage rec {
     # timing sensitive
     "test_profile_captured"
     "test_continuous_profiler_manual_start_and_stop"
+    # assert ('socks' in "<class 'httpcore.connectionpool'>") == True
+    "test_socks_proxy"
+    # requires socksio to mock, but that crashes pytest-forked
+    "test_http_timeout"
   ];
 
   pythonImportsCheck = [ "sentry_sdk" ];
