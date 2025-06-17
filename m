From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fast-simplification: init at 0.1.11
Date: Tue, 17 Jun 2025 14:13:57 +0000
Message-ID: <417553.patch.e6482dae1b4e@nixpkgs.nixlore.dev>
In-Reply-To: <417553@nixpkgs.nixlore.dev>
References: <417553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417553/commits/e6482dae1b4ec42170409af19ab4762cadd3ff05
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fast-simplification/default.nix           | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/fast-simplification/default.nix

diff --git a/pkgs/development/python-modules/fast-simplification/default.nix b/pkgs/development/python-modules/fast-simplification/default.nix
new file mode 100644
index 000000000000..9b54726c898b
--- /dev/null
+++ b/pkgs/development/python-modules/fast-simplification/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cython,
+  numpy,
+  setuptools,
+  wheel,
+  pytestCheckHook,
+  pyvista,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "fast-simplification";
+  version = "0.1.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pyvista";
+    repo = "fast-simplification";
+    tag = "v${version}";
+    hash = "sha256-3mqcFTNrq1W376ctJJumzeQccaB4cvoTNW8BHEnv5t8=";
+  };
+
+  build-system = [
+    cython
+    numpy
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyvista
+  ];
+
+  disabledTests = [
+    # need network to download data
+    "test_collapses_louis"
+    "test_human"
+  ];
+
+  # make sure import the built version, not the source one
+  preCheck = ''
+    rm -r fast_simplification
+  '';
+
+  pythonImportsCheck = [
+    "fast_simplification"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast Quadratic Mesh Simplification";
+    homepage = "https://github.com/pyvista/fast-simplification";
+    changelog = "https://github.com/pyvista/fast-simplification/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      yzx9
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 256f47de64f7..e15352076ea6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4861,6 +4861,8 @@ self: super: with self; {
 
   fast-histogram = callPackage ../development/python-modules/fast-histogram { };
 
+  fast-simplification = callPackage ../development/python-modules/fast-simplification { };
+
   fastai = callPackage ../development/python-modules/fastai { };
 
   fastapi = callPackage ../development/python-modules/fastapi { };
