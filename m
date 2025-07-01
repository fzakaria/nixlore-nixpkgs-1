From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.viser: init at 1.0.0
Date: Tue, 01 Jul 2025 16:16:54 +0000
Message-ID: <421548.patch.7857db2765e6@nixpkgs.nixlore.dev>
In-Reply-To: <421548@nixpkgs.nixlore.dev>
References: <421548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421548/commits/7857db2765e6f85931b316948c5edbb103adfb42
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/viser/default.nix          | 152 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 154 insertions(+)
 create mode 100644 pkgs/development/python-modules/viser/default.nix

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
new file mode 100644
index 000000000000..8ae02805aefb
--- /dev/null
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -0,0 +1,152 @@
+{
+  lib,
+
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  nodejs,
+  fetchYarnDeps,
+  yarnConfigHook,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  imageio,
+  msgspec,
+  nodeenv,
+  numpy,
+  opencv-python,
+  plyfile,
+  psutil,
+  requests,
+  rich,
+  scikit-image,
+  scipy,
+  tqdm,
+  trimesh,
+  tyro,
+  websockets,
+  yourdfpy,
+
+  # optional-dependencies
+  hypothesis,
+  pre-commit,
+  pandas,
+  pyright,
+  pytest,
+  ruff,
+  gdown,
+  matplotlib,
+  plotly,
+  # pyliblzfse,
+  robot-descriptions,
+  torch,
+
+  # nativeCheckInputs
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "viser";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nerfstudio-project";
+    repo = "viser";
+    tag = "v${version}";
+    hash = "sha256-itFJ9mlN2VaWbLzQp1ERMxBvXg0O7SMWzEWDdxoTA/0=";
+  };
+
+  postPatch = ''
+    # prepare yarn offline cache
+    mkdir -p node_modules
+    cd src/viser/client
+    cp package.json yarn.lock ../../..
+    ln -s ../../../node_modules
+
+    # fix: [vite-plugin-eslint] Failed to load config "react-app" to extend from.
+    substituteInPlace vite.config.mts --replace-fail \
+      "eslint({ failOnError: false, failOnWarning: false })," ""
+
+    cd ../../..
+  '';
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    nodejs
+  ];
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = src + "/src/viser/client/yarn.lock";
+    hash = "sha256-4x+zJIqjVoKmEdOUPGpCuMmlRBfF++3oWtbNYAvd2ko=";
+  };
+
+  preBuild = ''
+    cd src/viser/client
+    yarn --offline build
+    cd ../../..
+  '';
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    imageio
+    msgspec
+    nodeenv
+    numpy
+    opencv-python
+    plyfile
+    psutil
+    requests
+    rich
+    scikit-image
+    scipy
+    tqdm
+    trimesh
+    tyro
+    websockets
+    yourdfpy
+  ];
+
+  optional-dependencies = {
+    dev = [
+      hypothesis
+      pre-commit
+      pyright
+      pytest
+      ruff
+    ];
+    examples = [
+      gdown
+      matplotlib
+      pandas
+      plotly
+      plyfile
+      # pyliblzfse
+      robot-descriptions
+      torch
+    ];
+  };
+
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "viser"
+  ];
+
+  meta = {
+    changelog = "https://github.com/nerfstudio-project/viser/releases/tag/${src.tag}";
+    description = "Web-based 3D visualization + Python";
+    homepage = "https://github.com/nerfstudio-project/viser";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58f783087bf6..ab6506beee54 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19344,6 +19344,8 @@ self: super: with self; {
 
   virtualenvwrapper = callPackage ../development/python-modules/virtualenvwrapper { };
 
+  viser = callPackage ../development/python-modules/viser { };
+
   visions = callPackage ../development/python-modules/visions { };
 
   visitor = callPackage ../development/python-modules/visitor { };
