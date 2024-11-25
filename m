From: "Dennis" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stable-baselines3: init at 2.3.2
Date: Mon, 25 Nov 2024 14:17:23 +0000
Message-ID: <359008.patch.baf5f9da23c3@nixpkgs.nixlore.dev>
In-Reply-To: <359008@nixpkgs.nixlore.dev>
References: <359008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359008/commits/baf5f9da23c3474780248f284112025062877c43
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit af48b9b14a9e28741daeba5d1b069708b5729e53)
---
 .../stable-baselines3/default.nix             | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/stable-baselines3/default.nix

diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
new file mode 100644
index 000000000000..60f36cd6c050
--- /dev/null
+++ b/pkgs/development/python-modules/stable-baselines3/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  ale-py,
+  buildPythonPackage,
+  cloudpickle,
+  fetchFromGitHub,
+  gymnasium,
+  matplotlib,
+  numpy,
+  opencv4,
+  pandas,
+  pillow,
+  psutil,
+  pygame,
+  pytestCheckHook,
+  pythonOlder,
+  rich,
+  setuptools,
+  tensorboard,
+  torch,
+  tqdm,
+}:
+buildPythonPackage rec {
+  pname = "stable-baselines3";
+  version = "2.3.2-unstable-2024-11-04";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "DLR-RM";
+    repo = "stable-baselines3";
+    # commit with updated dependencies since gymnasium is not compatible with the latest release:
+    # https://github.com/DLR-RM/stable-baselines3/pull/1837
+    rev = "8f0b488bc5a897f1ac2b95f493bcb6b7e92d311c";
+    hash = "sha256-zhmNZ86lowFJKes3i/TBBBsO8ZMuUUQsphQ98IsmHd4=";
+  };
+
+  pythonRelaxDeps = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    ale-py
+    cloudpickle
+    gymnasium
+    matplotlib
+    numpy
+    opencv4
+    pandas
+    pillow
+    psutil
+    pygame
+    rich
+    tensorboard
+    torch
+    tqdm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    torch
+  ];
+
+  pythonImportsCheck = [ "stable_baselines3" ];
+
+  disabledTestPaths = [
+    # Tests starts training a model, which takes too long
+    "tests/test_cnn.py"
+    "tests/test_dict_env.py"
+    "tests/test_her.py"
+    "tests/test_save_load.py"
+  ];
+
+  disabledTests = [
+    # Tests that attempt to access the filesystem
+    "test_make_atari_env"
+    "test_vec_env_monitor_kwargs"
+  ];
+
+  meta = {
+    description = "PyTorch version of Stable Baselines, reliable implementations of reinforcement learning algorithms";
+    homepage = "https://github.com/DLR-RM/stable-baselines3";
+    # changelog = "https://github.com/DLR-RM/stable-baselines3/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ derdennisop ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b1ee8937623..f38af16f579a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15212,6 +15212,8 @@ self: super: with self; {
 
   ssort = callPackage ../development/python-modules/ssort { };
 
+  stable-baselines3 = callPackage ../development/python-modules/stable-baselines3 { };
+
   stack-data = callPackage ../development/python-modules/stack-data { };
 
   stamina = callPackage ../development/python-modules/stamina { };
