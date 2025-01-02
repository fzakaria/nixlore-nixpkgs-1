From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] alphafold3: init at 3.0.0-unstable-2024-12-20
Date: Thu, 02 Jan 2025 14:36:54 +0000
Message-ID: <370254.patch.18b2cec48b38@nixpkgs.nixlore.dev>
In-Reply-To: <370254@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254/commits/18b2cec48b38652fe9a532aac8ac89eabda98eb3
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alphafold3/add-shebang.patch |   9 ++
 pkgs/by-name/al/alphafold3/libcifpp.patch    |  27 +++++
 pkgs/by-name/al/alphafold3/package.nix       | 118 +++++++++++++++++++
 3 files changed, 154 insertions(+)
 create mode 100644 pkgs/by-name/al/alphafold3/add-shebang.patch
 create mode 100644 pkgs/by-name/al/alphafold3/libcifpp.patch
 create mode 100644 pkgs/by-name/al/alphafold3/package.nix

diff --git a/pkgs/by-name/al/alphafold3/add-shebang.patch b/pkgs/by-name/al/alphafold3/add-shebang.patch
new file mode 100644
index 000000000000..2fe95e07c38b
--- /dev/null
+++ b/pkgs/by-name/al/alphafold3/add-shebang.patch
@@ -0,0 +1,9 @@
+diff --git a/run_alphafold.py b/run_alphafold.py
+index 5e76b03..50eeda2 100644
+--- a/run_alphafold.py
++++ b/run_alphafold.py
+@@ -1,3 +1,4 @@
++#!/usr/bin/env python
+ # Copyright 2024 DeepMind Technologies Limited
+ #
+ # AlphaFold 3 source code is licensed under CC BY-NC-SA 4.0. To view a copy of
diff --git a/pkgs/by-name/al/alphafold3/libcifpp.patch b/pkgs/by-name/al/alphafold3/libcifpp.patch
new file mode 100644
index 000000000000..2979987455e2
--- /dev/null
+++ b/pkgs/by-name/al/alphafold3/libcifpp.patch
@@ -0,0 +1,27 @@
+diff --git a/src/alphafold3/build_data.py b/src/alphafold3/build_data.py
+index 0c33338..f3b6ab9 100644
+--- a/src/alphafold3/build_data.py
++++ b/src/alphafold3/build_data.py
+@@ -22,7 +22,7 @@ from alphafold3.constants.converters import chemical_component_sets_gen
+ def build_data():
+   """Builds intermediate data."""
+   for site_path in site.getsitepackages():
+-    path = pathlib.Path(site_path) / 'share/libcifpp/components.cif'
++    path = pathlib.Path('@libcifpp@/share/libcifpp/components.cif')
+     if path.exists():
+       cif_path = path
+       break
+diff --git a/src/alphafold3/model/mkdssp_pybind.cc b/src/alphafold3/model/mkdssp_pybind.cc
+index 27ca7b5..7909456 100644
+--- a/src/alphafold3/model/mkdssp_pybind.cc
++++ b/src/alphafold3/model/mkdssp_pybind.cc
+@@ -31,8 +31,7 @@ void RegisterModuleMkdssp(pybind11::module m) {
+   bool found = false;
+   for (const auto& py_path : paths) {
+     auto path_str =
+-        std::filesystem::path(py::cast<absl::string_view>(py_path)) /
+-        "share/libcifpp/components.cif";
++        std::filesystem::path("@libcifpp@/share/libcifpp/components.cif");
+     if (std::filesystem::exists(path_str)) {
+       setenv("LIBCIFPP_DATA_DIR", path_str.parent_path().c_str(), 0);
+       found = true;
diff --git a/pkgs/by-name/al/alphafold3/package.nix b/pkgs/by-name/al/alphafold3/package.nix
new file mode 100644
index 000000000000..58e716dc6653
--- /dev/null
+++ b/pkgs/by-name/al/alphafold3/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  fetchFromGitHub,
+  replaceVars,
+  python3,
+  abseil-cpp,
+  dssp,
+  libcifpp,
+  pybind11-abseil,
+  zlib,
+  hmmer,
+}:
+
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = final: prev: {
+      typeguard = prev.typeguard.overridePythonAttrs (oldAttrs: rec {
+        version = "2.13.3";
+        src = oldAttrs.src.override {
+          inherit version;
+          hash = "sha256-AO2qjaOhM2dHls9eqH2fS0w2fXdHbhhegCUcwT37uMQ=";
+        };
+        doCheck = false;
+      });
+    };
+  };
+  libcifpp' = libcifpp.override { downloadCCDFile = true; };
+in
+python.pkgs.buildPythonApplication {
+  pname = "alphafold3";
+  version = "3.0.0-unstable-2024-12-20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "google-deepmind";
+    repo = "alphafold3";
+    rev = "b380a7c085a5eeea5117d2bd43c121e9a6e0df64";
+    hash = "sha256-jgI7nCPlieNWShvFOfNVVjVh6eHj7J6cla2hV1apmm4=";
+  };
+
+  patches = [
+    (replaceVars ./libcifpp.patch { libcifpp = libcifpp'; })
+    ./add-shebang.patch
+  ];
+
+  build-system = with python.pkgs; [
+    cmake
+    ninja
+    numpy
+    pybind11
+    scikit-build-core
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [
+    dssp
+    libcifpp'
+    zlib
+  ];
+
+  pypaBuildFlags = [
+    "--config-setting=cmake.define.FETCHCONTENT_FULLY_DISCONNECTED=ON"
+    "--config-setting=cmake.define.FETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS"
+    "--config-setting=cmake.define.FETCHCONTENT_SOURCE_DIR_ABSEIL-CPP=${abseil-cpp.src}"
+    "--config-setting=cmake.define.FETCHCONTENT_SOURCE_DIR_PYBIND11_ABSEIL=${pybind11-abseil.src}"
+  ];
+
+  pythonRelaxDeps = true;
+
+  # rdkit has no metadata
+  pythonRemoveDeps = [ "rdkit" ];
+
+  dependencies =
+    with python.pkgs;
+    [
+      absl-py
+      chex
+      dm-haiku
+      dm-tree
+      jax
+      jax-triton
+      jaxtyping
+      numpy
+      rdkit
+      tqdm
+      triton
+      typeguard
+      zstandard
+    ]
+    ++ jax.optional-dependencies.cuda12;
+
+  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ hmmer ]}" ];
+
+  postInstall = ''
+    install -Dm755 run_alphafold.py -t $out/bin
+  '';
+
+  postFixup = ''
+    $out/bin/build_data
+  '';
+
+  pythonImportsCheck = [ "alphafold3" ];
+
+  # there are some tests, but they are difficult to run
+  doCheck = false;
+
+  meta = {
+    description = "AlphaFold 3 inference pipeline";
+    homepage = "https://github.com/google-deepmind/alphafold3";
+    license = lib.licenses.cc-by-nc-sa-40;
+    maintainers = with lib.maintainers; [ natsukium ];
+    mainProgram = "run_alphafold.py";
+    # package size is too huge (> 900 MB) due to data
+    hydraPlatforms = [ ];
+  };
+}
