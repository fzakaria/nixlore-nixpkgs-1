From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.tianshou: skip crashing test on darwin, cleanup
Date: Wed, 26 Feb 2025 12:29:44 +0000
Message-ID: <385238.patch.d77b73d23d23@nixpkgs.nixlore.dev>
In-Reply-To: <385238@nixpkgs.nixlore.dev>
References: <385238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385238/commits/d77b73d23d2353b8f969cd9fc9ffcd01e36ad860
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tianshou/default.nix       | 75 +++++++++++--------
 1 file changed, 45 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/tianshou/default.nix b/pkgs/development/python-modules/tianshou/default.nix
index 9029669bcd05..9078317fc055 100644
--- a/pkgs/development/python-modules/tianshou/default.nix
+++ b/pkgs/development/python-modules/tianshou/default.nix
@@ -1,39 +1,48 @@
 {
   lib,
-  ale-py,
+  stdenv,
   buildPythonPackage,
-  cython,
-  deepdiff,
-  docstring-parser,
+  pythonOlder,
   fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  deepdiff,
   gymnasium,
   h5py,
-  imageio,
-  joblib,
-  jsonargparse,
   matplotlib,
-  mujoco,
   numba,
   numpy,
-  opencv,
   overrides,
   packaging,
   pandas,
   pettingzoo,
-  poetry-core,
-  pybox2d,
-  pybullet,
-  pygame,
-  pymunk,
-  pytestCheckHook,
-  pythonOlder,
-  scipy,
   sensai-utils,
-  shimmy,
-  swig,
   tensorboard,
   torch,
   tqdm,
+
+  # optional-dependencies
+  docstring-parser,
+  jsonargparse,
+  ale-py,
+  opencv,
+  shimmy,
+  pybox2d,
+  pygame,
+  swig,
+  mujoco,
+  imageio,
+  cython,
+  pybullet,
+  joblib,
+  scipy,
+
+  # tests
+  pymunk,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -156,20 +165,26 @@ buildPythonPackage rec {
     "test/offline"
   ];
 
-  disabledTests = [
-    # AttributeError: 'TimeLimit' object has no attribute 'test_attribute'
-    "test_attr_unwrapped"
-    # Failed: DID NOT RAISE <class 'TypeError'>
-    "test_batch"
-    # Failed: Raised AssertionError
-    "test_vecenv"
-  ];
+  disabledTests =
+    [
+      # AttributeError: 'TimeLimit' object has no attribute 'test_attribute'
+      "test_attr_unwrapped"
+      # Failed: DID NOT RAISE <class 'TypeError'>
+      "test_batch"
+      # Failed: Raised AssertionError
+      "test_vecenv"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Fatal Python error: Aborted
+      # pettingzoo/classic/tictactoe/tictactoe.py", line 254 in reset
+      "test_tic_tac_toe"
+    ];
 
-  meta = with lib; {
+  meta = {
     description = "Elegant PyTorch deep reinforcement learning library";
     homepage = "https://github.com/thu-ml/tianshou";
     changelog = "https://github.com/thu-ml/tianshou/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ derdennisop ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ derdennisop ];
   };
 }
