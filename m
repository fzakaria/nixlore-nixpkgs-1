From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.yourdfpy: init at 0.0.58
Date: Tue, 01 Jul 2025 16:16:52 +0000
Message-ID: <421548.patch.ce831d3f9368@nixpkgs.nixlore.dev>
In-Reply-To: <421548@nixpkgs.nixlore.dev>
References: <421548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421548/commits/ce831d3f936811870e09bb0cc824fae31d31bdda
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 .../python-modules/yourdfpy/default.nix       | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/yourdfpy/default.nix

diff --git a/pkgs/development/python-modules/yourdfpy/default.nix b/pkgs/development/python-modules/yourdfpy/default.nix
new file mode 100644
index 000000000000..5647a170f037
--- /dev/null
+++ b/pkgs/development/python-modules/yourdfpy/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  lxml,
+  trimesh,
+  numpy,
+  six,
+
+  # nativeCheckInputs
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "yourdfpy";
+  version = "0.0.58";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "clemense";
+    repo = "yourdfpy";
+    tag = "v${version}";
+    hash = "sha256-Wi4QcgTOf/1nXWssFtlyRxql8Jg1nNKjEGkWuP+w73g=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    lxml
+    trimesh
+    numpy
+    six
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [
+    "yourdfpy"
+  ];
+
+  meta = {
+    description = "Python parser for URDFs";
+    homepage = "https://github.com/clemense/yourdfpy/";
+    changelog = "https://github.com/clemense/yourdfpy/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+    mainProgram = "yourdfpy";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e159aab5557c..6c570afcab40 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19976,6 +19976,8 @@ self: super: with self; {
 
   youless-api = callPackage ../development/python-modules/youless-api { };
 
+  yourdfpy = callPackage ../development/python-modules/yourdfpy { };
+
   youseedee = callPackage ../development/python-modules/youseedee { };
 
   youtokentome = callPackage ../development/python-modules/youtokentome { };
