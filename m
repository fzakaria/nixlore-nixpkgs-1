From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.mne-python: rename to mne
Date: Fri, 02 May 2025 19:37:50 +0000
Message-ID: <403725.patch.46cfe704a637@nixpkgs.nixlore.dev>
In-Reply-To: <403725@nixpkgs.nixlore.dev>
References: <403725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403725/commits/46cfe704a637f1eff8f5a3d60780ccd3a75a3342
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mne-python/default.nix     | 96 -------------------
 .../python-modules/mne/default.nix            | 96 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 98 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mne-python/default.nix
 create mode 100644 pkgs/development/python-modules/mne/default.nix

diff --git a/pkgs/development/python-modules/mne-python/default.nix b/pkgs/development/python-modules/mne-python/default.nix
deleted file mode 100644
index b36d06a2793f..000000000000
--- a/pkgs/development/python-modules/mne-python/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  hatch-vcs,
-  numpy,
-  scipy,
-  pytestCheckHook,
-  pytest-timeout,
-  matplotlib,
-  decorator,
-  jinja2,
-  pooch,
-  tqdm,
-  packaging,
-  lazy-loader,
-  h5io,
-  pymatreader,
-  pythonOlder,
-}:
-
-buildPythonPackage rec {
-  pname = "mne-python";
-  version = "1.9.0";
-  pyproject = true;
-
-  disabled = pythonOlder "3.9";
-
-  src = fetchFromGitHub {
-    owner = "mne-tools";
-    repo = "mne-python";
-    tag = "v${version}";
-    hash = "sha256-Y9xkp1tji0+muP8+HqogRj5TGKCtpJzapKYWtmGw+F0=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml  \
-      --replace-fail "--cov-report=" ""  \
-      --replace-fail "--cov-branch" ""
-  '';
-
-  build-system = [
-    hatchling
-    hatch-vcs
-  ];
-
-  dependencies = [
-    numpy
-    scipy
-    matplotlib
-    tqdm
-    pooch
-    decorator
-    packaging
-    jinja2
-    lazy-loader
-  ];
-
-  optional-dependencies.hdf5 = [
-    h5io
-    pymatreader
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-timeout
-  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    export MNE_SKIP_TESTING_DATASET_TESTS=true
-    export MNE_SKIP_NETWORK_TESTS=1
-  '';
-
-  disabledTests = [
-    # requires qtbot which is unmaintained/not in Nixpkgs:
-    "test_plotting_scalebars"
-    # tries to write a datetime object to hdf5, which fails:
-    "test_hitachi_basic"
-  ];
-
-  pythonImportsCheck = [ "mne" ];
-
-  meta = with lib; {
-    description = "Magnetoencephelography and electroencephalography in Python";
-    mainProgram = "mne";
-    homepage = "https://mne.tools";
-    changelog = "https://mne.tools/stable/changes/${src.tag}.html";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [
-      bcdarwin
-      mbalatsko
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/mne/default.nix b/pkgs/development/python-modules/mne/default.nix
new file mode 100644
index 000000000000..13aacef6f8bf
--- /dev/null
+++ b/pkgs/development/python-modules/mne/default.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  numpy,
+  scipy,
+  pytestCheckHook,
+  pytest-timeout,
+  matplotlib,
+  decorator,
+  jinja2,
+  pooch,
+  tqdm,
+  packaging,
+  lazy-loader,
+  h5io,
+  pymatreader,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "mne";
+  version = "1.9.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "mne-tools";
+    repo = "mne-python";
+    tag = "v${version}";
+    hash = "sha256-Y9xkp1tji0+muP8+HqogRj5TGKCtpJzapKYWtmGw+F0=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml  \
+      --replace-fail "--cov-report=" ""  \
+      --replace-fail "--cov-branch" ""
+  '';
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+    matplotlib
+    tqdm
+    pooch
+    decorator
+    packaging
+    jinja2
+    lazy-loader
+  ];
+
+  optional-dependencies.hdf5 = [
+    h5io
+    pymatreader
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-timeout
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export MNE_SKIP_TESTING_DATASET_TESTS=true
+    export MNE_SKIP_NETWORK_TESTS=1
+  '';
+
+  disabledTests = [
+    # requires qtbot which is unmaintained/not in Nixpkgs:
+    "test_plotting_scalebars"
+    # tries to write a datetime object to hdf5, which fails:
+    "test_hitachi_basic"
+  ];
+
+  pythonImportsCheck = [ "mne" ];
+
+  meta = with lib; {
+    description = "Magnetoencephelography and electroencephalography in Python";
+    mainProgram = "mne";
+    homepage = "https://mne.tools";
+    changelog = "https://mne.tools/stable/changes/${src.tag}.html";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [
+      bcdarwin
+      mbalatsko
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4d1a941a6b64..ca6053d139c9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -415,6 +415,7 @@ mapAliases ({
   mitmproxy-wireguard = throw "mitmproxy-wireguard has been removed because it was replaced by upstream with mitmproxy-rs"; # added 2023-11-06
   mkdocs-awesome-pages-plugin = mkdocs-awesome-nav; # added 2025-03-10
   mkdocs-minify = mkdocs-minify-plugin; # added 2023-11-28
+  mne-python = mne; # added 2025-05-02
   modestmaps = throw "modestmaps is unmaintained and was never enabled for anything except Python27"; # Added 2025-03-23
   mox = throw "mox was removed because it is unmaintained"; # added 2023-02-21
   mox3 = throw "mox3 was removed because it is unmaintained"; # added 2024-08-30
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0734da15d409..5412394c4ac1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8973,7 +8973,7 @@ self: super: with self; {
 
   mmtf-python = callPackage ../development/python-modules/mmtf-python { };
 
-  mne-python = callPackage ../development/python-modules/mne-python { };
+  mne = callPackage ../development/python-modules/mne { };
 
   mnemonic = callPackage ../development/python-modules/mnemonic { };
 
