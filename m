From: "clement" <clement.jvdm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pygerber: init at 2.4.2
Date: Tue, 26 Nov 2024 22:24:09 +0000
Message-ID: <359437.patch.a7229e079357@nixpkgs.nixlore.dev>
In-Reply-To: <359437@nixpkgs.nixlore.dev>
References: <359437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359437/commits/a7229e0793572c3ab7d8b47a6ecd0a5ad097b70e
X-GitHub-Login: clemjvdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygerber/default.nix       | 106 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygerber/default.nix

diff --git a/pkgs/development/python-modules/pygerber/default.nix b/pkgs/development/python-modules/pygerber/default.nix
new file mode 100644
index 000000000000..d0c0690bc5b4
--- /dev/null
+++ b/pkgs/development/python-modules/pygerber/default.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  # build-system
+  poetry-core,
+
+  # dependencies
+  numpy,
+  click,
+  pillow,
+  pydantic,
+  pyparsing,
+  typing-extensions,
+
+  # optional dependencies
+  pygls,
+  lsprotocol,
+  drawsvg,
+  pygments,
+  shapely,
+
+  # test
+  filelock,
+  dulwich,
+  tzlocal,
+  pytest-xdist,
+  pytest-cov,
+  pytest-lsp,
+  pytest-asyncio,
+  pytest-mock,
+  pytestCheckHook,
+
+}:
+
+buildPythonPackage rec {
+  pname = "pygerber";
+  version = "2.4.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "Argmaster";
+    repo = "pygerber";
+    tag = "v${version}";
+    hash = "sha256-N+9I59WiWXSXr7RrPzb7GFSqfjrd0q51AzalNFV4xEQ=";
+  };
+
+  build-system = [ poetry-core ];
+  dependencies = [
+    numpy
+    click
+    pillow
+    pydantic
+    pyparsing
+    typing-extensions
+  ];
+
+  passthru.optional-dependencies = {
+    language_server = [
+      pygls
+      lsprotocol
+    ];
+    svg = [ drawsvg ];
+    pygments = [ pygments ];
+    shapely = [ shapely ];
+    all = [
+      pygls
+      lsprotocol
+      drawsvg
+      pygments
+      shapely
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov
+    pytest-xdist
+    pytest-lsp
+    pytest-mock
+    pytestCheckHook
+    tzlocal
+    drawsvg
+    dulwich
+    filelock
+  ];
+
+  disabledTestPaths = [
+    # require network access
+    "test/gerberx3/test_assets.py"
+    "test/gerberx3/test_language_server/tests.py"
+  ];
+
+  pythonImportsCheck = [ "pygerber" ];
+
+  meta = {
+    description = "Implementation of the Gerber X3/X2 format, based on Ucamco's The Gerber Layer Format Specification";
+    homepage = "https://github.com/Argmaster/pygerber";
+    changelog = "https://argmaster.github.io/pygerber/stable/Changelog.html";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ clemjvdm ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5dfba3db4565..a213f0ad897f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10414,6 +10414,8 @@ self: super: with self; {
 
   pygelf = callPackage ../development/python-modules/pygelf { };
 
+  pygerber = callPackage ../development/python-modules/pygerber { };
+
   pygments-style-github = callPackage ../development/python-modules/pygments-style-github { };
 
   pygnmi = callPackage ../development/python-modules/pygnmi { };
