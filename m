From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python312Packages.sphobjinv: init at 2.3.1.1
Date: Sun, 02 Jun 2024 14:24:49 +0000
Message-ID: <316678.patch.ff3f01f724f9@nixpkgs.nixlore.dev>
In-Reply-To: <316678@nixpkgs.nixlore.dev>
References: <316678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316678/commits/ff3f01f724f97079c25d8ffa28bbc07f8c783026
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphobjinv/default.nix      | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphobjinv/default.nix

diff --git a/pkgs/development/python-modules/sphobjinv/default.nix b/pkgs/development/python-modules/sphobjinv/default.nix
new file mode 100644
index 000000000000..72d62893eab6
--- /dev/null
+++ b/pkgs/development/python-modules/sphobjinv/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildPythonPackage,
+  attrs,
+  certifi,
+  codecov,
+  coverage,
+  dictdiffer,
+  fetchFromGitHub,
+  jsonschema,
+  md-toc,
+  pytest-check,
+  pytest-cov,
+  pytest-timeout,
+  pytestCheckHook,
+  setuptools,
+  sphinx,
+  sphinx-issues,
+  sphinx-removed-in,
+  sphinx-rtd-theme,
+  sphinxcontrib-programoutput,
+  stdio-mgr,
+}:
+
+buildPythonPackage rec {
+  pname = "sphobjinv";
+  version = "2.3.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bskinn";
+    repo = "sphobjinv";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-gz28WMVTL4mLeGJJdJAkByyeCONMf+VNLPZef7TrFg8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    attrs
+    certifi
+    jsonschema
+  ];
+
+  nativeCheckInputs = [
+    codecov
+    coverage
+    dictdiffer
+    md-toc
+    pytest-check
+    pytest-cov
+    pytest-timeout
+    pytestCheckHook
+    sphinx
+    sphinx-issues
+    sphinx-removed-in
+    sphinx-rtd-theme
+    sphinxcontrib-programoutput
+    stdio-mgr
+  ];
+
+  preCheck = ''
+    export PATH=$out/bin:$PATH
+  '';
+
+  pythonImportsCheck = [ "sphobjinv" ];
+
+  meta = {
+    description = "Toolkit for manipulation and inspection of Sphinx objects.inv files";
+    homepage = "https://github.com/bskinn/sphobjinv";
+    changelog = "https://github.com/bskinn/sphobjinv/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "sphobjinv";
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0142781af454..4d3cf17bddb5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14306,6 +14306,8 @@ self: super: with self; {
 
   sphfile = callPackage ../development/python-modules/sphfile { };
 
+  sphobjinv = callPackage ../development/python-modules/sphobjinv { };
+
   spiderpy = callPackage ../development/python-modules/spiderpy { };
 
   spinners = callPackage ../development/python-modules/spinners { };
