From: "CharredLee" <gcc2hq@virginia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] xgi: init at 0.10
Date: Sat, 19 Apr 2025 22:44:00 +0000
Message-ID: <400191.patch.dce7ec736e6a@nixpkgs.nixlore.dev>
In-Reply-To: <400191@nixpkgs.nixlore.dev>
References: <400191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400191/commits/dce7ec736e6a71cd51f9447ca413337b6f67bb7c
X-GitHub-Login: 658060
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xgi/default.nix            | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/xgi/default.nix

diff --git a/pkgs/development/python-modules/xgi/default.nix b/pkgs/development/python-modules/xgi/default.nix
new file mode 100644
index 000000000000..2e99f5a59275
--- /dev/null
+++ b/pkgs/development/python-modules/xgi/default.nix
@@ -0,0 +1,65 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  lib,
+  pytest-xdist,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  wheel,
+  # python packages
+  matplotlib,
+  networkx,
+  numpy,
+  pandas,
+  requests,
+  scipy,
+  seaborn,
+}:
+buildPythonPackage rec {
+  pname = "xgi";
+  version = "0.10";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-0QchgZ1Egcx5/8vSJPGLlN13A0KC+Q3dbAhWVB77Hdk=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    matplotlib
+    networkx
+    numpy
+    pandas
+    requests
+    scipy
+    seaborn
+  ];
+
+  nativeCheckInputs = [
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  # set to false because of the issues with freetype versioning,
+  # propogating from matplotlib. see matplotlib/default.nix.
+  doCheck = false;
+
+  pythonImportsCheck = ["xgi"];
+
+  meta = with lib; {
+    changelog = "https://github.com/xgi-org/xgi/blob/main/CHANGELOG.md#${builtins.replaceStrings ["."] [""] version}";
+    description = "Software for higher-order networks";
+    homepage = "https://xgi.readthedocs.io/";
+    license = with licenses; [bsd3];
+  };
+}
