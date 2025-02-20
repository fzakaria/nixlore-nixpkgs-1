From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.guidance-stitch: init at 0.1.4
Date: Thu, 20 Feb 2025 10:48:46 +0000
Message-ID: <383617.patch.e868b830e5c4@nixpkgs.nixlore.dev>
In-Reply-To: <383617@nixpkgs.nixlore.dev>
References: <383617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383617/commits/e868b830e5c4a8c0785524163879d74db0c4a492
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guidance-stitch/default.nix               | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/guidance-stitch/default.nix

diff --git a/pkgs/development/python-modules/guidance-stitch/default.nix b/pkgs/development/python-modules/guidance-stitch/default.nix
new file mode 100644
index 000000000000..27a0c17bf2dd
--- /dev/null
+++ b/pkgs/development/python-modules/guidance-stitch/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatch-jupyter-builder,
+  hatch-nodejs-version,
+  hatchling,
+  jupyterlab,
+
+  # dependencies
+  ipywidgets,
+
+  # tests
+  nbval,
+  pytest-cov-stub,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "guidance-stitch";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "guidance_stitch";
+    inherit version;
+    hash = "sha256-Wthz02C2AU6hzQ+TTGs+sI73ejwHQRCStZXZts0i1+w=";
+  };
+
+  build-system = [
+    hatch-jupyter-builder
+    hatch-nodejs-version
+    hatchling
+    jupyterlab
+  ];
+
+  dependencies = [
+    ipywidgets
+  ];
+
+  pythonImportsCheck = [ "stitch" ];
+
+  nativeCheckInputs = [
+    nbval
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Guidance language for controlling large language models";
+    homepage = "https://github.com/guidance-ai/guidance/tree/main/packages/python/stitch";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 77c18d889f77..044b6e500932 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5772,6 +5772,8 @@ self: super: with self; {
 
   guidance = callPackage ../development/python-modules/guidance { };
 
+  guidance-stitch = callPackage ../development/python-modules/guidance-stitch { };
+
   guidata = callPackage ../development/python-modules/guidata { };
 
   gumath = callPackage ../development/python-modules/gumath { };
