From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.treescope: init at 0.1.5
Date: Thu, 19 Sep 2024 06:36:58 +0000
Message-ID: <342970.patch.3fc5f627496b@nixpkgs.nixlore.dev>
In-Reply-To: <342970@nixpkgs.nixlore.dev>
References: <342970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342970/commits/3fc5f627496b21c1cc4dac34a676337962fef4bd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/treescope/default.nix      | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/treescope/default.nix

diff --git a/pkgs/development/python-modules/treescope/default.nix b/pkgs/development/python-modules/treescope/default.nix
new file mode 100644
index 000000000000..c27e95cdff38
--- /dev/null
+++ b/pkgs/development/python-modules/treescope/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  flit-core,
+
+  # dependencies
+  numpy,
+
+  # optional-dependencies
+  ipython,
+  jax,
+  palettable,
+
+  # tests
+  absl-py,
+  jaxlib,
+  pytestCheckHook,
+  torch,
+}:
+
+buildPythonPackage rec {
+  pname = "treescope";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "google-deepmind";
+    repo = "treescope";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-+Hm60O9tEXIiE0av1O0BsOdMln4e1s7ijb3WNiQ74jE=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [ numpy ];
+
+  optional-dependencies = {
+    notebook = [
+      ipython
+      jax
+      palettable
+    ];
+  };
+
+  pythonImportsCheck = [ "treescope" ];
+
+  nativeCheckInputs = [
+    absl-py
+    jax
+    jaxlib
+    pytestCheckHook
+    torch
+  ];
+
+  meta = {
+    description = "An interactive HTML pretty-printer for machine learning research in IPython notebooks";
+    homepage = "https://github.com/google-deepmind/treescope";
+    changelog = "https://github.com/google-deepmind/treescope/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c4b0027a301..e743b3dc785a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15773,6 +15773,8 @@ self: super: with self; {
 
   treeo = callPackage ../development/python-modules/treeo { };
 
+  treescope = callPackage ../development/python-modules/treescope { };
+
   treex = callPackage ../development/python-modules/treex { };
 
   treq = callPackage ../development/python-modules/treq { };
