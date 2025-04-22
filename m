From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python313Packages.sentry-sdk_1: drop
Date: Tue, 22 Apr 2025 01:03:20 +0000
Message-ID: <400707.patch.02658aa368b9@nixpkgs.nixlore.dev>
In-Reply-To: <400707@nixpkgs.nixlore.dev>
References: <400707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400707/commits/02658aa368b96d3b4b1387057b315c05ba5ceac1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sentry-sdk/1.nix           | 135 ------------------
 pkgs/top-level/python-packages.nix            |   2 -
 2 files changed, 137 deletions(-)
 delete mode 100644 pkgs/development/python-modules/sentry-sdk/1.nix

diff --git a/pkgs/development/python-modules/sentry-sdk/1.nix b/pkgs/development/python-modules/sentry-sdk/1.nix
deleted file mode 100644
index a5b722ef1816..000000000000
--- a/pkgs/development/python-modules/sentry-sdk/1.nix
+++ /dev/null
@@ -1,135 +0,0 @@
-{
-  lib,
-  stdenv,
-  aiohttp,
-  apache-beam,
-  asttokens,
-  blinker,
-  bottle,
-  buildPythonPackage,
-  celery,
-  certifi,
-  chalice,
-  django,
-  executing,
-  falcon,
-  fetchFromGitHub,
-  flask,
-  gevent,
-  httpx,
-  jsonschema,
-  mock,
-  pure-eval,
-  pyrsistent,
-  pyspark,
-  pysocks,
-  pytest-forked,
-  pytest-localserver,
-  pytest-watch,
-  pytestCheckHook,
-  pythonOlder,
-  quart,
-  rq,
-  sanic,
-  setuptools,
-  sqlalchemy,
-  tornado,
-  urllib3,
-}:
-
-buildPythonPackage rec {
-  pname = "sentry-sdk";
-  version = "1.45.1";
-  pyproject = true;
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "getsentry";
-    repo = "sentry-python";
-    rev = "refs/tags/${version}";
-    hash = "sha256-ZNJsxbQcW5g/bKqN18z+BspKyI34+vkj6vQ9akE1Ook=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    certifi
-    urllib3
-  ];
-
-  optional-dependencies = {
-    aiohttp = [ aiohttp ];
-    beam = [ apache-beam ];
-    bottle = [ bottle ];
-    celery = [ celery ];
-    chalice = [ chalice ];
-    django = [ django ];
-    falcon = [ falcon ];
-    flask = [
-      flask
-      blinker
-    ];
-    httpx = [ httpx ];
-    pyspark = [ pyspark ];
-    pure_eval = [
-      asttokens
-      executing
-      pure-eval
-    ];
-    quart = [
-      quart
-      blinker
-    ];
-    rq = [ rq ];
-    sanic = [ sanic ];
-    sqlalchemy = [ sqlalchemy ];
-    tornado = [ tornado ];
-  };
-
-  nativeCheckInputs = [
-    asttokens
-    executing
-    gevent
-    jsonschema
-    mock
-    pure-eval
-    pyrsistent
-    pysocks
-    pytest-forked
-    pytest-localserver
-    pytest-watch
-    pytestCheckHook
-  ];
-
-  doCheck = pythonOlder "3.13" && !stdenv.hostPlatform.isDarwin;
-
-  disabledTests = [
-    # Issue with the asseration
-    "test_auto_enabling_integrations_catches_import_error"
-    "test_default_release"
-  ];
-
-  disabledTestPaths =
-    [
-      # Various integration tests fail every once in a while when we
-      # upgrade dependencies, so don't bother testing them.
-      "tests/integrations/"
-    ]
-    ++ lib.optionals (stdenv.buildPlatform != "x86_64-linux") [
-      # test crashes on aarch64
-      "tests/test_transport.py"
-    ];
-
-  pythonImportsCheck = [ "sentry_sdk" ];
-
-  meta = with lib; {
-    description = "Python SDK for Sentry.io";
-    homepage = "https://github.com/getsentry/sentry-python";
-    changelog = "https://github.com/getsentry/sentry-python/blob/${version}/CHANGELOG.md";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [
-      fab
-    ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index edd7cda0d495..3e1704457b2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15581,8 +15581,6 @@ self: super: with self; {
 
   sentry-sdk = sentry-sdk_2;
 
-  sentry-sdk_1 = callPackage ../development/python-modules/sentry-sdk/1.nix { };
-
   sentry-sdk_2 = callPackage ../development/python-modules/sentry-sdk/default.nix { };
 
   sepaxml = callPackage ../development/python-modules/sepaxml { };
