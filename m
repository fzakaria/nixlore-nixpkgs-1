From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.mpire: init at 2.10.2
Date: Wed, 05 Feb 2025 14:32:09 +0000
Message-ID: <379628.patch.6d2b6cc7124e@nixpkgs.nixlore.dev>
In-Reply-To: <379628@nixpkgs.nixlore.dev>
References: <379628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379628/commits/6d2b6cc7124e5cc72539362a5886e434067797ab
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../python-modules/mpire/default.nix          | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/mpire/default.nix

diff --git a/pkgs/development/python-modules/mpire/default.nix b/pkgs/development/python-modules/mpire/default.nix
new file mode 100644
index 000000000000..d54eda65ea78
--- /dev/null
+++ b/pkgs/development/python-modules/mpire/default.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  importlib-resources,
+  pygments,
+  tqdm,
+  flask,
+  multiprocess,
+  docutils,
+  sphinx,
+  sphinx-autodoc-typehints,
+  sphinx-rtd-theme,
+  sphinx-versions,
+  sphinxcontrib-images,
+  ipywidgets,
+  numpy,
+  rich,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mpire";
+  version = "2.10.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sybrenjansen";
+    repo = "mpire";
+    tag = "v${version}";
+    hash = "sha256-6O+k8gSMCu4zhj7KzbsC5UUCU/TG/g3dYsGVuvcy25E=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    importlib-resources
+    pygments
+    tqdm
+  ];
+
+  optional-dependencies = {
+    dashboard = [
+      flask
+    ];
+    dill = [
+      multiprocess
+    ];
+    docs = [
+      docutils
+      sphinx
+      sphinx-autodoc-typehints
+      sphinx-rtd-theme
+      sphinx-versions
+      sphinxcontrib-images
+    ];
+    testing = [
+      ipywidgets
+      multiprocess
+      numpy
+      rich
+    ];
+  };
+
+  pythonImportsCheck = [
+    "mpire"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.testing;
+
+  pytestFlagsArray = [ "tests" ];
+
+  meta = {
+    description = "A Python package for easy multiprocessing, but faster than multiprocessing";
+    homepage = "https://pypi.org/project/mpire/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ booxter ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bd8d8db6fbad..b7905858c8e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8556,6 +8556,8 @@ self: super: with self; {
 
   mpi4py = callPackage ../development/python-modules/mpi4py { };
 
+  mpire = callPackage ../development/python-modules/mpire { };
+
   mpldatacursor = callPackage ../development/python-modules/mpldatacursor { };
 
   mplcursors = callPackage ../development/python-modules/mplcursors { };
