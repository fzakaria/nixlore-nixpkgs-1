From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.nglview: init at 3.0.8
Date: Thu, 16 Nov 2023 14:01:41 +0000
Message-ID: <267893.patch.1a93ec229db8@nixpkgs.nixlore.dev>
In-Reply-To: <267893@nixpkgs.nixlore.dev>
References: <267893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267893/commits/1a93ec229db82551c20b53bc31e5049c7dfa8ae8
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nglview/default.nix        | 141 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 143 insertions(+)
 create mode 100644 pkgs/development/python-modules/nglview/default.nix

diff --git a/pkgs/development/python-modules/nglview/default.nix b/pkgs/development/python-modules/nglview/default.nix
new file mode 100644
index 000000000000..1db97ba50dd9
--- /dev/null
+++ b/pkgs/development/python-modules/nglview/default.nix
@@ -0,0 +1,141 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, ase
+, ipywidgets
+, jupyter-packaging
+, jupyterlab-widgets
+, mock
+, moviepy
+, notebook
+, numpy
+, pillow
+, pytestCheckHook
+, qcelemental
+, rdkit
+, setuptools
+, versioneer
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "nglview";
+  version = "3.0.8";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  # we need the npm package for the front end, but there is no lock file on github
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-+eRozYE9rDGcvspq4grgmQCP86BjmfXSPXVYLd4oYjo=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "jupyter_packaging~=0.7.9" "jupyter_packaging" \
+      --replace '"versioneer-518"' ""
+  '';
+
+  nativeBuildInputs = [
+    jupyter-packaging
+    setuptools
+    versioneer
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    ipywidgets
+    jupyterlab-widgets
+    numpy
+  ];
+
+  passthru.optional-dependencies = {
+    simpletraj = [
+      # simpletraj
+    ];
+    mdtraj = [
+      # mdtraj
+    ];
+    pytraj = [
+      # pytraj
+    ];
+    MDAnalysis = [
+      # mdanalysis
+    ];
+    ParmEd = [
+      # parmed
+    ];
+    rdkit = [
+      rdkit
+    ];
+    ase = [
+      ase
+    ];
+    htmd = [
+      # htmd
+    ];
+    qcelemental = [
+      qcelemental
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    mock
+    pillow
+    notebook
+    moviepy
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
+
+  disabledTests = [
+    # require simpletraj
+    "test_API_promise_to_have"
+    "test_add_repr_shortcut"
+    "test_component_for_duck_typing"
+    "test_coordinates_dict"
+    "test_download_image"
+    "test_handling_n_components_changed"
+    "test_interpolate"
+    "test_load_data"
+    "test_loaded_attribute"
+    "test_movie_maker"
+    "test_player_interpolation"
+    "test_player_link_to_ipywidgets"
+    "test_player_simple"
+    "test_remote_call"
+    "test_representations"
+    "test_trajectory_show_hide_sending_cooridnates"
+    "test_write_html"
+
+    # require parmed
+    "test_show_schrodinger"
+
+    # require notebook<7
+    "test_get_port"
+
+    # pypi's sdist has no test data
+    "test_add_struture_then_trajectory"
+    "test_cli"
+    "test_file_current_folder"
+    "test_file_gz"
+    "test_file_passing_blob"
+    "test_file_passing_blob_from_gzip"
+    "test_structure_file"
+
+    # require network access
+    "test_nglview_show_module"
+    "test_nglview_widget"
+  ];
+
+  pythonImportsCheck = [ "nglview" ];
+
+  meta = with lib; {
+    description = "Jupyter widget to interactively view molecular structures and trajectories";
+    homepage = "https://github.com/nglviewer/nglview";
+    changelog = "https://github.com/nglviewer/nglview/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 922e5a1b792e..e8915e1c8a30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8087,6 +8087,8 @@ self: super: with self; {
     withPython = true;
   });
 
+  nglview = callPackage ../development/python-modules/nglview { };
+
   nh3 = callPackage ../development/python-modules/nh3 { };
 
   niaaml = callPackage ../development/python-modules/niaaml { };
