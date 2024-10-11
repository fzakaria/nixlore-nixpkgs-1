From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-jsonrpc-server: refactor
Date: Fri, 11 Oct 2024 22:14:35 +0000
Message-ID: <348005.patch.9393653b3054@nixpkgs.nixlore.dev>
In-Reply-To: <348005@nixpkgs.nixlore.dev>
References: <348005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348005/commits/9393653b30543198a96e9daa1e7317252fead8ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-jsonrpc-server/default.nix         | 42 +++++++++++--------
 1 file changed, 25 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/python-jsonrpc-server/default.nix b/pkgs/development/python-modules/python-jsonrpc-server/default.nix
index dd82fbca2cb4..729d98a9e0ce 100644
--- a/pkgs/development/python-modules/python-jsonrpc-server/default.nix
+++ b/pkgs/development/python-modules/python-jsonrpc-server/default.nix
@@ -2,46 +2,54 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
   mock,
-  pytest-cov,
-  coverage,
-  future,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
   ujson,
+  versioneer,
 }:
 
 buildPythonPackage rec {
   pname = "python-jsonrpc-server";
   version = "0.4.0";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "palantir";
     repo = "python-jsonrpc-server";
-    rev = version;
-    sha256 = "0pcf50qvcxqnz3db58whqd8z89cdph19pfs1whgfm0zmwbwk0lw6";
+    rev = "refs/tags/${version}";
+    hash = "sha256-hlMw+eL1g+oe5EG7mwK8jSX0UcOQo7La+BZ3tjEojl0=";
   };
 
   postPatch = ''
-    sed -i "s/version=versioneer.get_version(),/version=\"$version\",/g" setup.py
+    # Remove vendorized versioneer.py
+    rm versioneer.py
   '';
 
+  build-system = [
+    setuptools
+    versioneer
+  ];
+
+  dependencies = [ ujson ];
+
   nativeCheckInputs = [
-    pytestCheckHook
     mock
-    pytest-cov
-    coverage
+    pytest-cov-stub
+    pytestCheckHook
   ];
 
-  propagatedBuildInputs = [
-    future
-    ujson
-  ];
+  pythonImportsCheck = [ "pyls_jsonrpc" ];
 
   meta = with lib; {
+    description = "Module for erver implementation of the JSON RPC 2.0 protocol";
     homepage = "https://github.com/palantir/python-jsonrpc-server";
-    description = "Python 2 and 3 asynchronous JSON RPC server";
+    changelog = "https://github.com/palantir/python-jsonrpc-server/releases/tag/${version}";
     license = licenses.mit;
-    maintainers = [ maintainers.mic92 ];
+    maintainers = with maintainers; [ mic92 ];
   };
 }
