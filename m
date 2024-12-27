From: "Tim Schubert" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.jsonpath-python: init at 1.0.6
Date: Fri, 27 Dec 2024 10:32:42 +0000
Message-ID: <368517.patch.ae1430edcace@nixpkgs.nixlore.dev>
In-Reply-To: <368517@nixpkgs.nixlore.dev>
References: <368517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368517/commits/ae1430edcace78833f8c3d4915bfa0d48182b53e
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jsonpath-python/default.nix               | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/jsonpath-python/default.nix

diff --git a/pkgs/development/python-modules/jsonpath-python/default.nix b/pkgs/development/python-modules/jsonpath-python/default.nix
new file mode 100644
index 000000000000..ac8dc699f845
--- /dev/null
+++ b/pkgs/development/python-modules/jsonpath-python/default.nix
@@ -0,0 +1,27 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  pytestCheckHook,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "jsonpath-python";
+  version = "1.0.6";
+  pyproject = true;
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-3Vvkpy2KKZXD9YPPgr880alUTP2r8tIllbZ6/wc0lmY=";
+  };
+  build-system = [ setuptools ];
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "jsonpath" ];
+  pytestFlagsArray = [ "test/test*.py" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/sean2077/jsonpath-python";
+    description = "A more powerful JSONPath implementations in modern python.";
+    maintainers = with maintainers; [ dadada ];
+    license = with licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78a8674d3e1d..36ec58f3f884 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6719,6 +6719,8 @@ self: super: with self; {
 
   jsonpath-ng = callPackage ../development/python-modules/jsonpath-ng { };
 
+  jsonpath-python = callPackage ../development/python-modules/jsonpath-python { };
+
   jsonpickle = callPackage ../development/python-modules/jsonpickle { };
 
   jsonpointer = callPackage ../development/python-modules/jsonpointer { };
