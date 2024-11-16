From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.cement: 3.0.10 -> 3.0.12
Date: Sat, 16 Nov 2024 11:02:07 +0000
Message-ID: <356440.patch.e1eb67dc9312@nixpkgs.nixlore.dev>
In-Reply-To: <356440@nixpkgs.nixlore.dev>
References: <356440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356440/commits/e1eb67dc93120577a80d2bab0fbebe885cb9b140
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: datafolklabs/cement@refs/tags/3.0.10...3.0.12

Changelog: https://github.com/datafolklabs/cement/blob/3.0.12/CHANGELOG.md
---
 .../python-modules/cement/default.nix         | 71 ++++++++++++++++---
 1 file changed, 60 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/cement/default.nix b/pkgs/development/python-modules/cement/default.nix
index a3a131c8b8af..c16e9490b42e 100644
--- a/pkgs/development/python-modules/cement/default.nix
+++ b/pkgs/development/python-modules/cement/default.nix
@@ -1,33 +1,82 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  colorlog,
+  fetchFromGitHub,
+  jinja2,
+  mock,
+  pdm-backend,
+  pylibmc,
+  pystache,
+  pytest-cov-stub,
+  pytestCheckHook,
   pythonOlder,
+  pyyaml,
+  redis,
+  requests,
+  tabulate,
+  watchdog,
 }:
 
 buildPythonPackage rec {
   pname = "cement";
-  version = "3.0.10";
-  format = "setuptools";
+  version = "3.0.12";
+  pyproject = true;
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-c9EBXr+bjfE+a8mH7fDUvj8ci0Q4kh7qjWbLtVBK7hU=";
+  src = fetchFromGitHub {
+    owner = "datafolklabs";
+    repo = "cement";
+    rev = "refs/tags/${version}";
+    hash = "sha256-weBqmNEjeSh5YQfHK48VVFW3UbZQmV4MiIQ3UPQKTTI=";
   };
 
-  # Disable test tests since they depend on a memcached server running on
-  # 127.0.0.1:11211.
-  doCheck = false;
+  build-system = [ pdm-backend ];
+
+  optional-dependencies = {
+    colorlog = [ colorlog ];
+    jinja2 = [ jinja2 ];
+    mustache = [ pystache ];
+    generate = [ pyyaml ];
+    redis = [ redis ];
+    memcached = [ pylibmc ];
+    tabulate = [ tabulate ];
+    watchdog = [ watchdog ];
+    yaml = [ pyyaml ];
+    cli = [
+      jinja2
+      pyyaml
+    ];
+  };
+
+  nativeCheckInputs = [
+    mock
+    pytest-cov-stub
+    pytestCheckHook
+    requests
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "cement" ];
 
+  disabledTests = [
+    # Test only works with the source from PyPI
+    "test_get_version"
+  ];
+
+  disabledTestPaths = [
+    # Tests require network access
+    "tests/ext/test_ext_memcached.py"
+    "tests/ext/test_ext_redis.py"
+    "tests/ext/test_ext_smtp.py"
+  ];
+
   meta = with lib; {
     description = "CLI Application Framework for Python";
-    mainProgram = "cement";
     homepage = "https://builtoncement.com/";
+    changelog = "https://github.com/datafolklabs/cement/blob/${version}/CHANGELOG.md";
     license = licenses.bsd3;
     maintainers = with maintainers; [ eqyiel ];
+    mainProgram = "cement";
   };
 }
