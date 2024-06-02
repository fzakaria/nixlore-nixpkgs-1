From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python312Packages.sphinx-removed-in: init at 0.2.2
Date: Sun, 02 Jun 2024 14:24:48 +0000
Message-ID: <316678.patch.954d2603cdab@nixpkgs.nixlore.dev>
In-Reply-To: <316678@nixpkgs.nixlore.dev>
References: <316678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316678/commits/954d2603cdab588cedcddea9ef303f9271b5a4d0
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-removed-in/default.nix             | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-removed-in/default.nix

diff --git a/pkgs/development/python-modules/sphinx-removed-in/default.nix b/pkgs/development/python-modules/sphinx-removed-in/default.nix
new file mode 100644
index 000000000000..58d6e952ffd4
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-removed-in/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  sphinx,
+  defusedxml,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-removed-in";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MrSenko";
+    repo = "sphinx-removed-in";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ygcKDWf7DDoOjTEio633/9O8RdKZo9CkU3yJPKWsVu8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    sphinx
+    defusedxml
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "sphinx_removed_in" ];
+
+  meta = {
+    description = "versionremoved and removed-in directives for Sphinx";
+    homepage = "https://github.com/MrSenko/sphinx-removed-in";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1da0f3d9e2a6..0142781af454 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14450,6 +14450,8 @@ self: super: with self; {
 
   sphinx-mdinclude = callPackage ../development/python-modules/sphinx-mdinclude { };
 
+  sphinx-removed-in = callPackage ../development/python-modules/sphinx-removed-in { };
+
   sphinx-rtd-dark-mode = callPackage ../development/python-modules/sphinx-rtd-dark-mode { };
 
   sphinx-rtd-theme = callPackage ../development/python-modules/sphinx-rtd-theme { };
