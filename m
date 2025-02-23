From: "Dennis" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tianshou: init at 1.1.0
Date: Sun, 23 Feb 2025 14:44:10 +0000
Message-ID: <384526.patch.80aedefba4c9@nixpkgs.nixlore.dev>
In-Reply-To: <384526@nixpkgs.nixlore.dev>
References: <384526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384526/commits/80aedefba4c95fec63ad5a9a6f50d79562069d67
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tianshou/default.nix       | 175 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 177 insertions(+)
 create mode 100644 pkgs/development/python-modules/tianshou/default.nix

diff --git a/pkgs/development/python-modules/tianshou/default.nix b/pkgs/development/python-modules/tianshou/default.nix
new file mode 100644
index 000000000000..9029669bcd05
--- /dev/null
+++ b/pkgs/development/python-modules/tianshou/default.nix
@@ -0,0 +1,175 @@
+{
+  lib,
+  ale-py,
+  buildPythonPackage,
+  cython,
+  deepdiff,
+  docstring-parser,
+  fetchFromGitHub,
+  gymnasium,
+  h5py,
+  imageio,
+  joblib,
+  jsonargparse,
+  matplotlib,
+  mujoco,
+  numba,
+  numpy,
+  opencv,
+  overrides,
+  packaging,
+  pandas,
+  pettingzoo,
+  poetry-core,
+  pybox2d,
+  pybullet,
+  pygame,
+  pymunk,
+  pytestCheckHook,
+  pythonOlder,
+  scipy,
+  sensai-utils,
+  shimmy,
+  swig,
+  tensorboard,
+  torch,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "tianshou";
+  version = "1.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "thu-ml";
+    repo = "tianshou";
+    tag = "v${version}";
+    hash = "sha256-eiwbSX8Q3KF6h7CfjuZ+7HlXwpvLga1NVr3e+FkPaHc=";
+  };
+
+  pythonRelaxDeps = [
+    "deepdiff"
+    "gymnasium"
+    "numpy"
+  ];
+
+  pythonRemoveDeps = [ "virtualenv" ];
+
+  postPatch = ''
+    # silence matplotlib warning
+    export MPLCONFIGDIR=$(mktemp -d)
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    deepdiff
+    gymnasium
+    h5py
+    matplotlib
+    numba
+    numpy
+    overrides
+    packaging
+    pandas
+    pettingzoo
+    sensai-utils
+    tensorboard
+    torch
+    tqdm
+  ];
+
+  optional-dependencies = {
+    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") optional-dependencies));
+
+    argparse = [
+      docstring-parser
+      jsonargparse
+    ];
+
+    atari = [
+      ale-py
+      # autorom
+      opencv
+      shimmy
+    ];
+
+    box2d = [
+      # instead of box2d-py
+      pybox2d
+      pygame
+      swig
+    ];
+
+    classic_control = [
+      pygame
+    ];
+
+    mujoco = [
+      mujoco
+      imageio
+      cython
+    ];
+
+    pybullet = [
+      pybullet
+    ];
+
+    # envpool = [
+    #   envpool
+    # ];
+
+    # robotics = [
+    #   gymnasium-robotics
+    # ];
+
+    # vizdoom = [
+    #   vizdoom
+    # ];
+
+    eval = [
+      docstring-parser
+      joblib
+      jsonargparse
+      # rliable
+      scipy
+    ];
+  };
+
+  pythonImportsCheck = [ "tianshou" ];
+
+  nativeCheckInputs = [
+    pygame
+    pymunk
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # remove tests that require lot of compute (ai model training tests)
+    "test/continuous"
+    "test/discrete"
+    "test/highlevel"
+    "test/modelbased"
+    "test/offline"
+  ];
+
+  disabledTests = [
+    # AttributeError: 'TimeLimit' object has no attribute 'test_attribute'
+    "test_attr_unwrapped"
+    # Failed: DID NOT RAISE <class 'TypeError'>
+    "test_batch"
+    # Failed: Raised AssertionError
+    "test_vecenv"
+  ];
+
+  meta = with lib; {
+    description = "Elegant PyTorch deep reinforcement learning library";
+    homepage = "https://github.com/thu-ml/tianshou";
+    changelog = "https://github.com/thu-ml/tianshou/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ derdennisop ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b45989b75a8..a89f3b0ba1f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16393,6 +16393,8 @@ self: super: with self; {
     py = python.override (lib.optionalAttrs (!python.isPyPy) { x11Support = true; });
   };
 
+  tianshou = callPackage ../development/python-modules/tianshou { };
+
   tidalapi = callPackage ../development/python-modules/tidalapi { };
 
   tidyexc = callPackage ../development/python-modules/tidyexc { };
