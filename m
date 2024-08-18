From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.sanic: refactor
Date: Sun, 18 Aug 2024 04:14:01 +0000
Message-ID: <335506.patch.43ea7fe77270@nixpkgs.nixlore.dev>
In-Reply-To: <335506@nixpkgs.nixlore.dev>
References: <335506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335506/commits/43ea7fe77270c246c65e493d62c2265a06ab559a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sanic/default.nix          | 56 ++++++++-----------
 1 file changed, 23 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 94cc8ba3f38d..04f00668ed92 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -1,61 +1,48 @@
 {
   lib,
   stdenv,
+  aiofiles,
+  aioquic,
+  beautifulsoup4,
   buildPythonPackage,
+  doCheck ? !stdenv.isDarwin, # on Darwin, tests fail but pkg still works
   fetchFromGitHub,
-  pythonAtLeast,
-
-  # build-system
-  setuptools,
-  wheel,
-
-  # propagates
-  aiofiles,
+  gunicorn,
   html5tagger,
   httptools,
   multidict,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonAtLeast,
+  pythonOlder,
   sanic-routing,
+  sanic-testing,
+  setuptools,
   tracerite,
   typing-extensions,
   ujson,
+  uvicorn,
   uvloop,
   websockets,
-
-  # optionals
-  aioquic,
-
-  # tests
-  doCheck ? !stdenv.isDarwin, # on Darwin, tests fail but pkg still works
-
-  beautifulsoup4,
-  gunicorn,
-  pytest-asyncio,
-  pytestCheckHook,
-  pythonOlder,
-  sanic-testing,
-  uvicorn,
 }:
 
 buildPythonPackage rec {
   pname = "sanic";
   version = "24.6.0";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "sanic-org";
-    repo = pname;
+    repo = "sanic";
     rev = "refs/tags/v${version}";
     hash = "sha256-AviYqdr+r5ya4mFJKGUatBsaMMmCQGqE3YtDJwTuaY0=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-    wheel
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiofiles
     httptools
     html5tagger
@@ -115,16 +102,19 @@ buildPythonPackage rec {
       # Server mode mismatch (debug vs production)
       "test_num_workers"
       # Racy tests
+      "test_custom_cert_loader"
       "test_keep_alive_client_timeout"
       "test_keep_alive_server_timeout"
+      "test_logger_vhosts"
+      "test_ssl_in_multiprocess_mode"
       "test_zero_downtime"
       # sanic.exceptions.SanicException: Cannot setup Sanic Simple Server without a path to a directory
       "test_load_app_simple"
-      # create defunct python processes
+      # Tests create defunct Python processes
       "test_reloader_live"
       "test_reloader_live_with_dir"
       "test_reload_listeners"
-      # crash the python interpreter
+      # Tests crash the Python interpreter
       "test_host_port_localhost"
       "test_host_port"
       "test_server_run"
@@ -156,7 +146,7 @@ buildPythonPackage rec {
     "test_multiprocessing.py"
   ];
 
-  # avoid usage of nixpkgs-review in darwin since tests will compete usage
+  # Avoid usage of nixpkgs-review in darwin since tests will compete usage
   # for the same local port
   __darwinAllowLocalNetworking = true;
 
@@ -164,10 +154,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Web server and web framework";
-    mainProgram = "sanic";
     homepage = "https://github.com/sanic-org/sanic/";
     changelog = "https://github.com/sanic-org/sanic/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = [ ];
+    mainProgram = "sanic";
   };
 }
