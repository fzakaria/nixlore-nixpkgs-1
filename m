From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.fast-array-utils: init at 1.2.1
Date: Fri, 27 Jun 2025 17:07:32 +0000
Message-ID: <420580.patch.6c71eef5ff15@nixpkgs.nixlore.dev>
In-Reply-To: <420580@nixpkgs.nixlore.dev>
References: <420580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420580/commits/6c71eef5ff15ed8f2bea48b707808ba43e320fb6
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fast-array-utils/default.nix              | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/fast-array-utils/default.nix

diff --git a/pkgs/development/python-modules/fast-array-utils/default.nix b/pkgs/development/python-modules/fast-array-utils/default.nix
new file mode 100644
index 000000000000..fb541592bcdc
--- /dev/null
+++ b/pkgs/development/python-modules/fast-array-utils/default.nix
@@ -0,0 +1,70 @@
+{
+  buildPythonPackage,
+  dask,
+  fetchFromGitHub,
+  hatch-docstring-description,
+  hatch-fancy-pypi-readme,
+  hatch-min-requirements,
+  hatch-vcs,
+  hatchling,
+  lib,
+  numba,
+  numpy,
+  pytest-codspeed,
+  pytest-doctestplus,
+  pytestCheckHook,
+  scipy,
+}:
+
+buildPythonPackage rec {
+  pname = "fast-array-utils";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "scverse";
+    repo = "fast-array-utils";
+    tag = "v${version}";
+    hash = "sha256-SQaumXgjFn2+/MqllEs0zRnl2t7m2JZyOd+39vZPU2U=";
+  };
+
+  # hatch-min-requirements tries to talk to PyPI by default. See https://github.com/tlambert03/hatch-min-requirements?tab=readme-ov-file#environment-variables.
+  env.MIN_REQS_OFFLINE = "1";
+
+  build-system = [
+    hatch-docstring-description
+    hatch-fancy-pypi-readme
+    hatch-min-requirements
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    dask
+    numba
+    pytest-codspeed
+    pytest-doctestplus
+    pytestCheckHook
+    scipy
+  ];
+
+  pythonImportsCheck = [
+    "fast_array_utils.conv"
+    "fast_array_utils.types"
+    "fast_array_utils.typing"
+    "fast_array_utils"
+  ];
+
+  meta = {
+    description = "Fast array utilities";
+    homepage = "https://icb-fast-array-utils.readthedocs-hosted.com";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      samuela
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c545f9d9fa2..ffcb5598eb9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4882,6 +4882,8 @@ self: super: with self; {
 
   farama-notifications = callPackage ../development/python-modules/farama-notifications { };
 
+  fast-array-utils = callPackage ../development/python-modules/fast-array-utils { };
+
   fast-histogram = callPackage ../development/python-modules/fast-histogram { };
 
   fastai = callPackage ../development/python-modules/fastai { };
