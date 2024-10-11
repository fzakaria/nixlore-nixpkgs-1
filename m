From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sphinx-click: init at 6.0.0
Date: Fri, 11 Oct 2024 16:49:59 +0000
Message-ID: <347956.patch.57e033c7d1eb@nixpkgs.nixlore.dev>
In-Reply-To: <347956@nixpkgs.nixlore.dev>
References: <347956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347956/commits/57e033c7d1eb9d39f914814aa23f57296f610ce1
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-click/default.nix   | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-click/default.nix

diff --git a/pkgs/development/python-modules/sphinx-click/default.nix b/pkgs/development/python-modules/sphinx-click/default.nix
new file mode 100644
index 000000000000..81ac35a5131c
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-click/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  sphinxHook,
+  # Build system
+  pbr,
+  setuptools,
+  # Dependencies
+  click,
+  docutils,
+  sphinx,
+  # Checks
+  pytestCheckHook,
+  defusedxml,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-click";
+  version = "6.0.0";
+  pyproject = true;
+
+  build-system = [
+    pbr
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    sphinxHook
+  ];
+
+  dependencies = [
+    click
+    docutils
+    sphinx
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    defusedxml
+  ];
+
+  pythonImportsCheck = [
+    "sphinx_click"
+  ];
+
+  src = fetchPypi {
+    inherit version;
+    pname = "sphinx_click";
+    hash = "sha256-9dZkMh3AxmIv8Bnx4chOWM4M7P3etRDgBM9gwqOrRls=";
+  };
+
+  meta = {
+    description = "Sphinx extension that automatically documents click applications";
+    homepage = "https://github.com/click-contrib/sphinx-click";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ antonmosich ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c0fe5e270bd..49664f84e234 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14909,6 +14909,8 @@ self: super: with self; {
 
   sphinx-book-theme = callPackage ../development/python-modules/sphinx-book-theme { };
 
+  sphinx-click = callPackage ../development/python-modules/sphinx-click { };
+
   sphinx-codeautolink = callPackage ../development/python-modules/sphinx-codeautolink { };
 
   sphinx-comments = callPackage ../development/python-modules/sphinx-comments { };
