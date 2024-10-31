From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.monai-label: init at 0.8.4
Date: Thu, 31 Oct 2024 04:51:48 +0000
Message-ID: <352534.patch.26e1ac49cb59@nixpkgs.nixlore.dev>
In-Reply-To: <352534@nixpkgs.nixlore.dev>
References: <352534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352534/commits/26e1ac49cb59f4b464efb4c6616b2fde7ae52543
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/monai-label/default.nix    | 180 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 182 insertions(+)
 create mode 100644 pkgs/development/python-modules/monai-label/default.nix

diff --git a/pkgs/development/python-modules/monai-label/default.nix b/pkgs/development/python-modules/monai-label/default.nix
new file mode 100644
index 000000000000..2d39d3c6acb5
--- /dev/null
+++ b/pkgs/development/python-modules/monai-label/default.nix
@@ -0,0 +1,180 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  # build:
+  ninja,
+  setuptools,
+
+  # dependencies:
+  torch,
+  bcrypt,
+  cachetools,
+  dicomweb-client,
+  einops,
+  expiring-dict,
+  expiringdict,
+  fastapi,
+  filelock,
+  girder-client,
+  google-auth,
+  httpx,
+  monai,
+  passlib,
+  pydantic,
+  pydantic-settings,
+  pydicom,
+  pydicom-seg,
+  pyjwt,
+  pynetdicom,
+  pynrrd,
+  python-dotenv,
+  python-multipart,
+  pyyaml,
+  requests,
+  requests-toolbelt,
+  schedule,
+  scikit-learn,
+  scipy,
+  shapely,
+  timeloop,
+  urllib3,
+  uvicorn,
+  watchdog,
+
+  # test
+  pytestCheckHook,
+  parameterized,
+}:
+
+buildPythonPackage rec {
+  pname = "monai-label";
+  version = "0.8.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "Project-MONAI";
+    repo = "MONAILabel";
+    rev = "refs/tags/${version}";
+    hash = "sha256-4XhL8zdYz33UIyIk9aih8GsFj2ktSt07sCKk0mgpXFw=";
+  };
+
+  postPatch = ''
+    patchShebangs monailabel/scripts/monailabel
+  '';
+
+  build-system = [
+    ninja
+    setuptools
+  ];
+
+  dependencies =
+    [
+      bcrypt
+      cachetools
+      dicomweb-client
+      einops
+      expiring-dict
+      expiringdict
+      fastapi
+      filelock
+      girder-client
+      google-auth
+      httpx
+      monai
+      passlib
+      pydantic
+      pydantic-settings
+      pydicom
+      pydicom-seg
+      pyjwt
+      pynetdicom
+      pynrrd
+      python-dotenv
+      python-multipart
+      pyyaml
+      requests
+      requests-toolbelt
+      schedule
+      scikit-learn
+      scipy
+      shapely
+      timeloop
+      torch
+      urllib3
+      uvicorn
+      watchdog
+    ]
+    ++ (
+      let
+        d = monai.optional-dependencies;
+      in
+      lib.flatten [
+        d.fire
+        d.gdown
+        d.ignite
+        d.itk
+        d.lmdb
+        d.mlflow
+        d.nibabel
+        d.numpymaxflow
+        d.openslide
+        d.pillow
+        d.psutil
+        d.scikit-image
+        d.tensorboard
+        d.torchvision
+        d.tqdm
+      ]
+    );
+
+  pythonRelaxDeps = true;
+
+  pythonImportsCheck = [
+    "monailabel"
+    "monailabel.app"
+    "monailabel.config"
+    "monailabel.main"
+    "monailabel.client"
+    "monailabel.datastore"
+    "monailabel.deepedit"
+    "monailabel.interfaces"
+    "monailabel.scribbles"
+    "monailabel.tasks"
+    "monailabel.transform"
+    "monailabel.utils"
+  ];
+
+  doCheck = true;
+  nativeCheckInputs = [
+    pytestCheckHook
+    parameterized
+  ];
+
+  preCheck = ''rm -rf monailabel/'';
+
+  disabledTestPaths = [
+    "plugins/cellprofiler/test_runvista2d.py" # needs cellprofiler, not in nixpkgs
+    "tests/integration/monaibundle/detection" # plugin issue
+
+    # try to download data/access nonexistent data:
+    "tests/integration/pathology/test_info.py"
+    "tests/integration/radiology"
+    "tests/unit/datastore"
+    "tests/unit/deepedit/test_planner.py"
+    "tests/unit/endpoints"
+    "tests/unit/test_main.py" # also some sort of plugin issue
+    "tests/unit/utils/test_sessions.py"
+  ];
+
+  meta = {
+    description = "Tool/framework for labeling and deep learning in medical imaging";
+    homepage = "https://docs.monai.io/projects/label";
+    changelog = "https://github.com/Project-MONAI/MONAILabel/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d14be329803d..2135df705d75 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8283,6 +8283,8 @@ self: super: with self; {
 
   monai-deploy = callPackage ../development/python-modules/monai-deploy { };
 
+  monai-label = callPackage ../development/python-modules/monai-label { };
+
   monero = callPackage ../development/python-modules/monero { };
 
   mongomock = callPackage ../development/python-modules/mongomock { };
