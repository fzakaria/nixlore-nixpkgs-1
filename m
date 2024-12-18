From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages: use `tmpdirAsHomeHook`
Date: Wed, 18 Dec 2024 17:06:02 +0000
Message-ID: <366231.patch.fc226347088a@nixpkgs.nixlore.dev>
In-Reply-To: <366231@nixpkgs.nixlore.dev>
References: <366231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366231/commits/fc226347088a2a1672cb588709bca892ba268529
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/accelerate/default.nix     | 15 +++--
 .../python-modules/accupy/default.nix         |  6 +-
 .../python-modules/aeppl/default.nix          |  6 +-
 .../python-modules/aesara/default.nix         |  9 +--
 .../python-modules/aiodhcpwatcher/default.nix |  6 +-
 .../python-modules/aiogithubapi/default.nix   |  4 +-
 .../python-modules/aiohttp/default.nix        |  4 +-
 .../python-modules/aiorun/default.nix         |  4 --
 .../python-modules/ansible-compat/default.nix |  8 ++-
 .../python-modules/ansible-runner/default.nix | 13 +++-
 .../ansible-vault-rw/default.nix              | 12 ++--
 .../python-modules/ansible/core.nix           |  3 +-
 .../appthreat-vulnerability-db/default.nix    |  6 +-
 .../python-modules/apptools/default.nix       | 10 ++--
 .../python-modules/arelle/default.nix         |  6 +-
 .../python-modules/argilla/default.nix        |  6 +-
 .../python-modules/aria2p/default.nix         |  6 +-
 .../python-modules/arviz/default.nix          |  6 +-
 .../python-modules/asdf-astropy/default.nix   |  6 +-
 .../python-modules/aspell-python/default.nix  |  7 ++-
 .../python-modules/astropy/default.nix        |  6 +-
 .../python-modules/astroquery/default.nix     |  7 ++-
 .../python-modules/async-dns/default.nix      |  8 ++-
 .../python-modules/aw-client/default.nix      | 11 ++--
 .../python-modules/aw-core/default.nix        | 11 ++--
 .../python-modules/aws-adfs/default.nix       |  6 +-
 .../python-modules/bambi/default.nix          |  6 +-
 .../python-modules/basemap/default.nix        |  8 ++-
 .../python-modules/bash-kernel/default.nix    | 10 ++--
 .../bc-detect-secrets/default.nix             |  6 +-
 .../python-modules/biopython/default.nix      |  6 +-
 .../python-modules/birch/default.nix          |  6 +-
 .../boiboite-opener-framework/default.nix     | 10 ++--
 .../python-modules/brian2/default.nix         |  4 +-
 .../python-modules/cachier/default.nix        |  6 +-
 .../python-modules/cartopy/default.nix        |  3 +-
 .../cassandra-driver/default.nix              |  3 +-
 .../python-modules/cattrs/default.nix         |  6 +-
 .../python-modules/censys/default.nix         |  8 +--
 .../python-modules/chart-studio/default.nix   |  6 +-
 .../python-modules/chromadb/default.nix       |  3 +-
 .../python-modules/clarifai/default.nix       | 10 ++--
 .../python-modules/cle/default.nix            |  7 ++-
 .../python-modules/cleanvision/default.nix    |  6 +-
 .../python-modules/click-shell/default.nix    |  4 +-
 .../python-modules/cltk/default.nix           |  6 +-
 .../python-modules/cmdstanpy/default.nix      | 10 ++--
 .../python-modules/colorcet/default.nix       |  3 +-
 .../python-modules/commitizen/default.nix     |  4 +-
 .../python-modules/compressai/default.nix     |  6 +-
 .../python-modules/cookiecutter/default.nix   | 10 ++--
 .../craft-application/default.nix             |  4 +-
 .../python-modules/craft-parts/default.nix    | 10 ++--
 .../python-modules/ctranslate2/default.nix    |  4 +-
 .../python-modules/cwcwidth/default.nix       |  9 +--
 .../dask-gateway-server/default.nix           | 10 ++--
 .../python-modules/dask-yarn/default.nix      | 10 ++--
 .../python-modules/datalad-gooey/default.nix  |  6 +-
 .../python-modules/datalad-next/default.nix   |  6 +-
 .../python-modules/datalad/default.nix        |  6 +-
 .../python-modules/datashader/default.nix     |  6 +-
 .../python-modules/dateparser/default.nix     |  6 +-
 .../python-modules/deepwave/default.nix       | 12 ++--
 .../python-modules/detect-secrets/default.nix | 10 ++--
 .../python-modules/dfdiskcache/default.nix    | 11 ++--
 .../python-modules/diffusers/default.nix      |  3 +-
 .../python-modules/dmt-core/default.nix       |  6 +-
 .../python-modules/duckdb-engine/default.nix  | 52 ++++++++--------
 .../python-modules/duckdb/default.nix         |  3 +-
 .../python-modules/duecredit/default.nix      |  6 +-
 .../python-modules/dufte/default.nix          |  7 ++-
 .../python-modules/dunamai/default.nix        | 11 ++--
 .../python-modules/easyocr/default.nix        |  6 +-
 .../python-modules/einops/default.nix         |  6 +-
 .../python-modules/envisage/default.nix       | 10 ++--
 .../python-modules/evosax/default.nix         |  6 +-
 .../python-modules/fairseq/default.nix        |  3 +-
 .../python-modules/falcon/default.nix         |  3 +-
 .../python-modules/faster-whisper/default.nix | 10 ++--
 .../python-modules/fenics/default.nix         | 15 +++--
 .../python-modules/fissix/default.nix         | 10 ++--
 .../python-modules/flickrapi/default.nix      |  6 +-
 .../fritzconnection/default.nix               | 10 ++--
 .../python-modules/fsspec/default.nix         |  6 +-
 .../python-modules/geodatasets/default.nix    |  6 +-
 .../python-modules/geopandas/default.nix      |  6 +-
 .../python-modules/glean-parser/default.nix   | 10 ++--
 .../python-modules/globus-sdk/default.nix     | 10 ++--
 .../python-modules/gradio/client.nix          |  3 +-
 .../python-modules/gradio/default.nix         | 44 +++++++-------
 .../python-modules/gto/default.nix            |  4 +-
 .../python-modules/guidance/default.nix       |  6 +-
 .../python-modules/habitipy/default.nix       |  6 +-
 .../python-modules/hatchling/default.nix      |  6 +-
 .../python-modules/heudiconv/default.nix      |  6 +-
 .../python-modules/hg-evolve/default.nix      | 12 ++--
 .../python-modules/highdicom/default.nix      |  7 ++-
 .../home-assistant-chip-wheels/default.nix    |  3 +-
 .../python-modules/howdoi/default.nix         | 12 ++--
 .../python-modules/imagededup/default.nix     |  4 +-
 .../python-modules/imageio/default.nix        |  3 +-
 .../imbalanced-learn/default.nix              |  6 +-
 .../python-modules/imread/default.nix         |  9 ++-
 .../python-modules/intake/default.nix         |  9 ++-
 .../python-modules/ipdb/default.nix           |  7 ++-
 .../python-modules/ipykernel/tests.nix        |  8 +--
 .../python-modules/ipython/default.nix        |  4 +-
 .../python-modules/jaraco-abode/default.nix   |  6 +-
 .../python-modules/jedi/default.nix           |  6 +-
 .../jenkins-job-builder/default.nix           |  7 ++-
 .../python-modules/jupysql/default.nix        |  7 +--
 .../python-modules/jupyter-book/default.nix   |  6 +-
 .../jupyter-console/default.nix               |  6 +-
 .../python-modules/jupyter-core/default.nix   |  6 +-
 .../jupyter-packaging/default.nix             |  6 +-
 .../jupyter-server-fileid/default.nix         |  7 ++-
 .../python-modules/jupyter-server/default.nix |  9 ++-
 .../python-modules/jupyter-sphinx/default.nix | 10 ++--
 .../python-modules/jupyterlab-git/default.nix |  6 +-
 .../jupyterlab-server/default.nix             |  6 +-
 .../python-modules/jupytext/default.nix       | 10 ++--
 .../python-modules/kaggle/default.nix         |  8 ++-
 .../python-modules/keras/default.nix          |  6 +-
 .../python-modules/keyring-pass/default.nix   |  6 +-
 .../python-modules/launchpadlib/default.nix   |  6 +-
 .../python-modules/libpysal/default.nix       |  6 +-
 .../python-modules/librosa/default.nix        |  6 +-
 .../python-modules/lightgbm/default.nix       |  6 +-
 .../python-modules/linien-client/default.nix  | 10 ++--
 .../python-modules/linien-common/default.nix  |  7 ++-
 .../python-modules/linien-common/tests.nix    |  6 +-
 .../python-modules/localstack/default.nix     |  6 +-
 .../python-modules/loopy/default.nix          |  9 +--
 .../python-modules/maestral/default.nix       | 10 ++--
 .../python-modules/manifest-ml/default.nix    |  8 +--
 .../python-modules/mitmproxy/default.nix      |  6 +-
 .../python-modules/mmengine/default.nix       |  7 +--
 .../python-modules/mne-python/default.nix     |  3 +-
 .../python-modules/mrsqm/default.nix          | 10 ++--
 .../python-modules/nbclient/default.nix       |  6 +-
 .../python-modules/nbconvert/default.nix      |  6 +-
 .../python-modules/nbdime/default.nix         |  3 +-
 .../python-modules/nbexec/default.nix         |  6 +-
 .../python-modules/nicegui/default.nix        |  6 +-
 .../python-modules/niworkflows/default.nix    |  7 ++-
 .../python-modules/nox/default.nix            | 10 ++--
 .../python-modules/numba/default.nix          |  3 +-
 .../python-modules/nunavut/default.nix        | 10 ++--
 .../python-modules/ofxtools/default.nix       | 11 ++--
 .../python-modules/onnx/default.nix           |  4 +-
 .../python-modules/openai-whisper/default.nix |  6 +-
 .../orange-canvas-core/default.nix            |  3 +-
 .../orange-widget-base/default.nix            |  3 +-
 .../python-modules/orange3/default.nix        |  6 +-
 .../python-modules/osxphotos/default.nix      |  6 +-
 .../python-modules/outlines/default.nix       | 10 +++-
 .../python-modules/pandas/default.nix         |  3 +-
 .../python-modules/papermill/default.nix      |  6 +-
 .../python-modules/papis/default.nix          |  6 +-
 .../python-modules/pdfplumber/default.nix     |  6 +-
 .../python-modules/pdm-backend/default.nix    |  8 +--
 .../python-modules/persim/default.nix         |  7 ++-
 .../python-modules/pint/default.nix           |  6 +-
 .../python-modules/pipx/default.nix           | 10 ++--
 .../python-modules/playwright/default.nix     |  7 ++-
 .../python-modules/plotnine/default.nix       |  6 +-
 .../python-modules/plumbum/default.nix        |  6 +-
 .../python-modules/plux/default.nix           | 10 ++--
 .../python-modules/podman/default.nix         |  6 +-
 .../python-modules/pooch/default.nix          |  9 +--
 .../pre-commit-hooks/default.nix              |  8 +--
 .../proton-vpn-api-core/default.nix           | 10 ++--
 .../proton-vpn-network-manager/default.nix    |  7 +--
 .../python-modules/proxy-db/default.nix       |  6 +-
 .../python-modules/proxy-py/default.nix       |  6 +-
 .../python-modules/pudb/default.nix           |  6 +-
 .../python-modules/pulsectl/default.nix       |  6 +-
 .../python-modules/pycookiecheat/default.nix  |  6 +-
 .../python-modules/pycurl/default.nix         |  6 +-
 .../python-modules/pycyphal/default.nix       |  3 +-
 .../pydantic-settings/default.nix             |  6 +-
 .../development/python-modules/pydantic/1.nix |  6 +-
 .../python-modules/pydantic/default.nix       |  3 +-
 .../python-modules/pydicom/default.nix        |  7 ++-
 .../python-modules/pydsdl/default.nix         |  8 +--
 .../python-modules/pygame-ce/default.nix      |  3 +-
 .../python-modules/pygame-gui/default.nix     |  7 ++-
 .../python-modules/pygmt/default.nix          | 10 ++--
 .../python-modules/pyhiveapi/default.nix      |  7 +--
 .../python-modules/pykcs11/tests.nix          |  3 +-
 .../python-modules/pylama/default.nix         |  6 +-
 .../python-modules/pylint/default.nix         |  6 +-
 .../pymongo-inmemory/default.nix              | 10 ++--
 .../python-modules/pyomo/default.nix          |  6 +-
 .../python-modules/pyopencl/default.nix       |  8 ++-
 .../python-modules/pyosf/default.nix          |  3 +-
 .../pyosohotwaterapi/default.nix              |  9 +--
 .../python-modules/pypass/default.nix         |  7 ++-
 .../python-modules/pypiserver/default.nix     |  6 +-
 .../python-modules/pyqtdarktheme/default.nix  |  3 +-
 .../python-modules/pyreadstat/default.nix     |  7 ++-
 .../python-modules/pysam/default.nix          |  3 +-
 .../python-modules/pyshark/default.nix        |  6 +-
 .../python-modules/pytensor/default.nix       |  9 +--
 .../python-modules/pytest-ansible/default.nix | 10 ++--
 .../pytest-notebook/default.nix               |  6 +-
 .../pytest-testinfra/default.nix              |  3 +-
 .../python-bugzilla/default.nix               |  7 +--
 .../python-lsp-server/default.nix             |  6 +-
 .../pytorch-metric-learning/default.nix       |  3 +-
 .../qcodes-contrib-drivers/default.nix        |  9 +--
 .../python-modules/qcodes/default.nix         |  9 +--
 .../python-modules/qiskit-aer/default.nix     |  3 +-
 .../python-modules/qiskit-ignis/default.nix   |  5 +-
 .../python-modules/qtile-bonsai/default.nix   |  6 +-
 .../python-modules/qtile-extras/default.nix   |  3 +-
 .../python-modules/qutip/default.nix          |  3 +-
 .../python-modules/radian/default.nix         |  7 ++-
 .../python-modules/reflex/default.nix         |  6 +-
 .../python-modules/reptor/default.nix         |  9 ++-
 .../python-modules/requests-cache/default.nix |  6 +-
 .../python-modules/ripser/default.nix         |  7 ++-
 .../python-modules/rply/default.nix           |  6 +-
 .../python-modules/sacrebleu/default.nix      | 10 ++--
 .../python-modules/safety/default.nix         | 10 ++--
 .../python-modules/sasmodels/default.nix      | 10 ++--
 .../scancode-toolkit/default.nix              | 11 ++--
 .../python-modules/scikit-learn/default.nix   |  3 +-
 .../scikit-survival/default.nix               |  7 ++-
 .../python-modules/scipy/default.nix          |  7 ++-
 .../python-modules/semgrep/default.nix        | 59 ++++++++++---------
 .../python-modules/send2trash/default.nix     | 10 ++--
 .../python-modules/sfepy/default.nix          |  7 ++-
 .../development/python-modules/sh/default.nix | 11 ++--
 .../python-modules/shap/default.nix           |  3 +-
 .../python-modules/shimmy/default.nix         |  6 +-
 .../python-modules/sigstore/default.nix       |  6 +-
 .../python-modules/slack-bolt/default.nix     |  6 +-
 .../python-modules/slack-sdk/default.nix      |  6 +-
 .../slither-analyzer/default.nix              |  7 +--
 .../snowflake-connector-python/default.nix    |  6 +-
 .../python-modules/softlayer/default.nix      |  8 +--
 .../python-modules/solo-python/default.nix    | 10 ++--
 .../python-modules/sphinx/default.nix         |  6 +-
 .../python-modules/spsdk/default.nix          |  9 +--
 .../python-modules/sqlfmt/default.nix         |  9 ++-
 .../python-modules/stestr/tests.nix           | 18 +++---
 .../stups-cli-support/default.nix             |  8 ++-
 .../python-modules/stups-fullstop/default.nix |  6 +-
 .../python-modules/stups-pierone/default.nix  |  6 +-
 .../python-modules/stups-zign/default.nix     | 10 ++--
 .../python-modules/subarulink/default.nix     |  6 +-
 .../python-modules/subunit2sql/default.nix    |  9 ++-
 .../python-modules/sunpy/default.nix          |  6 +-
 .../python-modules/tables/default.nix         |  7 ++-
 .../python-modules/templateflow/default.nix   |  9 +--
 .../python-modules/timetagger/default.nix     |  6 +-
 .../python-modules/tinygrad/default.nix       |  6 +-
 .../python-modules/tokenizers/default.nix     |  6 +-
 .../torch-geometric/default.nix               |  6 +-
 .../python-modules/torchinfo/default.nix      |  6 +-
 .../python-modules/trackpy/default.nix        |  7 ++-
 .../python-modules/transitions/default.nix    |  3 +-
 .../python-modules/trio/default.nix           |  3 +-
 .../python-modules/triton/default.nix         | 11 ++--
 .../python-modules/trx-python/default.nix     |  6 +-
 .../python-modules/trytond/default.nix        |  7 ++-
 .../python-modules/typer/default.nix          |  6 +-
 .../python-modules/ubelt/default.nix          |  6 +-
 .../python-modules/umap-learn/default.nix     | 10 ++--
 .../unstructured-inference/default.nix        |  6 +-
 .../python-modules/upass/default.nix          |  8 ++-
 .../python-modules/uproot/default.nix         |  6 +-
 .../python-modules/velbus-aio/default.nix     |  6 +-
 .../python-modules/virtualenv/default.nix     |  6 +-
 .../virtualenvwrapper/default.nix             |  6 +-
 .../python-modules/wandb/default.nix          |  6 +-
 .../python-modules/wcmatch/default.nix        | 12 ++--
 .../python-modules/weasyprint/default.nix     |  7 +--
 .../weaviate-client/default.nix               |  3 +-
 .../python-modules/wfuzz/default.nix          |  6 +-
 .../development/python-modules/wn/default.nix | 10 ++--
 .../python-modules/xdoctest/default.nix       | 13 ++--
 .../python-modules/yabadaba/default.nix       | 10 ++--
 .../python-modules/yamlfix/default.nix        |  6 +-
 .../python-modules/zeep/default.nix           |  6 +-
 286 files changed, 1013 insertions(+), 1087 deletions(-)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index dd2f90f912e1..e483d76e5d71 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -21,9 +21,11 @@
   torch,
 
   # tests
+  addBinToPathHook,
   evaluate,
   parameterized,
   pytest7CheckHook,
+  tmpdirAsHomeHook,
   transformers,
   config,
   cudatoolkit,
@@ -56,19 +58,16 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     evaluate
     parameterized
     pytest7CheckHook
+    tmpdirAsHomeHook
     transformers
   ];
-  preCheck =
-    ''
-      export HOME=$(mktemp -d)
-      export PATH=$out/bin:$PATH
-    ''
-    + lib.optionalString config.cudaSupport ''
-      export TRITON_PTXAS_PATH="${cudatoolkit}/bin/ptxas"
-    '';
+  preCheck = lib.optionalString config.cudaSupport ''
+    export TRITON_PTXAS_PATH="${cudatoolkit}/bin/ptxas"
+  '';
   pytestFlagsArray = [ "tests" ];
   disabledTests =
     [
diff --git a/pkgs/development/python-modules/accupy/default.nix b/pkgs/development/python-modules/accupy/default.nix
index 35d39fed9a6f..f96b3e720e0e 100644
--- a/pkgs/development/python-modules/accupy/default.nix
+++ b/pkgs/development/python-modules/accupy/default.nix
@@ -14,6 +14,7 @@
   pytestCheckHook,
   matplotlib,
   dufte,
+  tmpdirAsHomeHook,
   perfplot,
 }:
 
@@ -49,6 +50,7 @@ buildPythonPackage rec {
     pytestCheckHook
     matplotlib
     dufte
+    tmpdirAsHomeHook
   ];
 
   postConfigure = ''
@@ -56,10 +58,6 @@ buildPythonPackage rec {
       --replace-fail "/usr/include/eigen3/" "${eigen}/include/eigen3/"
   '';
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
-
   # This variable is needed to suppress the "Trace/BPT trap: 5" error in Darwin's checkPhase.
   # Not sure of the details, but we can avoid it by changing the matplotlib backend during testing.
   env.MPLBACKEND = lib.optionalString stdenv.hostPlatform.isDarwin "Agg";
diff --git a/pkgs/development/python-modules/aeppl/default.nix b/pkgs/development/python-modules/aeppl/default.nix
index 62067166d5df..3346babf0646 100644
--- a/pkgs/development/python-modules/aeppl/default.nix
+++ b/pkgs/development/python-modules/aeppl/default.nix
@@ -9,6 +9,7 @@
   scipy,
   numdifftools,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -36,12 +37,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     numdifftools
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   pythonImportsCheck = [ "aeppl" ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/aesara/default.nix b/pkgs/development/python-modules/aesara/default.nix
index d74c96288335..fc29a6cc32a9 100644
--- a/pkgs/development/python-modules/aesara/default.nix
+++ b/pkgs/development/python-modules/aesara/default.nix
@@ -20,6 +20,7 @@
   pythonAtLeast,
   pythonOlder,
   scipy,
+  tmpdirAsHomeHook,
   typing-extensions,
 }:
 
@@ -38,6 +39,10 @@ buildPythonPackage rec {
     hash = "sha256-V34uP50TfH6cLU7nWOx+8oXY1QawtaoIaKQpbLnz7eo=";
   };
 
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
+
   build-system = [
     cython
     hatch-vcs
@@ -69,10 +74,6 @@ buildPythonPackage rec {
       --replace-fail "hatch-vcs >=0.3.0,<0.4.0" "hatch-vcs"
   '';
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "aesara" ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/aiodhcpwatcher/default.nix b/pkgs/development/python-modules/aiodhcpwatcher/default.nix
index f7fde19dc644..ccde2dfc5ada 100644
--- a/pkgs/development/python-modules/aiodhcpwatcher/default.nix
+++ b/pkgs/development/python-modules/aiodhcpwatcher/default.nix
@@ -12,6 +12,7 @@
   # tests
   pytest-asyncio,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -37,12 +38,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   pythonImportsCheck = [ "aiodhcpwatcher" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/aiogithubapi/default.nix b/pkgs/development/python-modules/aiogithubapi/default.nix
index 7104ef0bbbdd..c59584cb32b1 100644
--- a/pkgs/development/python-modules/aiogithubapi/default.nix
+++ b/pkgs/development/python-modules/aiogithubapi/default.nix
@@ -9,6 +9,7 @@
   poetry-core,
   pytest-asyncio,
   pytestCheckHook,
+  tmpdirAsHomeHook,
   pythonOlder,
   sigstore,
 }:
@@ -51,13 +52,12 @@ buildPythonPackage rec {
     aresponses
     pytest-asyncio
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   pytestFlagsArray = [ "--asyncio-mode=auto" ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
-
     # Need sigstore is an optional dependencies and need <2
     rm -rf tests/test_helper.py
   '';
diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index 5d8ae4defe57..7a9fa0750c64 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -40,6 +40,7 @@
   pytestCheckHook,
   python-on-whales,
   re-assert,
+  tmpdirAsHomeHook,
   trustme,
 }:
 
@@ -105,6 +106,7 @@ buildPythonPackage rec {
     pytestCheckHook
     python-on-whales
     re-assert
+    tmpdirAsHomeHook
     trustme
   ];
 
@@ -135,8 +137,6 @@ buildPythonPackage rec {
       # aiohttp in current folder shadows installed version
       rm -r aiohttp
       touch tests/data.unknown_mime_type # has to be modified after 1 Jan 1990
-
-      export HOME=$(mktemp -d)
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # Work around "OSError: AF_UNIX path too long"
diff --git a/pkgs/development/python-modules/aiorun/default.nix b/pkgs/development/python-modules/aiorun/default.nix
index 57f8f5acdc91..90d5b385e5bd 100644
--- a/pkgs/development/python-modules/aiorun/default.nix
+++ b/pkgs/development/python-modules/aiorun/default.nix
@@ -32,10 +32,6 @@ buildPythonPackage rec {
     uvloop
   ];
 
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
-
   pythonImportsCheck = [ "aiorun" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index 16e9924ef09f..3a316c33155f 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -17,6 +17,12 @@
   flaky,
   pytest-mock,
   pytestCheckHook,
+  tmpdirAsHomeHook,
+  pyyaml,
+  setuptools,
+  setuptools-scm,
+  subprocess-tee,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -42,7 +48,6 @@ buildPythonPackage rec {
   ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     substituteInPlace test/test_runtime.py \
       --replace-fail "printenv" "${lib.getExe' coreutils "printenv"}"
   '';
@@ -52,6 +57,7 @@ buildPythonPackage rec {
     flaky
     pytest-mock
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/ansible-runner/default.nix b/pkgs/development/python-modules/ansible-runner/default.nix
index 073ca70b75ee..b51573e63d94 100644
--- a/pkgs/development/python-modules/ansible-runner/default.nix
+++ b/pkgs/development/python-modules/ansible-runner/default.nix
@@ -26,6 +26,13 @@
   pytest-xdist,
   pytestCheckHook,
   versionCheckHook,
+  pythonOlder,
+  python-daemon,
+  pyyaml,
+  setuptools,
+  setuptools-scm,
+  addBinToPathHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -58,6 +65,7 @@ buildPythonPackage rec {
   ] ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     ansible-core # required to place ansible CLI onto the PATH in tests
     glibcLocales
     mock
@@ -67,12 +75,13 @@ buildPythonPackage rec {
     pytest-xdist
     pytestCheckHook
     versionCheckHook
+    mock
+    openssh
+    tmpdirAsHomeHook
   ];
   versionCheckProgramArg = [ "--version" ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
-    export PATH="$PATH:$out/bin";
     # avoid coverage flags
     rm pytest.ini
   '';
diff --git a/pkgs/development/python-modules/ansible-vault-rw/default.nix b/pkgs/development/python-modules/ansible-vault-rw/default.nix
index 1a772b3c639f..9daa598fac6a 100644
--- a/pkgs/development/python-modules/ansible-vault-rw/default.nix
+++ b/pkgs/development/python-modules/ansible-vault-rw/default.nix
@@ -11,6 +11,7 @@
 
   # tests
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -28,16 +29,13 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ ansible-core ];
 
-  # Otherwise tests will fail to create directory
-  # Permission denied: '/homeless-shelter'
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   # no tests in sdist, no 2.1.0 tag on git
   doCheck = false;
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    tmpdirAsHomeHook
+    pytestCheckHook
+  ];
 
   meta = with lib; {
     description = "This project aim to R/W an ansible-vault yaml file";
diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 637e410f36f7..49064b38abc8 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -6,6 +6,7 @@
   installShellFiles,
   docutils,
   setuptools,
+  tmpdirAsHomeHook,
   ansible,
   cryptography,
   importlib-resources,
@@ -53,6 +54,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     installShellFiles
     docutils
+    tmpdirAsHomeHook
   ];
 
   build-system = [ setuptools ];
@@ -87,7 +89,6 @@ buildPythonPackage rec {
   pythonRelaxDeps = lib.optionals (pythonOlder "3.10") [ "importlib-resources" ];
 
   postInstall = ''
-    export HOME="$(mktemp -d)"
     packaging/cli-doc/build.py man --output-dir=man
     installManPage man/*
   '';
diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index 963658e6d712..d7da03057a00 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -17,6 +17,7 @@
   semver,
   setuptools,
   tabulate,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -57,12 +58,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   disabledTests = [
     # Tests require network access
     "test_bulk_search"
diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
index abd1f5b5cc43..713ab1275519 100644
--- a/pkgs/development/python-modules/apptools/default.nix
+++ b/pkgs/development/python-modules/apptools/default.nix
@@ -10,6 +10,7 @@
   pythonOlder,
   setuptools,
   tables,
+  tmpdirAsHomeHook,
   traits,
   traitsui,
 }:
@@ -46,11 +47,10 @@ buildPythonPackage rec {
     preferences = [ configobj ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (lib.attrValues optional-dependencies);
-
-  preCheck = ''
-    export HOME=$TMP
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "apptools" ];
 
diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
index 0ff14b8ba71e..35567846f2a8 100644
--- a/pkgs/development/python-modules/arelle/default.nix
+++ b/pkgs/development/python-modules/arelle/default.nix
@@ -40,6 +40,7 @@
 
   pytestCheckHook,
   boto3,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -120,12 +121,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     boto3
+    tmpdirAsHomeHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTestPaths =
     [
       "tests/integration_tests"
diff --git a/pkgs/development/python-modules/argilla/default.nix b/pkgs/development/python-modules/argilla/default.nix
index 553576e479f6..feffd8a58f88 100644
--- a/pkgs/development/python-modules/argilla/default.nix
+++ b/pkgs/development/python-modules/argilla/default.nix
@@ -54,6 +54,7 @@
   spacy,
   sqlalchemy,
   tqdm,
+  tmpdirAsHomeHook,
   transformers,
   typer,
   uvicorn,
@@ -169,15 +170,12 @@ buildPythonPackage rec {
   # Still quite a bit of optional dependencies missing
   doCheck = false;
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mock
     pytest-asyncio
     factory-boy
+    tmpdirAsHomeHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   disabledTestPaths = [ "tests/server/datasets/test_dao.py" ];
diff --git a/pkgs/development/python-modules/aria2p/default.nix b/pkgs/development/python-modules/aria2p/default.nix
index 8768cf951fe1..f3de60f93ae2 100644
--- a/pkgs/development/python-modules/aria2p/default.nix
+++ b/pkgs/development/python-modules/aria2p/default.nix
@@ -18,6 +18,7 @@
   pytest-xdist,
   pytestCheckHook,
   responses,
+  tmpdirAsHomeHook,
   uvicorn,
 }:
 
@@ -52,10 +53,6 @@ buildPythonPackage rec {
     ];
   };
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   nativeCheckInputs = [
     aria2
     fastapi
@@ -63,6 +60,7 @@ buildPythonPackage rec {
     pytestCheckHook
     responses
     psutil
+    tmpdirAsHomeHook
     uvicorn
   ] ++ optional-dependencies.tui;
 
diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index 5388b5abfc1a..9bebb122c3d0 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -32,6 +32,7 @@
   pyro-ppl,
   #, pystan (not packaged)
   pytestCheckHook,
+  tmpdirAsHomeHook,
   torchvision,
   zarr,
 }:
@@ -78,14 +79,11 @@ buildPythonPackage rec {
     pyro-ppl
     # pystan (not packaged)
     pytestCheckHook
+    tmpdirAsHomeHook
     torchvision
     zarr
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   pytestFlagsArray = [ "arviz/tests/base_tests/" ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/asdf-astropy/default.nix b/pkgs/development/python-modules/asdf-astropy/default.nix
index 47e42cee8738..d3f68fd947db 100644
--- a/pkgs/development/python-modules/asdf-astropy/default.nix
+++ b/pkgs/development/python-modules/asdf-astropy/default.nix
@@ -15,6 +15,7 @@
   scipy,
   setuptools-scm,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -50,14 +51,11 @@ buildPythonPackage rec {
     pytest-astropy
     pytestCheckHook
     scipy
+    tmpdirAsHomeHook
   ];
 
   pythonImportsCheck = [ "asdf_astropy" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   meta = with lib; {
     description = "Extension library for ASDF to provide support for Astropy";
     homepage = "https://github.com/astropy/asdf-astropy";
diff --git a/pkgs/development/python-modules/aspell-python/default.nix b/pkgs/development/python-modules/aspell-python/default.nix
index 3f66a9a2bf5d..7486ae29ee0c 100644
--- a/pkgs/development/python-modules/aspell-python/default.nix
+++ b/pkgs/development/python-modules/aspell-python/default.nix
@@ -8,6 +8,7 @@
   pytestCheckHook,
   pythonAtLeast,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -28,11 +29,13 @@ buildPythonPackage rec {
 
   buildInputs = [ aspell ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   preCheck = ''
     export ASPELL_CONF="dict-dir ${aspellDicts.en}/lib/aspell"
-    export HOME=$(mktemp -d)
   '';
 
   pytestFlagsArray = [ "test/unittests.py" ];
diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index 4f5586f9aa21..04fab40436a6 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -17,7 +17,7 @@
   pyerfa,
   pyyaml,
 
-  # optional-depedencies
+  # optional-dependencies
   scipy,
   matplotlib,
   ipython,
@@ -47,7 +47,7 @@
   pytest-astropy-header,
   pytest-astropy,
   threadpoolctl,
-
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -126,6 +126,7 @@ buildPythonPackage rec {
     pytest-astropy-header
     pytest-astropy
     threadpoolctl
+    tmpdirAsHomeHook
   ] ++ optional-dependencies.recommended;
 
   pythonImportsCheck = [ "astropy" ];
@@ -136,7 +137,6 @@ buildPythonPackage rec {
   # https://github.com/astropy/astropy/issues/15316#issuecomment-1722190547
   preCheck = ''
     cd "$out"
-    export HOME="$(mktemp -d)"
     export OMP_NUM_THREADS=$(( $NIX_BUILD_CORES / 4 ))
   '';
 
diff --git a/pkgs/development/python-modules/astroquery/default.nix b/pkgs/development/python-modules/astroquery/default.nix
index 7988d75a9044..9504ef821fb8 100644
--- a/pkgs/development/python-modules/astroquery/default.nix
+++ b/pkgs/development/python-modules/astroquery/default.nix
@@ -18,6 +18,7 @@
   astropy-helpers,
   setuptools,
   isPy3k,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -51,7 +52,10 @@ buildPythonPackage rec {
     substituteInPlace setup.cfg --replace "auto_use = True" "auto_use = False"
   '';
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   checkInputs = [
     matplotlib
@@ -71,7 +75,6 @@ buildPythonPackage rec {
   # Tests must be run in the build directory. The tests create files
   # in $HOME/.astropy so we need to set HOME to $TMPDIR.
   preCheck = ''
-    export HOME=$TMPDIR
     cd build/lib
   '';
 
diff --git a/pkgs/development/python-modules/async-dns/default.nix b/pkgs/development/python-modules/async-dns/default.nix
index cbc8f15ed210..e23559c5510c 100644
--- a/pkgs/development/python-modules/async-dns/default.nix
+++ b/pkgs/development/python-modules/async-dns/default.nix
@@ -5,6 +5,7 @@
   poetry-core,
   python,
   pythonOlder,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -22,11 +23,16 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ poetry-core ];
 
+  nativeCheckInputs = [
+    tmpdirAsHomeHook
+  ];
+
   checkPhase = ''
-    export HOME=$TMPDIR
+    runHook preCheck
     # Test needs network access
     rm -r tests/resolver
     ${python.interpreter} -m unittest
+    runHook postCheck
   '';
 
   pythonImportsCheck = [ "async_dns" ];
diff --git a/pkgs/development/python-modules/aw-client/default.nix b/pkgs/development/python-modules/aw-client/default.nix
index bec43cbf2dbe..acff2a68efd1 100644
--- a/pkgs/development/python-modules/aw-client/default.nix
+++ b/pkgs/development/python-modules/aw-client/default.nix
@@ -11,6 +11,7 @@
   tabulate,
   typing-extensions,
   pytestCheckHook,
+  tmpdirAsHomeHook,
   gitUpdater,
 }:
 
@@ -41,17 +42,15 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   # Only run this test, the others are integration tests that require
   # an instance of aw-server running in order to function.
   pytestFlagsArray = [ "tests/test_requestqueue.py" ];
 
-  preCheck = ''
-    # Fake home folder for tests that write to $HOME
-    export HOME="$TMPDIR"
-  '';
-
   pythonImportsCheck = [ "aw_client" ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
diff --git a/pkgs/development/python-modules/aw-core/default.nix b/pkgs/development/python-modules/aw-core/default.nix
index 591c862597d5..c602451d7ab5 100644
--- a/pkgs/development/python-modules/aw-core/default.nix
+++ b/pkgs/development/python-modules/aw-core/default.nix
@@ -14,6 +14,7 @@
   deprecation,
   timeslot,
   pytestCheckHook,
+  tmpdirAsHomeHook,
   gitUpdater,
 }:
 
@@ -53,12 +54,10 @@ buildPythonPackage rec {
     "platformdirs"
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    # Fake home folder for tests that write to $HOME
-    export HOME="$TMPDIR"
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "aw_core" ];
 
diff --git a/pkgs/development/python-modules/aws-adfs/default.nix b/pkgs/development/python-modules/aws-adfs/default.nix
index ea09c20e51c0..6a3c80da1f79 100644
--- a/pkgs/development/python-modules/aws-adfs/default.nix
+++ b/pkgs/development/python-modules/aws-adfs/default.nix
@@ -14,6 +14,7 @@
   pythonOlder,
   requests,
   requests-kerberos,
+  tmpdirAsHomeHook,
   toml,
 }:
 
@@ -54,13 +55,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    tmpdirAsHomeHook
     toml
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   pythonImportsCheck = [ "aws_adfs" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index a71d435f862b..2f2fa0654a65 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -19,6 +19,7 @@
   blackjax,
   numpyro,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -58,12 +59,9 @@ buildPythonPackage rec {
     blackjax
     numpyro
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests =
     [
       # Tests require network access
diff --git a/pkgs/development/python-modules/basemap/default.nix b/pkgs/development/python-modules/basemap/default.nix
index 0551f450c4e7..a1c64297510c 100644
--- a/pkgs/development/python-modules/basemap/default.nix
+++ b/pkgs/development/python-modules/basemap/default.nix
@@ -12,6 +12,7 @@
   pyshp,
   python,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -53,10 +54,15 @@ buildPythonPackage rec {
   # test have various problems including requiring internet connection, permissions issues, problems with latest version of pillow
   doCheck = false;
 
+  nativeCheckInputs = [
+    tmpdirAsHomeHook
+  ];
+
   checkPhase = ''
+    runHook preCheck
     cd ../../examples
-    export HOME=$TEMPDIR
     ${python.interpreter} run_all.py
+    runHook postCheck
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/bash-kernel/default.nix b/pkgs/development/python-modules/bash-kernel/default.nix
index 0df270f8a2b7..741167c5396d 100644
--- a/pkgs/development/python-modules/bash-kernel/default.nix
+++ b/pkgs/development/python-modules/bash-kernel/default.nix
@@ -8,6 +8,7 @@
   pexpect,
   bashInteractive,
   substituteAll,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -28,17 +29,16 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [ flit-core ];
+  nativeBuildInputs = [
+    flit-core
+    tmpdirAsHomeHook
+  ];
 
   propagatedBuildInputs = [
     ipykernel
     pexpect
   ];
 
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
-
   postInstall = ''
     ${python.pythonOnBuildForHost.interpreter} -m bash_kernel.install --prefix $out
   '';
diff --git a/pkgs/development/python-modules/bc-detect-secrets/default.nix b/pkgs/development/python-modules/bc-detect-secrets/default.nix
index a2b71972dbaa..b82615fd5597 100644
--- a/pkgs/development/python-modules/bc-detect-secrets/default.nix
+++ b/pkgs/development/python-modules/bc-detect-secrets/default.nix
@@ -12,6 +12,7 @@
   requests,
   responses,
   setuptools,
+  tmpdirAsHomeHook,
   unidiff,
 }:
 
@@ -47,12 +48,9 @@ buildPythonPackage rec {
     pkgs.gitMinimal
     pytestCheckHook
     responses
+    tmpdirAsHomeHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   disabledTests = [
     # Tests are failing for various reasons (missing git repo, missing test data, etc.)
     "test_baseline_filters_out_known_secrets"
diff --git a/pkgs/development/python-modules/biopython/default.nix b/pkgs/development/python-modules/biopython/default.nix
index 051f66845dec..6b5ed659f65b 100644
--- a/pkgs/development/python-modules/biopython/default.nix
+++ b/pkgs/development/python-modules/biopython/default.nix
@@ -5,6 +5,7 @@
   pythonOlder,
   setuptools,
   numpy,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -31,10 +32,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "Bio" ];
 
+  nativeCheckInputs = [
+    tmpdirAsHomeHook
+  ];
+
   checkPhase = ''
     runHook preCheck
 
-    export HOME=$(mktemp -d)
     cd Tests
     python run_tests.py --offline
 
diff --git a/pkgs/development/python-modules/birch/default.nix b/pkgs/development/python-modules/birch/default.nix
index 772ab25109e4..ddffa80d39f9 100644
--- a/pkgs/development/python-modules/birch/default.nix
+++ b/pkgs/development/python-modules/birch/default.nix
@@ -8,6 +8,7 @@
   pytestCheckHook,
   pytest-cov-stub,
   pyyaml,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -52,12 +53,9 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-cov-stub
     pyyaml
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
   meta = with lib; {
     description = "Simple hierarchical configuration for Python packages";
     homepage = "https://github.com/shaypal5/birch";
diff --git a/pkgs/development/python-modules/boiboite-opener-framework/default.nix b/pkgs/development/python-modules/boiboite-opener-framework/default.nix
index c35da5090118..e0c2b55bde58 100644
--- a/pkgs/development/python-modules/boiboite-opener-framework/default.nix
+++ b/pkgs/development/python-modules/boiboite-opener-framework/default.nix
@@ -7,6 +7,7 @@
   pythonOlder,
   scapy,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -32,11 +33,10 @@ buildPythonPackage rec {
     scapy
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   # Race condition, https://github.com/secdev/scapy/pull/4558
   # pythonImportsCheck = [ "bof" ];
diff --git a/pkgs/development/python-modules/brian2/default.nix b/pkgs/development/python-modules/brian2/default.nix
index 24b3bf9e6354..f787738b8825 100644
--- a/pkgs/development/python-modules/brian2/default.nix
+++ b/pkgs/development/python-modules/brian2/default.nix
@@ -15,6 +15,7 @@
   python,
   scipy,
   fetchpatch,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -59,12 +60,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest
     pytest-xdist
+    tmpdirAsHomeHook
   ];
 
   checkPhase = ''
     runHook preCheck
-    # Cython cache lies in home directory
-    export HOME=$(mktemp -d)
     cd $HOME && ${python.interpreter} -c "import brian2;assert brian2.test()"
     runHook postCheck
   '';
diff --git a/pkgs/development/python-modules/cachier/default.nix b/pkgs/development/python-modules/cachier/default.nix
index dc6371f50c5c..3e3edd4da467 100644
--- a/pkgs/development/python-modules/cachier/default.nix
+++ b/pkgs/development/python-modules/cachier/default.nix
@@ -14,6 +14,7 @@
   pymongo-inmemory,
   pandas,
   birch,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -34,6 +35,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     setuptools
+    tmpdirAsHomeHook
   ];
 
   dependencies = [
@@ -72,10 +74,6 @@ buildPythonPackage rec {
     "test_pickle_being_calculated"
   ];
 
-  preBuild = ''
-    export HOME="$(mktemp -d)"
-  '';
-
   pythonImportsCheck = [ "cachier" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
index 104adf729968..fb25d67302be 100644
--- a/pkgs/development/python-modules/cartopy/default.nix
+++ b/pkgs/development/python-modules/cartopy/default.nix
@@ -20,6 +20,7 @@
   scipy,
   setuptools-scm,
   shapely,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -70,11 +71,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-mpl
     pytestCheckHook
+    tmpdirAsHomeHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   preCheck = ''
     export FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf
-    export HOME=$TMPDIR
   '';
 
   pytestFlagsArray = [
diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index 5ad23b111c49..cb212b576c5b 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -21,6 +21,7 @@
   twisted,
   setuptools,
   distutils,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -55,6 +56,7 @@ buildPythonPackage rec {
     pytz
     pyyaml
     sure
+    tmpdirAsHomeHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   # This is used to determine the version of cython that can be used
@@ -72,7 +74,6 @@ buildPythonPackage rec {
       # increase tolerance for time-based test
       substituteInPlace tests/unit/io/utils.py --replace 'delta=.15' 'delta=.3'
 
-      export HOME=$(mktemp -d)
       # cythonize this before we hide the source dir as it references
       # one of its files
       cythonize -i tests/unit/cython/types_testhelper.pyx
diff --git a/pkgs/development/python-modules/cattrs/default.nix b/pkgs/development/python-modules/cattrs/default.nix
index f0f94f4674f1..7b3bff781014 100644
--- a/pkgs/development/python-modules/cattrs/default.nix
+++ b/pkgs/development/python-modules/cattrs/default.nix
@@ -19,6 +19,7 @@
   pythonAtLeast,
   pythonOlder,
   pyyaml,
+  tmpdirAsHomeHook,
   tomlkit,
   typing-extensions,
   ujson,
@@ -77,6 +78,7 @@ buildPythonPackage rec {
     pytest-xdist
     pytestCheckHook
     pyyaml
+    tmpdirAsHomeHook
     tomlkit
     typing-extensions
     ujson
@@ -90,10 +92,6 @@ buildPythonPackage rec {
       --replace-fail "from orjson import loads as orjson_loads" ""
   '';
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   disabledTestPaths = [
     # Don't run benchmarking tests
     "bench"
diff --git a/pkgs/development/python-modules/censys/default.nix b/pkgs/development/python-modules/censys/default.nix
index e06a37721a53..7dcae7a166bf 100644
--- a/pkgs/development/python-modules/censys/default.nix
+++ b/pkgs/development/python-modules/censys/default.nix
@@ -14,6 +14,7 @@
   requests-mock,
   responses,
   rich,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -53,6 +54,7 @@ buildPythonPackage rec {
     pytestCheckHook
     requests-mock
     responses
+    tmpdirAsHomeHook
   ];
 
   pythonRelaxDeps = [
@@ -61,12 +63,6 @@ buildPythonPackage rec {
     "rich"
   ];
 
-  # The tests want to write a configuration file
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    mkdir -p $HOME
-  '';
-
   pythonImportsCheck = [ "censys" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/chart-studio/default.nix b/pkgs/development/python-modules/chart-studio/default.nix
index b850ed89301e..a1d8a62cfbfe 100644
--- a/pkgs/development/python-modules/chart-studio/default.nix
+++ b/pkgs/development/python-modules/chart-studio/default.nix
@@ -8,6 +8,7 @@
   retrying,
   setuptools,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -37,12 +38,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     mock
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   # most tests talk to a network service, so only run ones that don't do that.
   pytestFlagsArray = [
     "chart_studio/tests/test_core"
diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index e10e42a6d22b..48c386eb625b 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -42,6 +42,7 @@
   setuptools-scm,
   setuptools,
   tenacity,
+  tmpdirAsHomeHook,
   tokenizers,
   tqdm,
   typer,
@@ -130,6 +131,7 @@ buildPythonPackage rec {
     psutil
     pytest-asyncio
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   pythonImportsCheck = [ "chromadb" ];
@@ -142,7 +144,6 @@ buildPythonPackage rec {
 
   preCheck = ''
     (($(ulimit -n) < 1024)) && ulimit -n 1024
-    export HOME=$(mktemp -d)
   '';
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/clarifai/default.nix b/pkgs/development/python-modules/clarifai/default.nix
index 911a92ea5479..1f89683a7784 100644
--- a/pkgs/development/python-modules/clarifai/default.nix
+++ b/pkgs/development/python-modules/clarifai/default.nix
@@ -18,6 +18,7 @@
   setuptools,
   tabulate,
   tqdm,
+  tmpdirAsHomeHook,
   tritonclient,
 }:
 
@@ -62,11 +63,10 @@ buildPythonPackage rec {
     all = [ pycocotools ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   disabledTests = [
     # Test requires network access and API key
diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
index c3a42ba67925..5bac977a6cc9 100644
--- a/pkgs/development/python-modules/cle/default.nix
+++ b/pkgs/development/python-modules/cle/default.nix
@@ -12,6 +12,7 @@
   pyvex,
   setuptools,
   sortedcontainers,
+  tmpdirAsHomeHook,
 }:
 
 let
@@ -52,11 +53,13 @@ buildPythonPackage rec {
     sortedcontainers
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   # Place test binaries in the right location (location is hard-coded in the tests)
   preCheck = ''
-    export HOME=$TMPDIR
     cp -r ${binaries} $HOME/binaries
   '';
 
diff --git a/pkgs/development/python-modules/cleanvision/default.nix b/pkgs/development/python-modules/cleanvision/default.nix
index 806a9c03060f..9790740f4b06 100644
--- a/pkgs/development/python-modules/cleanvision/default.nix
+++ b/pkgs/development/python-modules/cleanvision/default.nix
@@ -21,6 +21,7 @@
   datasets,
   psutil,
   pytestCheckHook,
+  tmpdirAsHomeHook,
   torchvision,
 }:
 
@@ -55,13 +56,10 @@ buildPythonPackage rec {
     datasets
     psutil
     pytestCheckHook
+    tmpdirAsHomeHook
     torchvision
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     # Requires accessing s3 (online)
     "test_s3_dataset"
diff --git a/pkgs/development/python-modules/click-shell/default.nix b/pkgs/development/python-modules/click-shell/default.nix
index b51163716e5f..0409215dd160 100644
--- a/pkgs/development/python-modules/click-shell/default.nix
+++ b/pkgs/development/python-modules/click-shell/default.nix
@@ -5,6 +5,7 @@
   click,
   pytestCheckHook,
   pytest-click,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -25,12 +26,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-click
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   pythonImportsCheck = [ "click_shell" ];
 
-  preCheck = "export HOME=$(mktemp -d)";
-
   meta = with lib; {
     description = "Extension to click that easily turns your click app into a shell utility";
     longDescription = ''
diff --git a/pkgs/development/python-modules/cltk/default.nix b/pkgs/development/python-modules/cltk/default.nix
index 7635ace28648..e7f4a6838bf7 100644
--- a/pkgs/development/python-modules/cltk/default.nix
+++ b/pkgs/development/python-modules/cltk/default.nix
@@ -25,6 +25,7 @@
 
   # tests
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 buildPythonPackage rec {
   pname = "cltk";
@@ -73,12 +74,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   # Most of tests fail as they require local files to be present and also internet access
   doCheck = false;
 
diff --git a/pkgs/development/python-modules/cmdstanpy/default.nix b/pkgs/development/python-modules/cmdstanpy/default.nix
index c03c2cf8403c..0e4e802ed964 100644
--- a/pkgs/development/python-modules/cmdstanpy/default.nix
+++ b/pkgs/development/python-modules/cmdstanpy/default.nix
@@ -12,6 +12,7 @@
   xarray,
   pytestCheckHook,
   stdenv,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -55,11 +56,10 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "stanio" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.all;
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ] ++ optional-dependencies.all;
 
   disabledTestPaths = [
     # No need to test these when using Nix
diff --git a/pkgs/development/python-modules/colorcet/default.nix b/pkgs/development/python-modules/colorcet/default.nix
index b335897207fc..bc3e0790bd29 100644
--- a/pkgs/development/python-modules/colorcet/default.nix
+++ b/pkgs/development/python-modules/colorcet/default.nix
@@ -8,6 +8,7 @@
   pyct,
   pytest-mpl,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -33,10 +34,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-mpl
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     mkdir -p $HOME/.config/matplotlib
     echo "backend: ps" > $HOME/.config/matplotlib/matplotlibrc
     ln -s $HOME/.config/matplotlib $HOME/.matplotlib
diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
index 867b03e2c1b4..00cbbc87026b 100644
--- a/pkgs/development/python-modules/commitizen/default.nix
+++ b/pkgs/development/python-modules/commitizen/default.nix
@@ -27,6 +27,7 @@
   pytest-regressions,
   pytest7CheckHook,
   deprecated,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -75,6 +76,7 @@ buildPythonPackage rec {
     pytest-mock
     pytest-regressions
     pytest7CheckHook
+    tmpdirAsHomeHook
   ];
 
   pythonImportsCheck = [ "commitizen" ];
@@ -82,8 +84,6 @@ buildPythonPackage rec {
   # The tests require a functional git installation
   # which requires a valid HOME directory.
   preCheck = ''
-    export HOME="$(mktemp -d)"
-
     git config --global user.name "Nix Builder"
     git config --global user.email "nix-builder@nixos.org"
     git init .
diff --git a/pkgs/development/python-modules/compressai/default.nix b/pkgs/development/python-modules/compressai/default.nix
index a3b4e3238d79..4ee74cdd2d22 100644
--- a/pkgs/development/python-modules/compressai/default.nix
+++ b/pkgs/development/python-modules/compressai/default.nix
@@ -25,6 +25,7 @@
   # tests
   plotly,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -70,15 +71,14 @@ buildPythonPackage rec {
   ];
 
   preCheck = ''
-    # We have to delete the source because otherwise it is used intead the installed package.
+    # We have to delete the source because otherwise it is used instead the installed package.
     rm -rf compressai
-
-    export HOME=$(mktemp -d)
   '';
 
   nativeCheckInputs = [
     plotly
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/cookiecutter/default.nix b/pkgs/development/python-modules/cookiecutter/default.nix
index d4071552f112..044916fa2b9c 100644
--- a/pkgs/development/python-modules/cookiecutter/default.nix
+++ b/pkgs/development/python-modules/cookiecutter/default.nix
@@ -9,7 +9,7 @@
   pytest-cov-stub,
   pytest-mock,
   freezegun,
-  git,
+  gitMinimal,
   jinja2,
   binaryornot,
   click,
@@ -19,6 +19,7 @@
   pyyaml,
   arrow,
   rich,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -48,7 +49,8 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytest-mock
     freezegun
-    git
+    gitMinimal
+    tmpdirAsHomeHook
   ];
 
   dependencies = [
@@ -65,10 +67,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "cookiecutter.main" ];
 
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
   disabledTests = [
     # messes with $PYTHONPATH
     "test_should_invoke_main"
diff --git a/pkgs/development/python-modules/craft-application/default.nix b/pkgs/development/python-modules/craft-application/default.nix
index 14ddeebae157..be8db02a3b9b 100644
--- a/pkgs/development/python-modules/craft-application/default.nix
+++ b/pkgs/development/python-modules/craft-application/default.nix
@@ -26,6 +26,7 @@
   setuptools-scm,
   snap-helpers,
   freezegun,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -78,11 +79,10 @@ buildPythonPackage rec {
     pytest-subprocess
     pytestCheckHook
     responses
+    tmpdirAsHomeHook
   ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
-
     # Tests require access to /etc/os-release, which isn't accessible in
     # the test environment, so create a fake file, and modify the code
     # to look for it.
diff --git a/pkgs/development/python-modules/craft-parts/default.nix b/pkgs/development/python-modules/craft-parts/default.nix
index 528c96a91f84..aed18b2fc21d 100644
--- a/pkgs/development/python-modules/craft-parts/default.nix
+++ b/pkgs/development/python-modules/craft-parts/default.nix
@@ -16,10 +16,11 @@
   requests-mock,
   hypothesis,
   jsonschema,
-  git,
+  gitMinimal,
   squashfsTools,
   setuptools-scm,
   stdenv,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -57,7 +58,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "craft_parts" ];
 
   nativeCheckInputs = [
-    git
+    gitMinimal
     hypothesis
     jsonschema
     pytest-check
@@ -66,14 +67,11 @@ buildPythonPackage rec {
     pytestCheckHook
     requests-mock
     squashfsTools
+    tmpdirAsHomeHook
   ];
 
   pytestFlagsArray = [ "tests/unit" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     # Relies upon paths not present in Nix (like /bin/bash)
     "test_run_builtin_build"
diff --git a/pkgs/development/python-modules/ctranslate2/default.nix b/pkgs/development/python-modules/ctranslate2/default.nix
index da76a4d63dbe..f8c417bd593d 100644
--- a/pkgs/development/python-modules/ctranslate2/default.nix
+++ b/pkgs/development/python-modules/ctranslate2/default.nix
@@ -13,6 +13,7 @@
 
   # tests
   pytestCheckHook,
+  tmpdirAsHomeHook,
   torch,
   transformers,
   wurlitzer,
@@ -50,13 +51,12 @@ buildPythonPackage rec {
     torch
     transformers
     wurlitzer
+    tmpdirAsHomeHook
   ];
 
   preCheck = ''
     # run tests against build result, not sources
     rm -rf ctranslate2
-
-    export HOME=$TMPDIR
   '';
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/cwcwidth/default.nix b/pkgs/development/python-modules/cwcwidth/default.nix
index 75b8b091c39b..0e3022909c89 100644
--- a/pkgs/development/python-modules/cwcwidth/default.nix
+++ b/pkgs/development/python-modules/cwcwidth/default.nix
@@ -5,6 +5,7 @@
   cython,
   pytestCheckHook,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -22,11 +23,11 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
   preCheck = ''
-    # Hack needed to make pytest + cython work
-    # https://github.com/NixOS/nixpkgs/pull/82410#issuecomment-827186298
-    export HOME=$(mktemp -d)
     cp -r $TMP/$sourceRoot/tests $HOME
     pushd $HOME
 
diff --git a/pkgs/development/python-modules/dask-gateway-server/default.nix b/pkgs/development/python-modules/dask-gateway-server/default.nix
index f1aa0dbc6fb3..f1e270c4c061 100644
--- a/pkgs/development/python-modules/dask-gateway-server/default.nix
+++ b/pkgs/development/python-modules/dask-gateway-server/default.nix
@@ -11,6 +11,7 @@
   skein,
   sqlalchemy,
   traitlets,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -29,7 +30,10 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/${pname}";
 
-  nativeBuildInputs = [ go ];
+  nativeBuildInputs = [
+    go
+    tmpdirAsHomeHook
+  ];
 
   propagatedBuildInputs = [
     aiohttp
@@ -48,10 +52,6 @@ buildPythonPackage rec {
     ];
   };
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
-
   # Tests requires cluster for testing
   doCheck = false;
 
diff --git a/pkgs/development/python-modules/dask-yarn/default.nix b/pkgs/development/python-modules/dask-yarn/default.nix
index bcdf1e1cd844..deddfa048348 100644
--- a/pkgs/development/python-modules/dask-yarn/default.nix
+++ b/pkgs/development/python-modules/dask-yarn/default.nix
@@ -11,6 +11,7 @@
   grpcio,
   skein,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -52,11 +53,10 @@ buildPythonPackage rec {
     skein
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "dask_yarn" ];
 
diff --git a/pkgs/development/python-modules/datalad-gooey/default.nix b/pkgs/development/python-modules/datalad-gooey/default.nix
index fcc3fa376330..2459998f399e 100644
--- a/pkgs/development/python-modules/datalad-gooey/default.nix
+++ b/pkgs/development/python-modules/datalad-gooey/default.nix
@@ -14,6 +14,7 @@
   datalad,
   pytestCheckHook,
   pytest-qt,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage {
@@ -41,15 +42,12 @@ buildPythonPackage {
 
   pythonRemoveDeps = [ "applescript" ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   nativeCheckInputs = [
     pytestCheckHook
     pytest-qt
     git
     git-annex
+    tmpdirAsHomeHook
   ];
 
   pythonImportsCheck = [ "datalad_gooey" ];
diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
index f74ba7b70d54..626436143561 100644
--- a/pkgs/development/python-modules/datalad-next/default.nix
+++ b/pkgs/development/python-modules/datalad-next/default.nix
@@ -16,6 +16,7 @@
   unzip,
   versioneer,
   webdavclient3,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -50,10 +51,6 @@ buildPythonPackage rec {
     more-itertools
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   nativeCheckInputs = [
     pytestCheckHook
     webdavclient3
@@ -62,6 +59,7 @@ buildPythonPackage rec {
     datalad
     openssh
     unzip
+    tmpdirAsHomeHook
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index d7e11df94ade..7e294d45a2c0 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -44,6 +44,7 @@
   # tests
   pytest-xdist,
   pytestCheckHook,
+  tmpdirAsHomeHook,
   p7zip,
   curl,
   httpretty,
@@ -125,10 +126,6 @@ buildPythonPackage rec {
     wrapProgram $out/bin/datalad --prefix PYTHONPATH : "$PYTHONPATH"
   '';
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   # tests depend on apps in $PATH which only will get installed after the test
   disabledTests = [
     # No such file or directory: 'datalad'
@@ -228,6 +225,7 @@ buildPythonPackage rec {
     git-annex
     curl
     httpretty
+    tmpdirAsHomeHook
   ];
 
   pytestFlagsArray = [
diff --git a/pkgs/development/python-modules/datashader/default.nix b/pkgs/development/python-modules/datashader/default.nix
index 7940e62cb371..796dc44c3eb1 100644
--- a/pkgs/development/python-modules/datashader/default.nix
+++ b/pkgs/development/python-modules/datashader/default.nix
@@ -22,6 +22,7 @@
   nbconvert,
   pytest-xdist,
   netcdf4,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -59,6 +60,7 @@ buildPythonPackage rec {
     fastparquet
     nbconvert
     netcdf4
+    tmpdirAsHomeHook
   ];
 
   # The complete extra is for usage with conda, which we
@@ -69,10 +71,6 @@ buildPythonPackage rec {
       --replace "xarray >=0.9.6" "xarray"
   '';
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   pytestFlagsArray = [ "datashader" ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
index 2ee14891dbda..3a837b8511bf 100644
--- a/pkgs/development/python-modules/dateparser/default.nix
+++ b/pkgs/development/python-modules/dateparser/default.nix
@@ -18,6 +18,7 @@
   parsel,
   requests,
   ruamel-yaml,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -60,12 +61,9 @@ buildPythonPackage rec {
     parsel
     requests
     ruamel-yaml
+    tmpdirAsHomeHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  preCheck = ''
-    export HOME="$TEMPDIR"
-  '';
-
   # Upstream only runs the tests in tests/ in CI, others use git clone
   pytestFlagsArray = [ "tests" ];
 
diff --git a/pkgs/development/python-modules/deepwave/default.nix b/pkgs/development/python-modules/deepwave/default.nix
index 56b9765686e8..bccfdf6b3702 100644
--- a/pkgs/development/python-modules/deepwave/default.nix
+++ b/pkgs/development/python-modules/deepwave/default.nix
@@ -9,6 +9,7 @@
   pybind11,
   pytest-xdist,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 let
@@ -40,14 +41,9 @@ buildPythonPackage rec {
     rm tmp
   '';
 
-  # The source files are compiled at runtime and cached at the
-  # $HOME/.cache folder, so for the check phase it is needed to
-  # have a temporary home. This is also the reason ninja is not
-  # needed at the nativeBuildInputs, since it will only be used
-  # at runtime.
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
 
   propagatedBuildInputs = [
     torch
diff --git a/pkgs/development/python-modules/detect-secrets/default.nix b/pkgs/development/python-modules/detect-secrets/default.nix
index d7ce89ac8412..e017eb2ab6d5 100644
--- a/pkgs/development/python-modules/detect-secrets/default.nix
+++ b/pkgs/development/python-modules/detect-secrets/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   gibberish-detector,
   mock,
-  pkgs,
+  gitMinimal,
   pyahocorasick,
   pytest7CheckHook,
   pythonOlder,
@@ -12,6 +12,7 @@
   requests,
   responses,
   unidiff,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -41,13 +42,10 @@ buildPythonPackage rec {
     pytest7CheckHook
     responses
     unidiff
-    pkgs.gitMinimal
+    gitMinimal
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   disabledTests = [
     # Tests are failing for various reasons. Needs to be adjusted with the next update
     "test_basic"
diff --git a/pkgs/development/python-modules/dfdiskcache/default.nix b/pkgs/development/python-modules/dfdiskcache/default.nix
index 600818090024..d9ab855bff46 100644
--- a/pkgs/development/python-modules/dfdiskcache/default.nix
+++ b/pkgs/development/python-modules/dfdiskcache/default.nix
@@ -7,6 +7,7 @@
   simplesqlite,
   typing-extensions,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -29,12 +30,10 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  preCheck = ''
-    # Needed for Permission denied: '/homeless-shelter'
-    export HOME=$(mktemp -d)
-  '';
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
   pythonImportsCheck = [ "dfdiskcache" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
index 1c042fef1c92..18b0c5e1079b 100644
--- a/pkgs/development/python-modules/diffusers/default.nix
+++ b/pkgs/development/python-modules/diffusers/default.nix
@@ -32,6 +32,7 @@
   requests-mock,
   scipy,
   sentencepiece,
+  tmpdirAsHomeHook,
   torchsde,
   transformers,
   pythonAtLeast,
@@ -100,6 +101,7 @@ buildPythonPackage rec {
     requests-mock
     scipy
     sentencepiece
+    tmpdirAsHomeHook
     torchsde
     transformers
   ] ++ optional-dependencies.torch;
@@ -128,7 +130,6 @@ buildPythonPackage rec {
       '';
     in
     ''
-      export HOME=$TMPDIR
       cat ${conftestSkipNetworkErrors} >> tests/conftest.py
     '';
 
diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
index 1a3532ec36bd..4cf027da4468 100644
--- a/pkgs/development/python-modules/dmt-core/default.nix
+++ b/pkgs/development/python-modules/dmt-core/default.nix
@@ -19,6 +19,7 @@
   scipy,
   semver,
   setuptools,
+  tmpdirAsHomeHook,
   verilogae,
 }:
 
@@ -58,13 +59,10 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     reprint
+    tmpdirAsHomeHook
     verilogae
   ];
 
-  preConfigure = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [
     "DMT.core"
     "reprint"
diff --git a/pkgs/development/python-modules/duckdb-engine/default.nix b/pkgs/development/python-modules/duckdb-engine/default.nix
index b72640d52128..eb42d1e02c32 100644
--- a/pkgs/development/python-modules/duckdb-engine/default.nix
+++ b/pkgs/development/python-modules/duckdb-engine/default.nix
@@ -15,6 +15,7 @@
   snapshottest,
   sqlalchemy,
   typing-extensions,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -38,24 +39,25 @@ buildPythonPackage rec {
     sqlalchemy
   ];
 
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  checkInputs = [
-    hypothesis
-    pandas
-    pytest-remotedata
-    typing-extensions
-    pyarrow
-  ] ++ lib.optionals (pythonOlder "3.12") [
-    # requires wasmer which is broken for python 3.12
-    # https://github.com/wasmerio/wasmer-python/issues/778
-    snapshottest
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
+  checkInputs =
+    [
+      hypothesis
+      pandas
+      pytest-remotedata
+      typing-extensions
+      pyarrow
+    ]
+    ++ lib.optionals (pythonOlder "3.12") [
+      # requires wasmer which is broken for python 3.12
+      # https://github.com/wasmerio/wasmer-python/issues/778
+      snapshottest
+    ];
+
   pytestFlagsArray = [
     "-m"
     "'not remote_data'"
@@ -66,14 +68,16 @@ buildPythonPackage rec {
     "duckdb_engine/tests/test_datatypes.py"
   ];
 
-  disabledTests = [
-    # incompatible with duckdb 1.1.1
-    "test_with_cache"
-  ] ++ lib.optionals (python.pythonVersion == "3.11") [
-    # incompatible with duckdb 1.1.1
-    "test_all_types_reflection"
-    "test_nested_types"
-  ];
+  disabledTests =
+    [
+      # incompatible with duckdb 1.1.1
+      "test_with_cache"
+    ]
+    ++ lib.optionals (python.pythonVersion == "3.11") [
+      # incompatible with duckdb 1.1.1
+      "test_all_types_reflection"
+      "test_nested_types"
+    ];
 
   pythonImportsCheck = [ "duckdb_engine" ];
 
diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index 77b348e271f0..5db039f2d9be 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -12,6 +12,7 @@
   pybind11,
   setuptools-scm,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -60,6 +61,7 @@ buildPythonPackage rec {
     google-cloud-storage
     psutil
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   # test flags from .github/workflows/Python.yml
@@ -86,7 +88,6 @@ buildPythonPackage rec {
 
   # remove duckdb dir to prevent import confusion by pytest
   preCheck = ''
-    export HOME="$(mktemp -d)"
     rm -rf duckdb
   '';
 
diff --git a/pkgs/development/python-modules/duecredit/default.nix b/pkgs/development/python-modules/duecredit/default.nix
index 5aa4505b9196..13d2cc896b3a 100644
--- a/pkgs/development/python-modules/duecredit/default.nix
+++ b/pkgs/development/python-modules/duecredit/default.nix
@@ -9,6 +9,7 @@
   citeproc-py,
   looseversion,
   requests,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -38,14 +39,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    tmpdirAsHomeHook
     vcrpy
   ];
   disabledTests = [ "test_import_doi" ]; # tries to access network
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "duecredit" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/dufte/default.nix b/pkgs/development/python-modules/dufte/default.nix
index 53ef911b8814..455bcd9305f4 100644
--- a/pkgs/development/python-modules/dufte/default.nix
+++ b/pkgs/development/python-modules/dufte/default.nix
@@ -7,6 +7,7 @@
   matplotlib,
   numpy,
   pytestCheckHook,
+  tmpdirAsHomeHook,
   setuptools,
 }:
 
@@ -31,13 +32,15 @@ buildPythonPackage rec {
   ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     mkdir -p $HOME/.config/matplotlib
     echo "backend: ps" > $HOME/.config/matplotlib/matplotlibrc
     ln -s $HOME/.config/matplotlib $HOME/.matplotlib
   '';
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "dufte" ];
 
diff --git a/pkgs/development/python-modules/dunamai/default.nix b/pkgs/development/python-modules/dunamai/default.nix
index 24e765cfb35b..1aaa37c0f9db 100644
--- a/pkgs/development/python-modules/dunamai/default.nix
+++ b/pkgs/development/python-modules/dunamai/default.nix
@@ -7,7 +7,9 @@
   importlib-metadata,
   packaging,
   pytestCheckHook,
-  git,
+  gitMinimal,
+  addBinToPathHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -30,16 +32,15 @@ buildPythonPackage rec {
 
   # needs to be able to run dunami from PATH
   preCheck = ''
-    export PATH=$PATH:$out/bin
-    export HOME=$(mktemp -d)
-
     git config --global user.email "nobody@example.com"
     git config --global user.name "Nobody"
   '';
 
   nativeCheckInputs = [
-    git
+    addBinToPathHook
+    gitMinimal
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/easyocr/default.nix b/pkgs/development/python-modules/easyocr/default.nix
index 0c8b930f7b12..6cd2a5b4e32c 100644
--- a/pkgs/development/python-modules/easyocr/default.nix
+++ b/pkgs/development/python-modules/easyocr/default.nix
@@ -14,6 +14,7 @@
   scikit-image,
   scipy,
   shapely,
+  tmpdirAsHomeHook,
   torch,
   torchvision,
   python,
@@ -60,10 +61,13 @@ buildPythonPackage rec {
     torchvision
   ];
 
+  nativeCheckInputs = [
+    tmpdirAsHomeHook
+  ];
+
   checkPhase = ''
     runHook preCheck
 
-    export HOME="$(mktemp -d)"
     pushd unit_test
     ${python.interpreter} run_unit_test.py --easyocr "$out/${python.sitePackages}/easyocr"
     popd
diff --git a/pkgs/development/python-modules/einops/default.nix b/pkgs/development/python-modules/einops/default.nix
index a24f75f1a8ee..4be423f2093e 100644
--- a/pkgs/development/python-modules/einops/default.nix
+++ b/pkgs/development/python-modules/einops/default.nix
@@ -11,6 +11,7 @@
   pillow,
   pytestCheckHook,
   pythonOlder,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -45,14 +46,11 @@ buildPythonPackage rec {
     parameterized
     pillow
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   env.EINOPS_TEST_BACKENDS = "numpy";
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   pythonImportsCheck = [ "einops" ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/envisage/default.nix b/pkgs/development/python-modules/envisage/default.nix
index fceb0a9942c6..0f5a05ad5303 100644
--- a/pkgs/development/python-modules/envisage/default.nix
+++ b/pkgs/development/python-modules/envisage/default.nix
@@ -7,6 +7,7 @@
   pytestCheckHook,
   pythonOlder,
   setuptools,
+  tmpdirAsHomeHook,
   traits,
   traitsui,
 }:
@@ -33,11 +34,10 @@ buildPythonPackage rec {
     traitsui
   ] ++ apptools.optional-dependencies.preferences;
 
-  preCheck = ''
-    export HOME=$PWD/HOME
-  '';
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "envisage" ];
 
diff --git a/pkgs/development/python-modules/evosax/default.nix b/pkgs/development/python-modules/evosax/default.nix
index aff474455aa9..ebd9fd9cc884 100644
--- a/pkgs/development/python-modules/evosax/default.nix
+++ b/pkgs/development/python-modules/evosax/default.nix
@@ -21,6 +21,7 @@
   # brax, (unpackaged)
   # gymnax, (unpackaged)
   pytestCheckHook,
+  tmpdirAsHomeHook,
   torch,
   torchvision,
 }:
@@ -54,14 +55,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "evosax" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   nativeCheckInputs = [
     # brax
     # gymnax
     pytestCheckHook
+    tmpdirAsHomeHook
     torch
     torchvision
   ];
diff --git a/pkgs/development/python-modules/fairseq/default.nix b/pkgs/development/python-modules/fairseq/default.nix
index d68c8c2ebbc3..b90d9b6ed517 100644
--- a/pkgs/development/python-modules/fairseq/default.nix
+++ b/pkgs/development/python-modules/fairseq/default.nix
@@ -27,6 +27,7 @@
   expecttest,
   hypothesis,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -80,12 +81,12 @@ buildPythonPackage rec {
     expecttest
     hypothesis
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   pythonImportsCheck = [ "fairseq" ];
 
   preCheck = ''
-    export HOME=$TMPDIR
     cd tests
   '';
 
diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
index 0401542063a7..11158f41c502 100644
--- a/pkgs/development/python-modules/falcon/default.nix
+++ b/pkgs/development/python-modules/falcon/default.nix
@@ -22,6 +22,7 @@
   pyyaml,
   rapidjson,
   requests,
+  tmpdirAsHomeHook,
   testtools,
   ujson,
   uvicorn,
@@ -47,7 +48,6 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   preCheck = ''
-    export HOME=$TMPDIR
     cp -R tests examples $TMPDIR
     pushd $TMPDIR
   '';
@@ -59,6 +59,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     # https://github.com/falconry/falcon/blob/master/requirements/tests
     pytest7CheckHook
+    tmpdirAsHomeHook
     pyyaml
     requests
     rapidjson
diff --git a/pkgs/development/python-modules/faster-whisper/default.nix b/pkgs/development/python-modules/faster-whisper/default.nix
index 6a8fcbc3df24..fd2b7f57e2d2 100644
--- a/pkgs/development/python-modules/faster-whisper/default.nix
+++ b/pkgs/development/python-modules/faster-whisper/default.nix
@@ -15,6 +15,7 @@
 
   # tests
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -51,11 +52,10 @@ buildPythonPackage rec {
   # all tests require downloads
   doCheck = false;
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   meta = with lib; {
     changelog = "https://github.com/SYSTRAN/faster-whisper/releases/tag/${src.tag}";
diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
index b2750f7a7054..9e005df4b4c6 100644
--- a/pkgs/development/python-modules/fenics/default.nix
+++ b/pkgs/development/python-modules/fenics/default.nix
@@ -26,6 +26,7 @@
   suitesparse,
   swig,
   sympy,
+  tmpdirAsHomeHook,
   zlib,
   nixosTests,
 }:
@@ -44,10 +45,10 @@ let
       numpy
       six
     ];
-    nativeCheckInputs = [ pytest ];
-    preCheck = ''
-      export HOME=$PWD
-    '';
+    nativeCheckInputs = [
+      pytest
+      tmpdirAsHomeHook
+    ];
     checkPhase = ''
       runHook preCheck
       py.test test/
@@ -143,9 +144,11 @@ let
       ufl
       setuptools
     ];
-    nativeCheckInputs = [ pytest ];
+    nativeCheckInputs = [
+      pytest
+      tmpdirAsHomeHook
+    ];
     preCheck = ''
-      export HOME=$PWD
       rm test/unit/ufc/finite_element/test_evaluate.py
     '';
     checkPhase = ''
diff --git a/pkgs/development/python-modules/fissix/default.nix b/pkgs/development/python-modules/fissix/default.nix
index d600d8410795..ddbc035d888a 100644
--- a/pkgs/development/python-modules/fissix/default.nix
+++ b/pkgs/development/python-modules/fissix/default.nix
@@ -5,6 +5,7 @@
   flit-core,
   appdirs,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 let
@@ -27,11 +28,10 @@ buildPythonPackage {
 
   dependencies = [ appdirs ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "fissix" ];
 
diff --git a/pkgs/development/python-modules/flickrapi/default.nix b/pkgs/development/python-modules/flickrapi/default.nix
index 9bbd11bd65b6..c37d6de0eab8 100644
--- a/pkgs/development/python-modules/flickrapi/default.nix
+++ b/pkgs/development/python-modules/flickrapi/default.nix
@@ -10,6 +10,7 @@
   responses,
   pythonOlder,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -44,12 +45,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     responses
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   disabledTests = [
     # Tests require network access
     "test_default_format"
diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
index bbe9256db345..a7a52ba5300e 100644
--- a/pkgs/development/python-modules/fritzconnection/default.nix
+++ b/pkgs/development/python-modules/fritzconnection/default.nix
@@ -7,6 +7,7 @@
   requests,
   segno,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -31,11 +32,10 @@ buildPythonPackage rec {
     qr = [ segno ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$TEMP
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "fritzconnection" ];
 
diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
index a3b1e9c3461e..ae5104da183a 100644
--- a/pkgs/development/python-modules/fsspec/default.nix
+++ b/pkgs/development/python-modules/fsspec/default.nix
@@ -26,6 +26,7 @@
   pyarrow,
   pygit2,
   s3fs,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -90,12 +91,9 @@ buildPythonPackage rec {
     pytest-mock
     pytest-vcr
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   disabledTests =
diff --git a/pkgs/development/python-modules/geodatasets/default.nix b/pkgs/development/python-modules/geodatasets/default.nix
index e6689439078e..372fb566de07 100644
--- a/pkgs/development/python-modules/geodatasets/default.nix
+++ b/pkgs/development/python-modules/geodatasets/default.nix
@@ -9,6 +9,7 @@
   pooch,
   pyogrio,
   setuptools-scm,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -32,12 +33,9 @@ buildPythonPackage rec {
     geopandas
     pyogrio
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   pytestFlagsArray = [
     # disable tests which require network access
     "-m 'not request'"
diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
index 6dbe76495fd8..4b1a08ae75d8 100644
--- a/pkgs/development/python-modules/geopandas/default.nix
+++ b/pkgs/development/python-modules/geopandas/default.nix
@@ -23,6 +23,7 @@
   psycopg,
   pyarrow,
   sqlalchemy,
+  tmpdirAsHomeHook,
   xyzservices,
 }:
 
@@ -73,14 +74,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     rtree
+    tmpdirAsHomeHook
   ] ++ optional-dependencies.all;
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   disabledTests = [
     # Requires network access
     "test_read_file_url"
diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
index 837c2d5d786b..3459bc7490a0 100644
--- a/pkgs/development/python-modules/glean-parser/default.nix
+++ b/pkgs/development/python-modules/glean-parser/default.nix
@@ -11,6 +11,7 @@
   pyyaml,
   setuptools,
   setuptools-scm,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -43,11 +44,10 @@ buildPythonPackage rec {
     pyyaml
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   disabledTests = [
     # Network access
diff --git a/pkgs/development/python-modules/globus-sdk/default.nix b/pkgs/development/python-modules/globus-sdk/default.nix
index 7de7ccc12cec..c1b92072878b 100644
--- a/pkgs/development/python-modules/globus-sdk/default.nix
+++ b/pkgs/development/python-modules/globus-sdk/default.nix
@@ -10,6 +10,7 @@
   requests,
   responses,
   setuptools,
+  tmpdirAsHomeHook,
   typing-extensions,
 }:
 
@@ -29,17 +30,16 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   dependencies = [
     cryptography
     requests
     pyjwt
   ] ++ lib.optionals (pythonOlder "3.10") [ typing-extensions ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   checkInputs = [
     flaky
diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index 5809fc684420..7bc339541807 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -24,6 +24,7 @@
   rich,
   tomlkit,
   gradio,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -76,13 +77,13 @@ buildPythonPackage rec {
     rich
     tomlkit
     gradio.sans-reverse-dependencies
+    tmpdirAsHomeHook
   ];
   # ensuring we don't propagate this intermediate build
   disallowedReferences = [ gradio.sans-reverse-dependencies ];
 
   # Add a pytest hook skipping tests that access network, marking them as "Expected fail" (xfail).
   preCheck = ''
-    export HOME=$TMPDIR
     cat ${./conftest-skip-network-errors.py} >> test/conftest.py
   '';
 
diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 05b8098aa639..04d51f2d9d9d 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -47,6 +47,7 @@
 
   # check
   pytestCheckHook,
+  tmpdirAsHomeHook,
   hypothesis,
   altair,
   boto3,
@@ -137,32 +138,35 @@ buildPythonPackage rec {
     itsdangerous
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    hypothesis
-    altair
-    boto3
-    gradio-pdf
-    ffmpeg
-    ipython
-    pytest-asyncio
-    respx
-    scikit-image
-    # shap is needed as well, but breaks too often
-    torch
-    tqdm
-    transformers
-    vega-datasets
+  nativeCheckInputs =
+    [
+      pytestCheckHook
+      tmpdirAsHomeHook
+      hypothesis
+      altair
+      boto3
+      gradio-pdf
+      ffmpeg
+      ipython
+      pytest-asyncio
+      respx
+      scikit-image
+      # shap is needed as well, but breaks too often
+      torch
+      tqdm
+      transformers
+      vega-datasets
 
-    # mock calls to `shutil.which(...)`
-    (writeShellScriptBin "npm" "false")
-  ] ++ optional-dependencies.oauth ++ pydantic.optional-dependencies.email;
+      # mock calls to `shutil.which(...)`
+      (writeShellScriptBin "npm" "false")
+    ]
+    ++ optional-dependencies.oauth
+    ++ pydantic.optional-dependencies.email;
 
   # Add a pytest hook skipping tests that access network, marking them as "Expected fail" (xfail).
   # We additionally xfail FileNotFoundError, since the gradio devs often fail to upload test assets to pypi.
   preCheck =
     ''
-      export HOME=$TMPDIR
       cat ${./conftest-skip-network-errors.py} >> test/conftest.py
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/development/python-modules/gto/default.nix b/pkgs/development/python-modules/gto/default.nix
index 6664570ef150..f1c7c555b379 100644
--- a/pkgs/development/python-modules/gto/default.nix
+++ b/pkgs/development/python-modules/gto/default.nix
@@ -20,6 +20,7 @@
   setuptools-scm,
   setuptools,
   tabulate,
+  tmpdirAsHomeHook,
   typer,
 }:
 
@@ -61,11 +62,10 @@ buildPythonPackage rec {
     pytest-mock
     pytest-test-utils
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
-
     git config --global user.email "nobody@example.com"
     git config --global user.name "Nobody"
   '';
diff --git a/pkgs/development/python-modules/guidance/default.nix b/pkgs/development/python-modules/guidance/default.nix
index 676e2f3a5299..2b172976edc1 100644
--- a/pkgs/development/python-modules/guidance/default.nix
+++ b/pkgs/development/python-modules/guidance/default.nix
@@ -20,6 +20,7 @@
   pyformlang,
   requests,
   tiktoken,
+  tmpdirAsHomeHook,
   torch,
   uvicorn,
 }:
@@ -64,6 +65,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    tmpdirAsHomeHook
     torch
   ];
 
@@ -89,10 +91,6 @@ buildPythonPackage rec {
     "tests/library/test_gen.py"
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   pythonImportsCheck = [ "guidance" ];
 
   __darwinAllowLocalNetworking = true;
diff --git a/pkgs/development/python-modules/habitipy/default.nix b/pkgs/development/python-modules/habitipy/default.nix
index 4362bffcf575..2eb2d7ee304e 100644
--- a/pkgs/development/python-modules/habitipy/default.nix
+++ b/pkgs/development/python-modules/habitipy/default.nix
@@ -8,6 +8,7 @@
   hypothesis,
   pytestCheckHook,
   responses,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -34,12 +35,9 @@ buildPythonPackage rec {
     hypothesis
     pytestCheckHook
     responses
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   disabledTests = [
     # network access
     "test_content_cache"
diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index 19daf7262e18..53e09346dd0e 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -16,6 +16,7 @@
   build,
   python,
   requests,
+  tmpdirAsHomeHook,
   virtualenv,
 }:
 
@@ -51,13 +52,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     build
     requests
+    tmpdirAsHomeHook
     virtualenv
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   checkPhase = ''
     runHook preCheck
     ${python.interpreter} tests/downstream/integrate.py
diff --git a/pkgs/development/python-modules/heudiconv/default.nix b/pkgs/development/python-modules/heudiconv/default.nix
index b44c00fb041a..f02d3e63ee49 100644
--- a/pkgs/development/python-modules/heudiconv/default.nix
+++ b/pkgs/development/python-modules/heudiconv/default.nix
@@ -15,6 +15,7 @@
   pytestCheckHook,
   pythonOlder,
   setuptools,
+  tmpdirAsHomeHook,
   versioningit,
 }:
 
@@ -55,12 +56,9 @@ buildPythonPackage rec {
     pytestCheckHook
     git
     git-annex
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "heudiconv" ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/hg-evolve/default.nix b/pkgs/development/python-modules/hg-evolve/default.nix
index ddd303bcbea1..0acea115bb51 100644
--- a/pkgs/development/python-modules/hg-evolve/default.nix
+++ b/pkgs/development/python-modules/hg-evolve/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   mercurial,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -15,13 +16,14 @@ buildPythonPackage rec {
     hash = "sha256-Jun1gZYZXv8nuJBnberK1bcTPTLCDgGGd543OeOEVOs=";
   };
 
-  nativeCheckInputs = [ mercurial ];
+  nativeCheckInputs = [
+    mercurial
+    tmpdirAsHomeHook
+  ];
 
   checkPhase = ''
     runHook preCheck
 
-    export TESTTMP=$(mktemp -d)
-    export HOME=$TESTTMP
     cat <<EOF >$HOME/.hgrc
     [extensions]
     evolve =
@@ -30,8 +32,8 @@ buildPythonPackage rec {
 
     # Shipped tests use the mercurial testing framework, and produce inconsistent results.
     # Do a quick smoke-test to see if things do what we expect.
-    hg init $TESTTMP/repo
-    pushd $TESTTMP/repo
+    hg init $HOME/repo
+    pushd $HOME/repo
     touch a
     hg add a
     hg commit -m "init a"
diff --git a/pkgs/development/python-modules/highdicom/default.nix b/pkgs/development/python-modules/highdicom/default.nix
index 40320035f53e..063b75da0eb2 100644
--- a/pkgs/development/python-modules/highdicom/default.nix
+++ b/pkgs/development/python-modules/highdicom/default.nix
@@ -10,6 +10,7 @@
   pydicom,
   pylibjpeg,
   pylibjpeg-libjpeg,
+  tmpdirAsHomeHook,
 }:
 
 let
@@ -49,9 +50,11 @@ buildPythonPackage rec {
     ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.libjpeg;
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ] ++ optional-dependencies.libjpeg;
   preCheck = ''
-    export HOME=$TMP/test-home
     mkdir -p $HOME/.pydicom/
     ln -s ${test_data}/data_store/data $HOME/.pydicom/data
   '';
diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
index 469905525324..a56c3f00f230 100644
--- a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
@@ -53,6 +53,7 @@
   sphinx-design,
   stdenv,
   stringcase,
+  tmpdirAsHomeHook,
   toml,
   tornado,
   types-protobuf,
@@ -116,6 +117,7 @@ stdenv.mkDerivation rec {
     pip-tools
     black
     yapf
+    tmpdirAsHomeHook
   ];
 
   propagatedBuildInputs = [
@@ -126,7 +128,6 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     cd connectedhomeip
-    export HOME=$(mktemp -d)
 
     patchShebangs --build scripts
 
diff --git a/pkgs/development/python-modules/howdoi/default.nix b/pkgs/development/python-modules/howdoi/default.nix
index abc35782cbc7..7f3ed05408d0 100644
--- a/pkgs/development/python-modules/howdoi/default.nix
+++ b/pkgs/development/python-modules/howdoi/default.nix
@@ -16,6 +16,7 @@
   pytestCheckHook,
   pythonOlder,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -57,15 +58,14 @@ buildPythonPackage rec {
     rich
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   disabledTests = [
     "test_colorize"
-    # Tests are flaky, OSError: [Errno 24] Too many open files happpens
+    # Tests are flaky, OSError: [Errno 24] Too many open files happens
     "test_answer_links_using_l_option"
     "test_answers_bing"
     "test_answers"
diff --git a/pkgs/development/python-modules/imagededup/default.nix b/pkgs/development/python-modules/imagededup/default.nix
index 4ecc2f693c78..d6c5101071f5 100644
--- a/pkgs/development/python-modules/imagededup/default.nix
+++ b/pkgs/development/python-modules/imagededup/default.nix
@@ -16,6 +16,7 @@
   torchvision,
   tqdm,
   fetchpatch,
+  tmpdirAsHomeHook,
 }:
 let
   MobileNetV3 = fetchurl {
@@ -63,11 +64,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-mock
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
-
     # Checks with CNN are preloaded to avoid downloads in the check phase
     mkdir -p $HOME/.cache/torch/hub/checkpoints/
     ln -s ${MobileNetV3} $HOME/.cache/torch/hub/checkpoints/${MobileNetV3.name}
diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index 835ccbf2b962..ebd1437118be 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -27,6 +27,7 @@
   # tests
   pytestCheckHook,
   fsspec,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -81,6 +82,7 @@ buildPythonPackage rec {
       fsspec
       psutil
       pytestCheckHook
+      tmpdirAsHomeHook
     ]
     ++ fsspec.optional-dependencies.github
     ++ lib.flatten (builtins.attrValues optional-dependencies);
@@ -89,7 +91,6 @@ buildPythonPackage rec {
 
   preCheck = ''
     export IMAGEIO_USERDIR="$TMP"
-    export HOME=$TMPDIR
   '';
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
index 09ebc40b7abb..af8223f1acc5 100644
--- a/pkgs/development/python-modules/imbalanced-learn/default.nix
+++ b/pkgs/development/python-modules/imbalanced-learn/default.nix
@@ -13,6 +13,7 @@
   tensorflow,
   threadpoolctl,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -50,12 +51,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pandas
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   disabledTestPaths = [
     # require tensorflow and keras, but we don't want to
     # add them to nativeCheckInputs just for this tests
diff --git a/pkgs/development/python-modules/imread/default.nix b/pkgs/development/python-modules/imread/default.nix
index 632a3aefb8d9..981a26a173d9 100644
--- a/pkgs/development/python-modules/imread/default.nix
+++ b/pkgs/development/python-modules/imread/default.nix
@@ -10,6 +10,7 @@
   libtiff,
   libwebp,
   numpy,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -35,7 +36,10 @@ buildPythonPackage rec {
 
   dependencies = [ numpy ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pytestFlagsArray = [
     # verbose build outputs needed to debug hard-to-reproduce hydra failures
@@ -47,8 +51,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "imread" ];
 
   preCheck = ''
-    cd $TMPDIR
-    export HOME=$TMPDIR
+    cd $HOME
     export OMP_NUM_THREADS=1
   '';
 
diff --git a/pkgs/development/python-modules/intake/default.nix b/pkgs/development/python-modules/intake/default.nix
index f87cfb013e0b..c0a6c0d6bd17 100644
--- a/pkgs/development/python-modules/intake/default.nix
+++ b/pkgs/development/python-modules/intake/default.nix
@@ -26,6 +26,8 @@
   setuptools,
   setuptools-scm,
   tornado,
+  addBinToPathHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -60,8 +62,10 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     intake-parquet
     pytestCheckHook
+    tmpdirAsHomeHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   optional-dependencies = {
@@ -84,11 +88,6 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-    export PATH="$PATH:$out/bin";
-  '';
-
   disabledTestPaths = [
     # Missing plusins
     "intake/catalog/tests/test_alias.py"
diff --git a/pkgs/development/python-modules/ipdb/default.nix b/pkgs/development/python-modules/ipdb/default.nix
index 9d140f2bebfa..e5d97cfc7f83 100644
--- a/pkgs/development/python-modules/ipdb/default.nix
+++ b/pkgs/development/python-modules/ipdb/default.nix
@@ -11,7 +11,7 @@
   tomli,
   setuptools,
   pytestCheckHook,
-  pytest-timeout,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -38,7 +38,10 @@ buildPythonPackage rec {
       tomli
     ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   preCheck = ''
     export HOME=$(mktemp -d)
diff --git a/pkgs/development/python-modules/ipykernel/tests.nix b/pkgs/development/python-modules/ipykernel/tests.nix
index 89ac0be2d3d6..d3cb05205fe0 100644
--- a/pkgs/development/python-modules/ipykernel/tests.nix
+++ b/pkgs/development/python-modules/ipykernel/tests.nix
@@ -10,6 +10,7 @@
   pytestCheckHook,
   pytest-asyncio,
   pytest-timeout,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage {
@@ -28,15 +29,12 @@ buildPythonPackage {
     pytestCheckHook
     pytest-asyncio
     pytest-timeout
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests =
     [
-      # The follwing three tests fail for unclear reasons.
+      # The following three tests fail for unclear reasons.
       # pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-8
       "test_asyncio_interrupt"
 
diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
index 7a14e5f144d3..670cfce19fc5 100644
--- a/pkgs/development/python-modules/ipython/default.nix
+++ b/pkgs/development/python-modules/ipython/default.nix
@@ -39,6 +39,7 @@
   pytest-asyncio,
   pytestCheckHook,
   testpath,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -84,8 +85,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "IPython" ];
 
   preCheck = ''
-    export HOME=$TMPDIR
-
     # doctests try to fetch an image from the internet
     substituteInPlace pyproject.toml \
       --replace-fail '"--ipdoctest-modules",' '"--ipdoctest-modules", "--ignore=IPython/core/display.py",'
@@ -96,6 +95,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytestCheckHook
     testpath
+    tmpdirAsHomeHook
   ];
 
   disabledTests =
diff --git a/pkgs/development/python-modules/jaraco-abode/default.nix b/pkgs/development/python-modules/jaraco-abode/default.nix
index 3154651d486c..fa989b435836 100644
--- a/pkgs/development/python-modules/jaraco-abode/default.nix
+++ b/pkgs/development/python-modules/jaraco-abode/default.nix
@@ -21,6 +21,7 @@
   requests-toolbelt,
   setuptools,
   setuptools-scm,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -62,14 +63,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     requests-mock
+    tmpdirAsHomeHook
   ];
 
   pythonImportsCheck = [ "jaraco.abode" ];
 
-  preCheck = ''
-    export HOME=$TEMP
-  '';
-
   disabledTests = [
     "_cookie_string"
     "test_cookies"
diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index 8e31fe41c780..9f2dee445f08 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -14,6 +14,7 @@
   # tests
   attrs,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -38,12 +39,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     attrs
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   disabledTests =
     [
       # sensitive to platform, causes false negatives on darwin
diff --git a/pkgs/development/python-modules/jenkins-job-builder/default.nix b/pkgs/development/python-modules/jenkins-job-builder/default.nix
index a7b5e7027267..b070adee927c 100644
--- a/pkgs/development/python-modules/jenkins-job-builder/default.nix
+++ b/pkgs/development/python-modules/jenkins-job-builder/default.nix
@@ -13,6 +13,7 @@
   setuptools,
   testtools,
   pytest-mock,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -26,9 +27,9 @@ buildPythonPackage rec {
     hash = "sha256-G+DVRd6o3GwTdFNnJkotIidrxexJZSdgCGXTA4KnJJA=";
   };
 
-  postPatch = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
 
   dependencies = [
     pbr
diff --git a/pkgs/development/python-modules/jupysql/default.nix b/pkgs/development/python-modules/jupysql/default.nix
index 6c2110d5df38..62348165bca2 100644
--- a/pkgs/development/python-modules/jupysql/default.nix
+++ b/pkgs/development/python-modules/jupysql/default.nix
@@ -33,6 +33,7 @@
   # tests
   pytestCheckHook,
   psutil,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -80,6 +81,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     psutil
+    tmpdirAsHomeHook
   ] ++ optional-dependencies.dev;
 
   disabledTests =
@@ -122,11 +124,6 @@ buildPythonPackage rec {
     "src/tests/test_widget.py"
   ];
 
-  preCheck = ''
-    # tests need to write temp data
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "sql" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/jupyter-book/default.nix b/pkgs/development/python-modules/jupyter-book/default.nix
index 33ea4a9e1553..a24fdab300e3 100644
--- a/pkgs/development/python-modules/jupyter-book/default.nix
+++ b/pkgs/development/python-modules/jupyter-book/default.nix
@@ -34,6 +34,7 @@
   pytestCheckHook,
   sphinx-inline-tabs,
   texsoup,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -87,12 +88,9 @@ buildPythonPackage rec {
     pytestCheckHook
     sphinx-inline-tabs
     texsoup
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   disabledTests = [
     # touch the network
     "test_create_from_cookiecutter"
diff --git a/pkgs/development/python-modules/jupyter-console/default.nix b/pkgs/development/python-modules/jupyter-console/default.nix
index adf00a9ef12e..513e314116cb 100644
--- a/pkgs/development/python-modules/jupyter-console/default.nix
+++ b/pkgs/development/python-modules/jupyter-console/default.nix
@@ -20,6 +20,7 @@
   flaky,
   pexpect,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -64,12 +65,9 @@ buildPythonPackage rec {
     flaky
     pexpect
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   disabledTests = [
     # Flaky: pexpect.exceptions.TIMEOUT: Timeout exceeded
     "test_console_starts"
diff --git a/pkgs/development/python-modules/jupyter-core/default.nix b/pkgs/development/python-modules/jupyter-core/default.nix
index 8c60fbb03edf..f10bc544f435 100644
--- a/pkgs/development/python-modules/jupyter-core/default.nix
+++ b/pkgs/development/python-modules/jupyter-core/default.nix
@@ -8,6 +8,7 @@
   traitlets,
   pip,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 
   # Reverse dependency
   sage,
@@ -39,12 +40,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pip
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   pytestFlagsArray = [
     # suppress pytest.PytestUnraisableExceptionWarning: Exception ignored in: <socket.socket fd=-1, family=AddressFamily.AF_UNIX, type=SocketKind.SOCK_STREAM, proto=0>
     "-W ignore::pytest.PytestUnraisableExceptionWarning"
diff --git a/pkgs/development/python-modules/jupyter-packaging/default.nix b/pkgs/development/python-modules/jupyter-packaging/default.nix
index 622e923d1c27..687066537604 100644
--- a/pkgs/development/python-modules/jupyter-packaging/default.nix
+++ b/pkgs/development/python-modules/jupyter-packaging/default.nix
@@ -10,6 +10,7 @@
   pytestCheckHook,
   pytest-timeout,
   setuptools,
+  tmpdirAsHomeHook,
   tomlkit,
 }:
 
@@ -45,14 +46,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-timeout
+    tmpdirAsHomeHook
   ];
 
   pytestFlagsArray = [ "-Wignore::DeprecationWarning" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     # disable tests depending on network connection
     "test_develop"
diff --git a/pkgs/development/python-modules/jupyter-server-fileid/default.nix b/pkgs/development/python-modules/jupyter-server-fileid/default.nix
index 7e39775da161..abb7af7ef893 100644
--- a/pkgs/development/python-modules/jupyter-server-fileid/default.nix
+++ b/pkgs/development/python-modules/jupyter-server-fileid/default.nix
@@ -9,6 +9,7 @@
   click,
   pytest-jupyter,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -43,9 +44,9 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  preCheck = ''
-    export HOME=$TEMPDIR
-  '';
+  nativeCheckInputs = [
+    tmpdirAsHomeHook
+  ];
 
   __darwinAllowLocalNetworking = true;
 
diff --git a/pkgs/development/python-modules/jupyter-server/default.nix b/pkgs/development/python-modules/jupyter-server/default.nix
index 071b3707225b..8d389c8c2b55 100644
--- a/pkgs/development/python-modules/jupyter-server/default.nix
+++ b/pkgs/development/python-modules/jupyter-server/default.nix
@@ -31,6 +31,8 @@
   overrides,
   requests,
   flaky,
+  addBinToPathHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -75,6 +77,7 @@ buildPythonPackage rec {
   stripExclude = lib.optionals stdenv.hostPlatform.isDarwin [ "favicon.ico" ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     ipykernel
     pytestCheckHook
     pytest-console-scripts
@@ -82,6 +85,7 @@ buildPythonPackage rec {
     pytest-timeout
     requests
     flaky
+    tmpdirAsHomeHook
   ];
 
   pytestFlagsArray = [
@@ -89,11 +93,6 @@ buildPythonPackage rec {
     "ignore::DeprecationWarning"
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    export PATH=$out/bin:$PATH
-  '';
-
   disabledTests =
     [
       "test_cull_idle"
diff --git a/pkgs/development/python-modules/jupyter-sphinx/default.nix b/pkgs/development/python-modules/jupyter-sphinx/default.nix
index 6f51f78a2902..e9c1dfcb1996 100644
--- a/pkgs/development/python-modules/jupyter-sphinx/default.nix
+++ b/pkgs/development/python-modules/jupyter-sphinx/default.nix
@@ -11,6 +11,7 @@
   pythonOlder,
   sphinx,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -42,17 +43,16 @@ buildPythonPackage rec {
 
   env.JUPYTER_PLATFORM_DIRS = 1;
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   disabledTests = [
     # https://github.com/jupyter/jupyter-sphinx/issues/280"
     "test_builder_priority"
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/jupyterlab-git/default.nix b/pkgs/development/python-modules/jupyterlab-git/default.nix
index 1ab347130ae1..6fc23b0c47bd 100644
--- a/pkgs/development/python-modules/jupyterlab-git/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-git/default.nix
@@ -17,6 +17,7 @@
   pytestCheckHook,
   pythonOlder,
   traitlets,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -54,12 +55,9 @@ buildPythonPackage rec {
     pytest-jupyter
     pytest-tornasync
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   disabledTestPaths = [
     "jupyterlab_git/tests/test_handlers.py"
     # PyPI doesn't ship all required files for the tests
diff --git a/pkgs/development/python-modules/jupyterlab-server/default.nix b/pkgs/development/python-modules/jupyterlab-server/default.nix
index 357b2b292595..52b5f6148b29 100644
--- a/pkgs/development/python-modules/jupyterlab-server/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-server/default.nix
@@ -18,6 +18,7 @@
   requests-mock,
   ruamel-yaml,
   strict-rfc3339,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -61,12 +62,9 @@ buildPythonPackage rec {
     pytestCheckHook
     requests-mock
     strict-rfc3339
+    tmpdirAsHomeHook
   ] ++ optional-dependencies.openapi;
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pytestFlagsArray = [
     "-W"
     "ignore::DeprecationWarning"
diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
index 1eb103445ff3..3c371cc173ae 100644
--- a/pkgs/development/python-modules/jupytext/default.nix
+++ b/pkgs/development/python-modules/jupytext/default.nix
@@ -23,6 +23,8 @@
   pytest-xdist,
   pytestCheckHook,
   versionCheckHook,
+  addBinToPathHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -51,20 +53,16 @@ buildPythonPackage rec {
   ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     jupyter-client
     notebook
     pytest-xdist
     pytestCheckHook
     versionCheckHook
+    tmpdirAsHomeHook
   ];
   versionCheckProgramArg = [ "--version" ];
 
-  preCheck = ''
-    # Tests that use a Jupyter notebook require $HOME to be writable
-    export HOME=$(mktemp -d);
-    export PATH=$out/bin:$PATH;
-  '';
-
   disabledTestPaths = [
     # Requires the `git` python module
     "tests/external"
diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index ec647cf649f7..e6ec48547a96 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -14,6 +14,7 @@
   six,
   text-unidecode,
   tqdm,
+  tmpdirAsHomeHook,
   urllib3,
   webencodings,
 }:
@@ -46,12 +47,17 @@ buildPythonPackage rec {
     webencodings
   ];
 
+  nativeCheckInputs = [ tmpdirAsHomeHook ];
+
   # Tests try to access the network.
   checkPhase = ''
-    export HOME="$TMP"
+    runHook preCheck
+
     mkdir -p "$HOME/.kaggle/"
     echo '{"username":"foobar","key":"00000000000000000000000000000000"}' > "$HOME/.kaggle/kaggle.json"
     $out/bin/kaggle --help > /dev/null
+
+    runHook postCheck
   '';
   pythonImportsCheck = [ "kaggle" ];
 
diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index 87f241d3b2ab..98af6ba801c9 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -28,6 +28,7 @@
   pydot,
   pytestCheckHook,
   tf-keras,
+  tmpdirAsHomeHook,
   torch,
 }:
 
@@ -72,13 +73,10 @@ buildPythonPackage rec {
     pydot
     pytestCheckHook
     tf-keras
+    tmpdirAsHomeHook
     torch
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests =
     [
       # Tries to install the package in the sandbox
diff --git a/pkgs/development/python-modules/keyring-pass/default.nix b/pkgs/development/python-modules/keyring-pass/default.nix
index c52d51478e5f..520d1c0e2b18 100644
--- a/pkgs/development/python-modules/keyring-pass/default.nix
+++ b/pkgs/development/python-modules/keyring-pass/default.nix
@@ -7,6 +7,7 @@
   pass,
   poetry-core,
   pythonOlder,
+  tmpdirAsHomeHook,
 }:
 buildPythonPackage rec {
   pname = "keyring-pass";
@@ -32,10 +33,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     keyring
     gnupg
+    tmpdirAsHomeHook
   ];
 
   checkPhase = ''
-    export HOME="$TMPDIR"
+    runHook preCheck
 
     # generate temporary GPG identity
     cat <<EOF | gpg --gen-key --batch /dev/stdin
@@ -62,6 +64,8 @@ buildPythonPackage rec {
     keyring set test-service test-username <<<"test-password"
     test "$(keyring get test-service test-username)" == "test-password"
     keyring del test-service test-username
+
+    runHook postCheck
   '';
 
   pythonImportsCheck = [ "keyring_pass" ];
diff --git a/pkgs/development/python-modules/launchpadlib/default.nix b/pkgs/development/python-modules/launchpadlib/default.nix
index da58622e2684..2ffbfccec8ba 100644
--- a/pkgs/development/python-modules/launchpadlib/default.nix
+++ b/pkgs/development/python-modules/launchpadlib/default.nix
@@ -9,6 +9,7 @@
   six,
   testresources,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -33,12 +34,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     testresources
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   pythonImportsCheck = [
     "launchpadlib"
     "launchpadlib.apps"
diff --git a/pkgs/development/python-modules/libpysal/default.nix b/pkgs/development/python-modules/libpysal/default.nix
index 346612dac3ca..444911d38bc0 100644
--- a/pkgs/development/python-modules/libpysal/default.nix
+++ b/pkgs/development/python-modules/libpysal/default.nix
@@ -18,6 +18,7 @@
   scipy,
   setuptools-scm,
   shapely,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -52,12 +53,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     geodatasets
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   # requires network access
   disabledTestPaths = [
     "libpysal/graph/tests/test_summary.py"
diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 3d005ad8efe1..801a87b63038 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -31,6 +31,7 @@
   pytestCheckHook,
   resampy,
   samplerate,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -97,12 +98,9 @@ buildPythonPackage rec {
     pytestCheckHook
     resampy
     samplerate
+    tmpdirAsHomeHook
   ] ++ optional-dependencies.matplotlib;
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests =
     [
       # requires network access
diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
index 231b9e5c258c..33ce3b703b5e 100644
--- a/pkgs/development/python-modules/lightgbm/default.nix
+++ b/pkgs/development/python-modules/lightgbm/default.nix
@@ -11,6 +11,7 @@
   pathspec,
   pyproject-metadata,
   scikit-build-core,
+  tmpdirAsHomeHook,
 
   # dependencies
   llvmPackages,
@@ -55,6 +56,7 @@ buildPythonPackage rec {
     pathspec
     pyproject-metadata
     scikit-build-core
+    tmpdirAsHomeHook
   ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
 
   dontUseCmakeConfigure = true;
@@ -80,10 +82,6 @@ buildPythonPackage rec {
     lib.optionals gpuSupport [ "--config-setting=cmake.define.USE_GPU=ON" ]
     ++ lib.optionals cudaSupport [ "--config-setting=cmake.define.USE_CUDA=ON" ];
 
-  postConfigure = ''
-    export HOME=$(mktemp -d)
-  '';
-
   optional-dependencies = {
     arrow = [
       cffi
diff --git a/pkgs/development/python-modules/linien-client/default.nix b/pkgs/development/python-modules/linien-client/default.nix
index ad1882af8182..40bba1001d82 100644
--- a/pkgs/development/python-modules/linien-client/default.nix
+++ b/pkgs/development/python-modules/linien-client/default.nix
@@ -7,6 +7,7 @@
   typing-extensions,
   numpy,
   scipy,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -17,11 +18,10 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/linien-client";
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [
+    setuptools
+    tmpdirAsHomeHook
+  ];
 
   propagatedBuildInputs = [
     fabric
diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
index 18b2160d98a6..067515b2c5c3 100644
--- a/pkgs/development/python-modules/linien-common/default.nix
+++ b/pkgs/development/python-modules/linien-common/default.nix
@@ -9,6 +9,7 @@
   scipy,
   appdirs,
   callPackage,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -25,9 +26,9 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/linien-common";
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
 
   build-system = [ setuptools ];
 
diff --git a/pkgs/development/python-modules/linien-common/tests.nix b/pkgs/development/python-modules/linien-common/tests.nix
index b95307fce9ac..f2ab72381aed 100644
--- a/pkgs/development/python-modules/linien-common/tests.nix
+++ b/pkgs/development/python-modules/linien-common/tests.nix
@@ -8,6 +8,7 @@
   misoc,
   pytest-plt,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage {
@@ -27,12 +28,9 @@ buildPythonPackage {
     misoc
     pytest-plt
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTestPaths = [
     # require linien-server which is not packaged
     "tests/test_algorithm_selection.py"
diff --git a/pkgs/development/python-modules/localstack/default.nix b/pkgs/development/python-modules/localstack/default.nix
index 9eeab158ca10..92e7f747bef1 100644
--- a/pkgs/development/python-modules/localstack/default.nix
+++ b/pkgs/development/python-modules/localstack/default.nix
@@ -21,6 +21,7 @@
   setuptools,
   setuptools-scm,
   tailer,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -64,13 +65,16 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "localstack" ];
 
+  nativeCheckInputs = [
+    tmpdirAsHomeHook
+  ];
+
   # Test suite requires boto, which has been removed from nixpkgs
   # Just do minimal test, buildPythonPackage maps checkPhase
   # to installCheckPhase, so we can test that entrypoint point works.
   checkPhase = ''
     runHook preCheck
 
-    export HOME=$(mktemp -d)
     $out/bin/localstack --version
 
     runHook postCheck
diff --git a/pkgs/development/python-modules/loopy/default.nix b/pkgs/development/python-modules/loopy/default.nix
index f8833a60ddfb..398ea94a08d2 100644
--- a/pkgs/development/python-modules/loopy/default.nix
+++ b/pkgs/development/python-modules/loopy/default.nix
@@ -17,6 +17,7 @@
   pytools,
   setuptools,
   typing-extensions,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -34,6 +35,10 @@ buildPythonPackage rec {
     fetchSubmodules = true; # submodule at `loopy/target/c/compyte`
   };
 
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -52,10 +57,6 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  postConfigure = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "loopy" ];
 
   # pyopencl._cl.LogicError: clGetPlatformIDs failed: PLATFORM_NOT_FOUND_KHR
diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
index 97b67651e19b..47ef46710f08 100644
--- a/pkgs/development/python-modules/maestral/default.nix
+++ b/pkgs/development/python-modules/maestral/default.nix
@@ -26,6 +26,7 @@
   watchdog,
   xattr,
   pytestCheckHook,
+  tmpdirAsHomeHook,
   nixosTests,
 }:
 
@@ -72,15 +73,14 @@ buildPythonPackage rec {
     "--prefix PYTHONPATH : $out/${python.sitePackages}"
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   # ModuleNotFoundError: No module named '_watchdog_fsevents'
   doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests =
     [
       # We don't want to benchmark
diff --git a/pkgs/development/python-modules/manifest-ml/default.nix b/pkgs/development/python-modules/manifest-ml/default.nix
index f5a4eb315d52..bd9180c0c25c 100644
--- a/pkgs/development/python-modules/manifest-ml/default.nix
+++ b/pkgs/development/python-modules/manifest-ml/default.nix
@@ -20,6 +20,7 @@
   sqlitedict,
   tenacity,
   tiktoken,
+  tmpdirAsHomeHook,
   torch,
   transformers,
   uvicorn,
@@ -84,12 +85,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    tmpdirAsHomeHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   pytestFlagsArray = [
     # this file tries importing `deepspeed`, which is not yet packaged in nixpkgs
     "--ignore=tests/test_huggingface_api.py"
@@ -107,7 +105,7 @@ buildPythonPackage rec {
     "test_run_chat"
     "test_run"
     "test_score_run"
-    # Test is time-senstive
+    # Test is time-sensitive
     "test_timing"
   ];
 
diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 6248d2e0d47e..c2d14df9ca08 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -41,6 +41,7 @@
   pytest-xdist,
   pytestCheckHook,
   requests,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -101,14 +102,11 @@ buildPythonPackage rec {
     pytest-xdist
     pytestCheckHook
     requests
+    tmpdirAsHomeHook
   ];
 
   __darwinAllowLocalNetworking = true;
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     # Tests require a git repository
     "test_get_version"
diff --git a/pkgs/development/python-modules/mmengine/default.nix b/pkgs/development/python-modules/mmengine/default.nix
index e00be7f18f76..192319e6bc52 100644
--- a/pkgs/development/python-modules/mmengine/default.nix
+++ b/pkgs/development/python-modules/mmengine/default.nix
@@ -27,6 +27,7 @@
   mlflow,
   parameterized,
   pytestCheckHook,
+  tmpdirAsHomeHook,
   transformers,
 }:
 
@@ -79,17 +80,15 @@ buildPythonPackage rec {
     mlflow
     parameterized
     pytestCheckHook
+    tmpdirAsHomeHook
     transformers
   ];
 
   preCheck =
-    ''
-      export HOME=$(mktemp -d)
-    ''
     # Otherwise, the backprop hangs forever. More precisely, this exact line:
     # https://github.com/open-mmlab/mmengine/blob/02f80e8bdd38f6713e04a872304861b02157905a/tests/test_runner/test_activation_checkpointing.py#L46
     # Solution suggested in https://github.com/pytorch/pytorch/issues/91547#issuecomment-1370011188
-    + ''
+    ''
       export MKL_NUM_THREADS=1
     '';
 
diff --git a/pkgs/development/python-modules/mne-python/default.nix b/pkgs/development/python-modules/mne-python/default.nix
index c74a4e63261e..4ae981ab7b82 100644
--- a/pkgs/development/python-modules/mne-python/default.nix
+++ b/pkgs/development/python-modules/mne-python/default.nix
@@ -18,6 +18,7 @@
   h5io,
   pymatreader,
   pythonOlder,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -65,10 +66,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-timeout
+    tmpdirAsHomeHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     export MNE_SKIP_TESTING_DATASET_TESTS=true
     export MNE_SKIP_NETWORK_TESTS=1
   '';
diff --git a/pkgs/development/python-modules/mrsqm/default.nix b/pkgs/development/python-modules/mrsqm/default.nix
index 5fc8e9ac6daa..414d5304c635 100644
--- a/pkgs/development/python-modules/mrsqm/default.nix
+++ b/pkgs/development/python-modules/mrsqm/default.nix
@@ -11,6 +11,7 @@
   pip,
   setuptools,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -33,7 +34,10 @@ buildPythonPackage rec {
 
   buildInputs = [ fftw ];
 
-  nativeBuildInputs = [ cython ];
+  nativeBuildInputs = [
+    cython
+    tmpdirAsHomeHook
+  ];
 
   dependencies = [
     pandas
@@ -49,10 +53,6 @@ buildPythonPackage rec {
       --replace-fail "numpy==" "numpy>="
   '';
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/nbclient/default.nix b/pkgs/development/python-modules/nbclient/default.nix
index 809b5af89c17..cfd203b0bdcf 100644
--- a/pkgs/development/python-modules/nbclient/default.nix
+++ b/pkgs/development/python-modules/nbclient/default.nix
@@ -14,6 +14,7 @@
   pytestCheckHook,
   pythonOlder,
   testpath,
+  tmpdirAsHomeHook,
   traitlets,
   xmltodict,
 }:
@@ -53,13 +54,10 @@ let
       pytest-asyncio
       pytestCheckHook
       testpath
+      tmpdirAsHomeHook
       xmltodict
     ];
 
-    preCheck = ''
-      export HOME=$(mktemp -d)
-    '';
-
     passthru.tests = {
       check = nbclient.overridePythonAttrs (_: {
         doCheck = true;
diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
index d13414c12567..dea9552e2a85 100644
--- a/pkgs/development/python-modules/nbconvert/default.nix
+++ b/pkgs/development/python-modules/nbconvert/default.nix
@@ -24,6 +24,7 @@
   ipykernel,
   ipywidgets,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 let
@@ -75,15 +76,12 @@ buildPythonPackage rec {
     traitlets
   ] ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   nativeCheckInputs = [
     flaky
     ipykernel
     ipywidgets
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   pytestFlagsArray = [
diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
index 7a873014640e..a60bceb65e0f 100644
--- a/pkgs/development/python-modules/nbdime/default.nix
+++ b/pkgs/development/python-modules/nbdime/default.nix
@@ -18,6 +18,7 @@
   git,
   pytest-tornado,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -54,6 +55,7 @@ buildPythonPackage rec {
     git
     pytest-tornado
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   disabledTests = [
@@ -64,7 +66,6 @@ buildPythonPackage rec {
   ];
 
   preCheck = ''
-    export HOME="$TEMP"
     git config --global user.email "janedoe@example.com"
     git config --global user.name "Jane Doe"
   '';
diff --git a/pkgs/development/python-modules/nbexec/default.nix b/pkgs/development/python-modules/nbexec/default.nix
index f39ad10df7e7..41d482640cf3 100644
--- a/pkgs/development/python-modules/nbexec/default.nix
+++ b/pkgs/development/python-modules/nbexec/default.nix
@@ -11,6 +11,7 @@
   # check inputs
   unittestCheckHook,
   ipykernel,
+  tmpdirAsHomeHook,
 }:
 let
   pname = "nbexec";
@@ -41,12 +42,9 @@ buildPythonPackage {
   nativeCheckInputs = [
     unittestCheckHook
     ipykernel
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   unittestFlagsArray = [
     "-s"
     "test"
diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
index a58408890b56..5e7a2a99cd6c 100644
--- a/pkgs/development/python-modules/nicegui/default.nix
+++ b/pkgs/development/python-modules/nicegui/default.nix
@@ -30,6 +30,7 @@
   pywebview,
   requests,
   setuptools,
+  tmpdirAsHomeHook,
   typing-extensions,
   urllib3,
   uvicorn,
@@ -101,13 +102,10 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-selenium
     pytestCheckHook
+    tmpdirAsHomeHook
     webdriver-manager
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "nicegui" ];
 
   # chromedriver release doesn't seems to be supported, try with next release
diff --git a/pkgs/development/python-modules/niworkflows/default.nix b/pkgs/development/python-modules/niworkflows/default.nix
index 01330e74597c..078ceb4767c6 100644
--- a/pkgs/development/python-modules/niworkflows/default.nix
+++ b/pkgs/development/python-modules/niworkflows/default.nix
@@ -24,6 +24,7 @@
   seaborn,
   svgutils,
   templateflow,
+  tmpdirAsHomeHook,
   traits,
   transforms3d,
 }:
@@ -73,8 +74,10 @@ buildPythonPackage rec {
 
   env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
-  nativeCheckInputs = [ pytestCheckHook ];
-  preCheck = ''export HOME=$(mktemp -d)'';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
   pytestFlagsArray = [ "niworkflows" ];
   # try to download data:
   disabledTests = [
diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
index b4d602a8c1fb..b53d3a864753 100644
--- a/pkgs/development/python-modules/nox/default.nix
+++ b/pkgs/development/python-modules/nox/default.nix
@@ -9,6 +9,7 @@
   packaging,
   pytestCheckHook,
   pythonOlder,
+  tmpdirAsHomeHook,
   tomli,
   tox,
   uv,
@@ -55,11 +56,10 @@ buildPythonPackage rec {
     uv = [ uv ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "nox" ];
 
diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index e5ad4a7fa03b..d6c2f52aa42c 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -18,6 +18,7 @@
   writers,
   numba,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 
   config,
 
@@ -118,10 +119,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   preCheck = ''
-    export HOME="$(mktemp -d)"
     # https://github.com/NixOS/nixpkgs/issues/255262
     cd $out
   '';
diff --git a/pkgs/development/python-modules/nunavut/default.nix b/pkgs/development/python-modules/nunavut/default.nix
index c6650b4324e4..243096a3248e 100644
--- a/pkgs/development/python-modules/nunavut/default.nix
+++ b/pkgs/development/python-modules/nunavut/default.nix
@@ -6,6 +6,7 @@
   importlib-resources,
   pydsdl,
   pyyaml,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -25,17 +26,16 @@ buildPythonPackage rec {
       --replace "pydsdl ~= 1.16" "pydsdl"
   '';
 
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
+
   propagatedBuildInputs = [
     importlib-resources
     pydsdl
     pyyaml
   ];
 
-  # allow for writable directory for darwin
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
-
   # No tests in pypy package and no git tags yet for release versions, see
   # https://github.com/UAVCAN/nunavut/issues/182
   doCheck = false;
diff --git a/pkgs/development/python-modules/ofxtools/default.nix b/pkgs/development/python-modules/ofxtools/default.nix
index cbf5d5e3c0b2..800d8ee510d2 100644
--- a/pkgs/development/python-modules/ofxtools/default.nix
+++ b/pkgs/development/python-modules/ofxtools/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pytestCheckHook,
   pythonOlder,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -21,12 +22,10 @@ buildPythonPackage rec {
     hash = "sha256-NsImnD+erhpakQnl1neuHfSKiV6ipNBMPGKMDM0gwWc=";
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
-  # override $HOME directory:
-  #   error: [Errno 13] Permission denied: '/homeless-shelter'
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/csingley/ofxtools";
diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
index f0fa2543f0b8..8b775af4b020 100644
--- a/pkgs/development/python-modules/onnx/default.nix
+++ b/pkgs/development/python-modules/onnx/default.nix
@@ -22,6 +22,7 @@
   pillow,
   pytestCheckHook,
   tabulate,
+  tmpdirAsHomeHook,
 }:
 
 let
@@ -63,6 +64,7 @@ buildPythonPackage rec {
     pillow
     pytestCheckHook
     tabulate
+    tmpdirAsHomeHook
   ];
 
   postPatch = ''
@@ -93,8 +95,6 @@ buildPythonPackage rec {
   dontUseCmakeConfigure = true;
 
   preCheck = ''
-    export HOME=$(mktemp -d)
-
     # detecting source dir as a python package confuses pytest
     mv onnx/__init__.py onnx/__init__.py.hidden
   '';
diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
index 10b4f06d27e1..ce24cc7adf26 100644
--- a/pkgs/development/python-modules/openai-whisper/default.nix
+++ b/pkgs/development/python-modules/openai-whisper/default.nix
@@ -23,6 +23,7 @@
   # tests
   pytestCheckHook,
   scipy,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -55,13 +56,10 @@ buildPythonPackage rec {
     tqdm
   ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform triton) [ triton ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   nativeCheckInputs = [
     pytestCheckHook
     scipy
+    tmpdirAsHomeHook
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/orange-canvas-core/default.nix b/pkgs/development/python-modules/orange-canvas-core/default.nix
index 354e8e5d4f48..8d92112f182d 100644
--- a/pkgs/development/python-modules/orange-canvas-core/default.nix
+++ b/pkgs/development/python-modules/orange-canvas-core/default.nix
@@ -25,6 +25,7 @@
   qt5,
   pytest-qt,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 
   stdenv,
   gitUpdater,
@@ -63,7 +64,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "orangecanvas" ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
     export QT_QPA_PLATFORM_PLUGIN_PATH="${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins";
     export QT_QPA_PLATFORM=offscreen
@@ -72,6 +72,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-qt
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/orange-widget-base/default.nix b/pkgs/development/python-modules/orange-widget-base/default.nix
index de80a074f929..1153206fac66 100644
--- a/pkgs/development/python-modules/orange-widget-base/default.nix
+++ b/pkgs/development/python-modules/orange-widget-base/default.nix
@@ -15,6 +15,7 @@
   pytestCheckHook,
   pytest-qt,
   appnope,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -43,7 +44,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "orangewidget" ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
     export QT_QPA_PLATFORM_PLUGIN_PATH="${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins";
     export QT_QPA_PLATFORM=offscreen
@@ -52,6 +52,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-qt
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
index f54a39ca9b6a..0229c3481c99 100644
--- a/pkgs/development/python-modules/orange3/default.nix
+++ b/pkgs/development/python-modules/orange3/default.nix
@@ -14,6 +14,7 @@
   qt5,
   recommonmark,
   sphinx,
+  tmpdirAsHomeHook,
 
   # dependencies
   baycomp,
@@ -176,8 +177,11 @@ let
         name = "${self.name}-tests";
         inherit (self) src;
 
+        nativeCheckInputs = [
+          tmpdirAsHomeHook
+        ];
+
         preCheck = ''
-          export HOME=$(mktemp -d)
           export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
           export QT_QPA_PLATFORM_PLUGIN_PATH="${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins";
           export QT_QPA_PLATFORM=offscreen
diff --git a/pkgs/development/python-modules/osxphotos/default.nix b/pkgs/development/python-modules/osxphotos/default.nix
index 30a773718d11..4936679b2ef7 100644
--- a/pkgs/development/python-modules/osxphotos/default.nix
+++ b/pkgs/development/python-modules/osxphotos/default.nix
@@ -31,6 +31,7 @@
 
   pytestCheckHook,
   pytest-mock,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -84,12 +85,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mock
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTestPaths = [ "tests/test_comments.py" ];
   disabledTests = [
     "test_iphoto_info"
diff --git a/pkgs/development/python-modules/outlines/default.nix b/pkgs/development/python-modules/outlines/default.nix
index 82128f2383cb..387f825011c5 100644
--- a/pkgs/development/python-modules/outlines/default.nix
+++ b/pkgs/development/python-modules/outlines/default.nix
@@ -17,6 +17,7 @@
   nest-asyncio,
   numba,
   scipy,
+  tmpdirAsHomeHook,
   torch,
   transformers,
 }:
@@ -56,9 +57,16 @@ buildPythonPackage rec {
     pyairports
   ];
 
+  nativeCheckInputs = [
+    tmpdirAsHomeHook
+  ];
+
   checkPhase = ''
-    export HOME=$(mktemp -d)
+    runHook preCheck
+
     python3 -c 'import outlines'
+
+    runHook postCheck
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 241f60fa75fe..2112c26e1cfb 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -59,6 +59,7 @@
   pytest-asyncio,
   python,
   runtimeShell,
+  tmpdirAsHomeHook,
 }:
 
 let
@@ -175,6 +176,7 @@ let
         pytest-asyncio
         pytest-xdist
         pytestCheckHook
+        tmpdirAsHomeHook
       ]
       ++ lib.flatten (lib.attrValues optional-dependencies)
       ++ lib.optionals (stdenv.hostPlatform.isLinux) [
@@ -221,7 +223,6 @@ let
     # so change directory where `import .test` is able to be resolved
     preCheck =
       ''
-        export HOME=$TMPDIR
         export LC_ALL="en_US.UTF-8"
         cd $out/${python.sitePackages}/pandas
       ''
diff --git a/pkgs/development/python-modules/papermill/default.nix b/pkgs/development/python-modules/papermill/default.nix
index bbafe4f048a4..9970e05da1c5 100644
--- a/pkgs/development/python-modules/papermill/default.nix
+++ b/pkgs/development/python-modules/papermill/default.nix
@@ -27,6 +27,7 @@
   setuptools,
   tenacity,
   tqdm,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -75,15 +76,12 @@ buildPythonPackage rec {
       moto
       pytest-mock
       pytestCheckHook
+      tmpdirAsHomeHook
     ]
     ++ optional-dependencies.azure
     ++ optional-dependencies.s3
     ++ optional-dependencies.gcs;
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "papermill" ];
 
   disabledTests =
diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
index 3b99c37be970..29b7185d1e5f 100644
--- a/pkgs/development/python-modules/papis/default.nix
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -33,6 +33,7 @@
   pytestCheckHook,
   sphinx,
   sphinx-click,
+  tmpdirAsHomeHook,
 }:
 buildPythonPackage rec {
   pname = "papis";
@@ -83,12 +84,9 @@ buildPythonPackage rec {
     pytestCheckHook
     sphinx
     sphinx-click
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   pytestFlagsArray = [
     "papis"
     "tests"
diff --git a/pkgs/development/python-modules/pdfplumber/default.nix b/pkgs/development/python-modules/pdfplumber/default.nix
index caf163ba1d08..de7073704f54 100644
--- a/pkgs/development/python-modules/pdfplumber/default.nix
+++ b/pkgs/development/python-modules/pdfplumber/default.nix
@@ -12,6 +12,7 @@
   pytest-parallel,
   pytestCheckHook,
   pythonOlder,
+  tmpdirAsHomeHook,
   types-pillow,
   wand,
 }:
@@ -41,10 +42,6 @@ buildPythonPackage rec {
     wand
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   nativeCheckInputs = [
     ghostscript
     jupyterlab
@@ -53,6 +50,7 @@ buildPythonPackage rec {
     pandas-stubs
     pytest-parallel
     pytestCheckHook
+    tmpdirAsHomeHook
     types-pillow
   ];
 
diff --git a/pkgs/development/python-modules/pdm-backend/default.nix b/pkgs/development/python-modules/pdm-backend/default.nix
index 578d1fb96449..a0ed17e1c8c4 100644
--- a/pkgs/development/python-modules/pdm-backend/default.nix
+++ b/pkgs/development/python-modules/pdm-backend/default.nix
@@ -9,10 +9,11 @@
 
   # tests
   editables,
-  git,
+  gitMinimal,
   mercurial,
   pytestCheckHook,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -35,17 +36,16 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     editables
-    git
+    gitMinimal
     mercurial
     pytestCheckHook
     setuptools
+    tmpdirAsHomeHook
   ];
 
   preCheck = ''
     unset PDM_BUILD_SCM_VERSION
 
-    # tests require a configured git identity
-    export HOME=$TMPDIR
     git config --global user.name nixbld
     git config --global user.email nixbld@localhost
   '';
diff --git a/pkgs/development/python-modules/persim/default.nix b/pkgs/development/python-modules/persim/default.nix
index 060e3ff8ef72..8a8925e62600 100644
--- a/pkgs/development/python-modules/persim/default.nix
+++ b/pkgs/development/python-modules/persim/default.nix
@@ -12,6 +12,7 @@
   pytestCheckHook,
   pythonAtLeast,
   pythonOlder,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -36,11 +37,13 @@ buildPythonPackage rec {
     scipy
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   preCheck = ''
     # specifically needed for darwin
-    export HOME=$(mktemp -d)
     mkdir -p $HOME/.matplotlib
     echo "backend: ps" > $HOME/.matplotlib/matplotlibrc
   '';
diff --git a/pkgs/development/python-modules/pint/default.nix b/pkgs/development/python-modules/pint/default.nix
index 7127ebe3f798..046d1c16caf2 100644
--- a/pkgs/development/python-modules/pint/default.nix
+++ b/pkgs/development/python-modules/pint/default.nix
@@ -21,6 +21,7 @@
   numpy,
   matplotlib,
   uncertainties,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -60,14 +61,11 @@ buildPythonPackage rec {
     pytest-subtests
     pytest-benchmark
     matplotlib
+    tmpdirAsHomeHook
   ];
 
   pytestFlagsArray = [ "--benchmark-disable" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   meta = {
     changelog = "https://github.com/hgrecco/pint/blob/${version}/CHANGES";
     description = "Physical quantities module";
diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index 1188b6a2ce3c..a05e2e6adb8b 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -12,7 +12,8 @@
   pythonOlder,
   tomli,
   userpath,
-  git,
+  gitMinimal,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -48,13 +49,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    git
+    gitMinimal
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pytestFlagsArray = [
     "--ignore=tests/test_install_all_packages.py"
     # start local pypi server and use in tests
diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
index d230e237cec6..1a12846aab35 100644
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   auditwheel,
   buildPythonPackage,
-  git,
+  gitMinimal,
   greenlet,
   fetchFromGitHub,
   pyee,
@@ -14,6 +14,7 @@
   playwright-driver,
   nixosTests,
   nodejs,
+  tmpdirAsHomeHook,
 }:
 
 let
@@ -44,7 +45,6 @@ buildPythonPackage rec {
 
   postPatch = ''
     # if setuptools_scm is not listing files via git almost all python files are excluded
-    export HOME=$(mktemp -d)
     git init .
     git add -A .
     git config --global user.email "nixpkgs"
@@ -71,9 +71,10 @@ buildPythonPackage rec {
   '';
 
   nativeBuildInputs = [
-    git
+    gitMinimal
     setuptools-scm
     setuptools
+    tmpdirAsHomeHook
   ] ++ lib.optionals stdenv.hostPlatform.isLinux [ auditwheel ];
 
   pythonRelaxDeps = [
diff --git a/pkgs/development/python-modules/plotnine/default.nix b/pkgs/development/python-modules/plotnine/default.nix
index 53a0d1e6d940..4e56808cd908 100644
--- a/pkgs/development/python-modules/plotnine/default.nix
+++ b/pkgs/development/python-modules/plotnine/default.nix
@@ -18,6 +18,7 @@
   geopandas,
   pytestCheckHook,
   scikit-misc,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -52,12 +53,9 @@ buildPythonPackage rec {
     geopandas
     pytestCheckHook
     scikit-misc
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "plotnine" ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/plumbum/default.nix b/pkgs/development/python-modules/plumbum/default.nix
index be81d3e3d5dc..df2a5744b853 100644
--- a/pkgs/development/python-modules/plumbum/default.nix
+++ b/pkgs/development/python-modules/plumbum/default.nix
@@ -11,6 +11,7 @@
   pytest-timeout,
   pytestCheckHook,
   pythonOlder,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -42,12 +43,9 @@ buildPythonPackage rec {
     pytest-mock
     pytest-timeout
     pytestCheckHook
+    tmpdirAsHomeHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  preCheck = ''
-    export HOME=$TMP
-  '';
-
   disabledTests = [
     # broken in nix env
     "test_change_env"
diff --git a/pkgs/development/python-modules/plux/default.nix b/pkgs/development/python-modules/plux/default.nix
index 3c726b7d3b36..0bd59b7abd32 100644
--- a/pkgs/development/python-modules/plux/default.nix
+++ b/pkgs/development/python-modules/plux/default.nix
@@ -6,6 +6,7 @@
   setuptools,
   stevedore,
   wheel,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -28,11 +29,10 @@ buildPythonPackage rec {
 
   dependencies = [ stevedore ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "plugin.core" ];
 
diff --git a/pkgs/development/python-modules/podman/default.nix b/pkgs/development/python-modules/podman/default.nix
index 58abbbb9c0dc..2f34899c7898 100644
--- a/pkgs/development/python-modules/podman/default.nix
+++ b/pkgs/development/python-modules/podman/default.nix
@@ -9,6 +9,7 @@
   requests-mock,
   rich,
   setuptools,
+  tmpdirAsHomeHook,
   tomli,
   urllib3,
 }:
@@ -42,12 +43,9 @@ buildPythonPackage rec {
     fixtures
     pytestCheckHook
     requests-mock
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "podman" ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/pooch/default.nix b/pkgs/development/python-modules/pooch/default.nix
index ed35b18025ce..9b9648769c7f 100644
--- a/pkgs/development/python-modules/pooch/default.nix
+++ b/pkgs/development/python-modules/pooch/default.nix
@@ -11,6 +11,7 @@
   platformdirs,
   requests,
   tqdm,
+  tmpdirAsHomeHook,
   paramiko,
   xxhash,
 }:
@@ -46,11 +47,11 @@ buildPythonPackage rec {
       xxhash = [ xxhash ];
     };
   };
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   # tries to touch network
   disabledTests = [
diff --git a/pkgs/development/python-modules/pre-commit-hooks/default.nix b/pkgs/development/python-modules/pre-commit-hooks/default.nix
index a4aae5331b56..ccdcf9028c98 100644
--- a/pkgs/development/python-modules/pre-commit-hooks/default.nix
+++ b/pkgs/development/python-modules/pre-commit-hooks/default.nix
@@ -3,10 +3,11 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  git,
+  gitMinimal,
   pytestCheckHook,
   pythonOlder,
   ruamel-yaml,
+  tmpdirAsHomeHook,
   tomli,
 }:
 
@@ -27,8 +28,9 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ ruamel-yaml ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
   nativeCheckInputs = [
-    git
+    gitMinimal
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   # Note: this is not likely to ever work on Darwin
@@ -38,8 +40,6 @@ buildPythonPackage rec {
   # the tests require a functional git installation which requires a valid HOME
   # directory.
   preCheck = ''
-    export HOME="$(mktemp -d)"
-
     git config --global user.name "Nix Builder"
     git config --global user.email "nix-builder@nixos.org"
     git init .
diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
index 5b5eee10365f..43e556bffd22 100644
--- a/pkgs/development/python-modules/proton-vpn-api-core/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
@@ -15,6 +15,7 @@
   distro,
   pytestCheckHook,
   pytest-cov-stub,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -29,6 +30,10 @@ buildPythonPackage rec {
     hash = "sha256-ldIslr2qiwClQW6rWNbEAAkUbdJfCzvUIkCuoajP2M4=";
   };
 
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
+
   build-system = [
     setuptools
   ];
@@ -59,11 +64,6 @@ buildPythonPackage rec {
     pytest-cov-stub
   ];
 
-  postInstall = ''
-    # Needed for Permission denied: '/homeless-shelter'
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     # Permission denied: '/run'
     "test_ensure_configuration_file_is_created"
diff --git a/pkgs/development/python-modules/proton-vpn-network-manager/default.nix b/pkgs/development/python-modules/proton-vpn-network-manager/default.nix
index 3fdd597bd6cc..7b7fed74dd9d 100644
--- a/pkgs/development/python-modules/proton-vpn-network-manager/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-network-manager/default.nix
@@ -15,6 +15,7 @@
   pytest-asyncio,
   pytestCheckHook,
   pytest-cov-stub,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -65,13 +66,9 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-cov-stub
     pytest-asyncio
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    # Needed for Permission denied: '/homeless-shelter'
-    export HOME=$(mktemp -d)
-  '';
-
   meta = {
     description = "Provides the necessary functionality for other ProtonVPN components to interact with NetworkManager";
     homepage = "https://github.com/ProtonVPN/python-proton-vpn-network-manager";
diff --git a/pkgs/development/python-modules/proxy-db/default.nix b/pkgs/development/python-modules/proxy-db/default.nix
index 9eca7c975861..54aa019f6483 100644
--- a/pkgs/development/python-modules/proxy-db/default.nix
+++ b/pkgs/development/python-modules/proxy-db/default.nix
@@ -10,6 +10,7 @@
   requests-mock,
   six,
   sqlalchemy,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -37,12 +38,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     requests-mock
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "proxy_db" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/proxy-py/default.nix b/pkgs/development/python-modules/proxy-py/default.nix
index 2960926ef497..abfdb74ca25f 100644
--- a/pkgs/development/python-modules/proxy-py/default.nix
+++ b/pkgs/development/python-modules/proxy-py/default.nix
@@ -18,6 +18,7 @@
   pythonOlder,
   requests,
   setuptools-scm,
+  tmpdirAsHomeHook,
   typing-extensions,
 }:
 
@@ -60,14 +61,11 @@ buildPythonPackage rec {
     pytest-xdist
     pytestCheckHook
     requests
+    tmpdirAsHomeHook
   ];
 
   __darwinAllowLocalNetworking = true;
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   disabledTests = [
     # Test requires network access
     "http"
diff --git a/pkgs/development/python-modules/pudb/default.nix b/pkgs/development/python-modules/pudb/default.nix
index 08abae48d113..30070a7e0f20 100644
--- a/pkgs/development/python-modules/pudb/default.nix
+++ b/pkgs/development/python-modules/pudb/default.nix
@@ -11,6 +11,7 @@
   pytest-mock,
   pytestCheckHook,
   pythonOlder,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -38,12 +39,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-mock
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   pythonImportsCheck = [ "pudb" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/pulsectl/default.nix b/pkgs/development/python-modules/pulsectl/default.nix
index 51132de4d5f6..c638fff40c83 100644
--- a/pkgs/development/python-modules/pulsectl/default.nix
+++ b/pkgs/development/python-modules/pulsectl/default.nix
@@ -8,6 +8,7 @@
   stdenv,
   pulseaudio,
   unittestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -34,12 +35,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     unittestCheckHook
     pulseaudio
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   meta = with lib; {
     description = "Python high-level interface and ctypes-based bindings for PulseAudio (libpulse)";
     homepage = "https://github.com/mk-fg/python-pulse-control";
diff --git a/pkgs/development/python-modules/pycookiecheat/default.nix b/pkgs/development/python-modules/pycookiecheat/default.nix
index 97f3c9a407ad..73819be3ece8 100644
--- a/pkgs/development/python-modules/pycookiecheat/default.nix
+++ b/pkgs/development/python-modules/pycookiecheat/default.nix
@@ -10,6 +10,7 @@
   playwright,
   setuptools,
   setuptools-scm,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -44,14 +45,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     playwright
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   pythonImportsCheck = [ "pycookiecheat" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     # Tests want to use playwright executable
     "test_fake_cookie"
diff --git a/pkgs/development/python-modules/pycurl/default.nix b/pkgs/development/python-modules/pycurl/default.nix
index 40aa79a8a7e9..575203879bf0 100644
--- a/pkgs/development/python-modules/pycurl/default.nix
+++ b/pkgs/development/python-modules/pycurl/default.nix
@@ -11,6 +11,7 @@
   flaky,
   flask,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -51,6 +52,7 @@ buildPythonPackage rec {
     flaky
     flask
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   __darwinAllowLocalNetworking = true;
@@ -60,10 +62,6 @@ buildPythonPackage rec {
     "tests"
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   disabledTests =
     [
       # tests that require network access
diff --git a/pkgs/development/python-modules/pycyphal/default.nix b/pkgs/development/python-modules/pycyphal/default.nix
index 28cda484050c..9b11b7b40d9e 100644
--- a/pkgs/development/python-modules/pycyphal/default.nix
+++ b/pkgs/development/python-modules/pycyphal/default.nix
@@ -11,6 +11,7 @@
   pyserial,
   pytestCheckHook,
   pytest-asyncio,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -45,10 +46,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
+    tmpdirAsHomeHook
   ] ++ builtins.foldl' (x: y: x ++ y) [ ] (builtins.attrValues optional-dependencies);
 
   preCheck = ''
-    export HOME=$TMPDIR
     export PYTHONASYNCIODEBUG=1
     python -c ${lib.escapeShellArg ''
       import pycyphal
diff --git a/pkgs/development/python-modules/pydantic-settings/default.nix b/pkgs/development/python-modules/pydantic-settings/default.nix
index 8b2c48c1fb09..ce4feed2052f 100644
--- a/pkgs/development/python-modules/pydantic-settings/default.nix
+++ b/pkgs/development/python-modules/pydantic-settings/default.nix
@@ -9,6 +9,7 @@
   pytestCheckHook,
   pytest-examples,
   pytest-mock,
+  tmpdirAsHomeHook,
 }:
 
 let
@@ -39,6 +40,7 @@ let
       pytestCheckHook
       pytest-examples
       pytest-mock
+      tmpdirAsHomeHook
     ];
 
     disabledTests = [
@@ -46,10 +48,6 @@ let
       "test_docs_examples[docs/index.md:212-246]"
     ];
 
-    preCheck = ''
-      export HOME=$TMPDIR
-    '';
-
     # ruff is a dependency of pytest-examples which is required to run the tests.
     # We do not want all of the downstream packages that depend on pydantic-settings to also depend on ruff.
     doCheck = false;
diff --git a/pkgs/development/python-modules/pydantic/1.nix b/pkgs/development/python-modules/pydantic/1.nix
index cfd0df8c7603..962a4ed2625d 100644
--- a/pkgs/development/python-modules/pydantic/1.nix
+++ b/pkgs/development/python-modules/pydantic/1.nix
@@ -10,6 +10,7 @@
   pythonAtLeast,
   pythonOlder,
   setuptools,
+  tmpdirAsHomeHook,
   typing-extensions,
   libxcrypt,
 }:
@@ -45,6 +46,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-mock
     pytest7CheckHook
+    tmpdirAsHomeHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   pytestFlagsArray = [
@@ -53,10 +55,6 @@ buildPythonPackage rec {
     "ignore::pytest.PytestReturnNotNoneWarning"
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = lib.optionals (pythonAtLeast "3.12") [
     # depends on distuils
     "test_cython_function_untouched"
diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index 3aa0d0aa2bad..fb488a4f6af0 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -25,6 +25,7 @@
   pytest-mock,
   eval-type-backport,
   rich,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -66,12 +67,12 @@ buildPythonPackage rec {
       pytest-mock
       pytestCheckHook
       rich
+      tmpdirAsHomeHook
     ]
     ++ lib.flatten (lib.attrValues optional-dependencies)
     ++ lib.optionals (pythonOlder "3.10") [ eval-type-backport ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     substituteInPlace pyproject.toml \
       --replace-fail "'--benchmark-columns', 'min,mean,stddev,outliers,rounds,iterations'," "" \
       --replace-fail "'--benchmark-group-by', 'group'," "" \
diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
index 13fbb8e4d0d5..08f45176a16a 100644
--- a/pkgs/development/python-modules/pydicom/default.nix
+++ b/pkgs/development/python-modules/pydicom/default.nix
@@ -13,6 +13,7 @@
   pillow,
   pylibjpeg,
   pylibjpeg-libjpeg,
+  tmpdirAsHomeHook,
 }:
 let
   # Pydicom needs pydicom-data to run some tests. If these files aren't downloaded
@@ -55,13 +56,15 @@ buildPythonPackage rec {
     ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.pixeldata;
+  nativeCheckInputs = [ 
+    pytestCheckHook 
+    tmpdirAsHomeHook
+  ] ++ optional-dependencies.pixeldata;
 
   # Setting $HOME to prevent pytest to try to create a folder inside
   # /homeless-shelter which is read-only.
   # Linking pydicom-data dicom files to $HOME/.pydicom/data
   preCheck = ''
-    export HOME=$TMP/test-home
     mkdir -p $HOME/.pydicom/
     ln -s ${test_data}/data_store/data $HOME/.pydicom/data
   '';
diff --git a/pkgs/development/python-modules/pydsdl/default.nix b/pkgs/development/python-modules/pydsdl/default.nix
index f9e09eb5cebc..b43998a5f764 100644
--- a/pkgs/development/python-modules/pydsdl/default.nix
+++ b/pkgs/development/python-modules/pydsdl/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -18,12 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-Q6Zt7qiFZvTK2pF4nWfHbjwQHZffzKOad6X/HQ94EUo=";
   };
 
-  build-system = [ setuptools ];
+  nativeBuildInputs = [ tmpdirAsHomeHook ];
 
-  # allow for writable directory for darwin
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
+  build-system = [ setuptools ];
 
   pythonImportsCheck = [ "pydsdl" ];
 
diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
index 134aec2cb952..4bca8148c8bd 100644
--- a/pkgs/development/python-modules/pygame-ce/default.nix
+++ b/pkgs/development/python-modules/pygame-ce/default.nix
@@ -26,6 +26,7 @@
   numpy,
 
   pygame-gui,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -108,6 +109,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     numpy
+    tmpdirAsHomeHook
   ];
 
   preConfigure = ''
@@ -123,7 +125,6 @@ buildPythonPackage rec {
     };
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     # No audio or video device in test environment
     export SDL_VIDEODRIVER=dummy
     export SDL_AUDIODRIVER=disk
diff --git a/pkgs/development/python-modules/pygame-gui/default.nix b/pkgs/development/python-modules/pygame-gui/default.nix
index c9ca90d1ca0f..f3d007e0b66c 100644
--- a/pkgs/development/python-modules/pygame-gui/default.nix
+++ b/pkgs/development/python-modules/pygame-gui/default.nix
@@ -9,6 +9,7 @@
   pygame-ce,
   python-i18n,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -36,10 +37,12 @@ buildPythonPackage rec {
       --replace-fail "xsel" "${lib.getExe pkgs.xsel}"
   '';
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   preCheck = ''
-    export HOME=$TMPDIR
     export SDL_VIDEODRIVER=dummy
   '';
 
diff --git a/pkgs/development/python-modules/pygmt/default.nix b/pkgs/development/python-modules/pygmt/default.nix
index c48234d706ca..7d7a14442bc4 100644
--- a/pkgs/development/python-modules/pygmt/default.nix
+++ b/pkgs/development/python-modules/pygmt/default.nix
@@ -14,6 +14,7 @@
   ipython,
   ghostscript,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -35,7 +36,10 @@ buildPythonPackage rec {
       --replace-fail "env.get(\"GMT_LIBRARY_PATH\")" "env.get(\"GMT_LIBRARY_PATH\", \"${gmt}/lib\")"
   '';
 
-  nativeBuildInputs = [ setuptools-scm ];
+  nativeBuildInputs = [
+    setuptools-scm
+    tmpdirAsHomeHook
+  ];
 
   propagatedBuildInputs = [
     numpy
@@ -55,10 +59,6 @@ buildPythonPackage rec {
   # The *entire* test suite requires network access
   doCheck = false;
 
-  postBuild = ''
-    export HOME=$TMP
-  '';
-
   pythonImportsCheck = [ "pygmt" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/pyhiveapi/default.nix b/pkgs/development/python-modules/pyhiveapi/default.nix
index 48a7b7492ebd..43aef18d5bf6 100644
--- a/pkgs/development/python-modules/pyhiveapi/default.nix
+++ b/pkgs/development/python-modules/pyhiveapi/default.nix
@@ -11,6 +11,7 @@
   aiohttp,
   pyquery,
   loguru,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -35,6 +36,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     setuptools
     unasync
+    tmpdirAsHomeHook
   ];
 
   propagatedBuildInputs = [
@@ -49,11 +51,6 @@ buildPythonPackage rec {
   # tests are not functional yet
   doCheck = false;
 
-  postBuild = ''
-    # pyhiveapi accesses $HOME upon importing
-    export HOME=$TMPDIR
-  '';
-
   pythonImportsCheck = [ "pyhiveapi" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/pykcs11/tests.nix b/pkgs/development/python-modules/pykcs11/tests.nix
index 00468733ae30..7afda4b9c9e7 100644
--- a/pkgs/development/python-modules/pykcs11/tests.nix
+++ b/pkgs/development/python-modules/pykcs11/tests.nix
@@ -4,6 +4,7 @@
   pykcs11,
   pytestCheckHook,
   softhsm,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage {
@@ -20,10 +21,10 @@ buildPythonPackage {
     asn1crypto
     pykcs11
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     export PYKCS11LIB=${softhsm}/lib/softhsm/libsofthsm2.so
     export SOFTHSM2_CONF=$HOME/softhsm2.conf
     echo "directories.tokendir = $HOME/tokens" > $HOME/softhsm2.conf
diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
index 112d9392d80d..6c624de6043b 100644
--- a/pkgs/development/python-modules/pylama/default.nix
+++ b/pkgs/development/python-modules/pylama/default.nix
@@ -14,6 +14,7 @@
   setuptools,
   pylint,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 let
@@ -55,12 +56,9 @@ let
     nativeCheckInputs = [
       pylint
       pytestCheckHook
+      tmpdirAsHomeHook
     ];
 
-    preCheck = ''
-      export HOME=$TEMP
-    '';
-
     disabledTests = [
       "test_quotes" # FIXME package pylama-quotes
       "test_radon" # FIXME package radon
diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
index 3f587808a0e9..0bdda02e2b05 100644
--- a/pkgs/development/python-modules/pylint/default.nix
+++ b/pkgs/development/python-modules/pylint/default.nix
@@ -16,6 +16,7 @@
   pythonOlder,
   requests,
   setuptools,
+  tmpdirAsHomeHook,
   tomli,
   tomlkit,
   typing-extensions,
@@ -57,6 +58,7 @@ buildPythonPackage rec {
     pytest-xdist
     pytest7CheckHook
     requests
+    tmpdirAsHomeHook
     typing-extensions
   ];
 
@@ -72,10 +74,6 @@ buildPythonPackage rec {
 
   dontUseSetuptoolsCheck = true;
 
-  preCheck = ''
-    export HOME=$TEMPDIR
-  '';
-
   disabledTestPaths = [
     "tests/benchmark"
     # tests miss multiple input files
diff --git a/pkgs/development/python-modules/pymongo-inmemory/default.nix b/pkgs/development/python-modules/pymongo-inmemory/default.nix
index b17502b730db..10307273b405 100644
--- a/pkgs/development/python-modules/pymongo-inmemory/default.nix
+++ b/pkgs/development/python-modules/pymongo-inmemory/default.nix
@@ -6,6 +6,7 @@
   poetry-core,
   pymongo,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -40,17 +41,16 @@ buildPythonPackage rec {
 
   dependencies = [ pymongo ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   disabledTestPaths = [
     # new test with insufficient monkey patching, try to remove on next bump
     "tests/unit/test_mongod.py"
   ];
 
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
   pythonImportsCheck = [ "pymongo_inmemory" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/pyomo/default.nix b/pkgs/development/python-modules/pyomo/default.nix
index 2a9b47803c2c..12a8b7f7cbef 100644
--- a/pkgs/development/python-modules/pyomo/default.nix
+++ b/pkgs/development/python-modules/pyomo/default.nix
@@ -7,6 +7,7 @@
   pytestCheckHook,
   pythonOlder,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -30,14 +31,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     parameterized
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   pythonImportsCheck = [ "pyomo" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   disabledTestPaths = [
     # Don't test the documentation and the examples
     "doc/"
diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 1ca5e1bfca12..dc6b0cc781f9 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -23,6 +23,7 @@
 
   # tests
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 let
@@ -63,11 +64,12 @@ buildPythonPackage rec {
     pytools
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
-
     # https://github.com/NixOS/nixpkgs/issues/255262
     cd $out
   '';
diff --git a/pkgs/development/python-modules/pyosf/default.nix b/pkgs/development/python-modules/pyosf/default.nix
index e3b4257da4e8..3b4e857f9981 100644
--- a/pkgs/development/python-modules/pyosf/default.nix
+++ b/pkgs/development/python-modules/pyosf/default.nix
@@ -5,6 +5,7 @@
   pythonOlder,
   setuptools,
   requests,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -26,7 +27,7 @@ buildPythonPackage rec {
       --replace-fail "'pytest-runner', " ""
   '';
 
-  preBuild = "export HOME=$TMP";
+  nativeBuildInputs = [ tmpdirAsHomeHook ];
 
   build-system = [ setuptools ];
 
diff --git a/pkgs/development/python-modules/pyosohotwaterapi/default.nix b/pkgs/development/python-modules/pyosohotwaterapi/default.nix
index 8646817f7a8d..b9be795f76ed 100644
--- a/pkgs/development/python-modules/pyosohotwaterapi/default.nix
+++ b/pkgs/development/python-modules/pyosohotwaterapi/default.nix
@@ -7,6 +7,7 @@
   numpy,
   pythonOlder,
   setuptools,
+  tmpdirAsHomeHook,
   unasync,
   urllib3,
 }:
@@ -25,6 +26,10 @@ buildPythonPackage rec {
     hash = "sha256-7FLGmmndrFqSl4oC8QFIYNlFJPr+xbiZG5ZRt4vx8+s=";
   };
 
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
+
   # https://github.com/osohotwateriot/apyosohotwaterapi/pull/3
   pythonRemoveDeps = [ "pre-commit" ];
 
@@ -40,10 +45,6 @@ buildPythonPackage rec {
     urllib3
   ];
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
-
   # Module has no tests
   doCheck = false;
 
diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
index 1b9dc08d6720..ca25e29504f7 100644
--- a/pkgs/development/python-modules/pypass/default.nix
+++ b/pkgs/development/python-modules/pypass/default.nix
@@ -14,6 +14,7 @@
   pytestCheckHook,
   setuptools,
   substituteAll,
+  tmpdirAsHomeHook,
   tree,
   xclip,
 }:
@@ -57,11 +58,13 @@ buildPythonPackage rec {
     pexpect
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   # Configuration so that the tests work
   preCheck = ''
-    export HOME=$(mktemp -d)
     export GNUPGHOME=pypass/tests/gnupg
     ${git}/bin/git config --global user.email "nix-builder@nixos.org"
     ${git}/bin/git config --global user.name "Nix Builder"
diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
index c998ff590949..c233f2dbebb8 100644
--- a/pkgs/development/python-modules/pypiserver/default.nix
+++ b/pkgs/development/python-modules/pypiserver/default.nix
@@ -9,6 +9,7 @@
   pythonOlder,
   setuptools-git,
   setuptools,
+  tmpdirAsHomeHook,
   twine,
   watchdog,
   webtest,
@@ -54,6 +55,7 @@ buildPythonPackage rec {
     twine
     webtest
     build
+    tmpdirAsHomeHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   __darwinAllowLocalNetworking = true;
@@ -63,10 +65,6 @@ buildPythonPackage rec {
     (allow mach-lookup (global-name "com.apple.FSEvents"))
   '';
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   disabledTests = [
     # Fails to install the package
     "test_hash_algos"
diff --git a/pkgs/development/python-modules/pyqtdarktheme/default.nix b/pkgs/development/python-modules/pyqtdarktheme/default.nix
index 2d4841227071..85d3148695bc 100644
--- a/pkgs/development/python-modules/pyqtdarktheme/default.nix
+++ b/pkgs/development/python-modules/pyqtdarktheme/default.nix
@@ -12,6 +12,7 @@
   pytest-qt,
   pytestCheckHook,
   qt5,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -39,6 +40,7 @@ buildPythonPackage rec {
     pytest-mock
     pytest-qt
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   pythonImportsCheck = [ "qdarktheme" ];
@@ -48,7 +50,6 @@ buildPythonPackage rec {
   '';
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
     export QT_QPA_PLATFORM_PLUGIN_PATH="${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins";
     export QT_QPA_PLATFORM=offscreen
diff --git a/pkgs/development/python-modules/pyreadstat/default.nix b/pkgs/development/python-modules/pyreadstat/default.nix
index fcf1d720c49a..637f31cee4a4 100644
--- a/pkgs/development/python-modules/pyreadstat/default.nix
+++ b/pkgs/development/python-modules/pyreadstat/default.nix
@@ -10,6 +10,7 @@
   pythonOlder,
   readstat,
   setuptools,
+  tmpdirAsHomeHook,
   zlib,
 }:
 
@@ -41,9 +42,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyreadstat" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
+  nativeCheckInputs = [
+    tmpdirAsHomeHook
+  ];
 
   checkPhase = ''
     runHook preCheck
diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
index b13d9746dd38..9277c7d9c183 100644
--- a/pkgs/development/python-modules/pysam/default.nix
+++ b/pkgs/development/python-modules/pysam/default.nix
@@ -12,6 +12,7 @@
   pytestCheckHook,
   setuptools,
   samtools,
+  tmpdirAsHomeHook,
   zlib,
 }:
 
@@ -57,10 +58,10 @@ buildPythonPackage rec {
     pytestCheckHook
     bcftools
     htslib
+    tmpdirAsHomeHook
   ];
 
   preCheck = ''
-    export HOME=$TMPDIR
     make -C tests/pysam_data
     make -C tests/cbcf_data
     make -C tests/tabix_data
diff --git a/pkgs/development/python-modules/pyshark/default.nix b/pkgs/development/python-modules/pyshark/default.nix
index 3710af7db272..469669ff1dcd 100644
--- a/pkgs/development/python-modules/pyshark/default.nix
+++ b/pkgs/development/python-modules/pyshark/default.nix
@@ -11,6 +11,7 @@
   pytestCheckHook,
   pythonOlder,
   termcolor,
+  tmpdirAsHomeHook,
   wireshark-cli,
 }:
 
@@ -54,13 +55,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     py
     pytestCheckHook
+    tmpdirAsHomeHook
     wireshark-cli
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests =
     [
       # flaky
diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 8f775149f1f5..4acafbfbc5ad 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -26,6 +26,7 @@
   pytestCheckHook,
   tensorflow-probability,
   pythonAtLeast,
+  tmpdirAsHomeHook,
 
   nix-update-script,
 }:
@@ -42,6 +43,10 @@ buildPythonPackage rec {
     hash = "sha256-pREyBedkF9MW7g3Bctnk8C9vVbRTsLLreldxlqDdHVI=";
   };
 
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
+
   pythonRelaxDeps = [
     "scipy"
   ];
@@ -71,10 +76,6 @@ buildPythonPackage rec {
     tensorflow-probability
   ];
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "pytensor" ];
 
   # Ensure that the installed package is used instead of the source files from the current workdir
diff --git a/pkgs/development/python-modules/pytest-ansible/default.nix b/pkgs/development/python-modules/pytest-ansible/default.nix
index 0ddb147a32a0..950317788e61 100644
--- a/pkgs/development/python-modules/pytest-ansible/default.nix
+++ b/pkgs/development/python-modules/pytest-ansible/default.nix
@@ -12,6 +12,7 @@
   pythonOlder,
   setuptools,
   setuptools-scm,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -46,11 +47,10 @@ buildPythonPackage rec {
     packaging
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pytestFlagsArray = [ "tests/" ];
 
diff --git a/pkgs/development/python-modules/pytest-notebook/default.nix b/pkgs/development/python-modules/pytest-notebook/default.nix
index 69529207feac..6cc9b934464e 100644
--- a/pkgs/development/python-modules/pytest-notebook/default.nix
+++ b/pkgs/development/python-modules/pytest-notebook/default.nix
@@ -15,6 +15,7 @@
   pytest-cov-stub,
   pytest-regressions,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -57,12 +58,9 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytest-regressions
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME="$TEMP"
-  '';
-
   disabledTests = [
     "test_diff_to_string"
     "test_execute_notebook_with_coverage"
diff --git a/pkgs/development/python-modules/pytest-testinfra/default.nix b/pkgs/development/python-modules/pytest-testinfra/default.nix
index 888233166693..bd116225e68e 100644
--- a/pkgs/development/python-modules/pytest-testinfra/default.nix
+++ b/pkgs/development/python-modules/pytest-testinfra/default.nix
@@ -10,6 +10,7 @@
   pywinrm,
   salt,
   setuptools-scm,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -33,12 +34,12 @@ buildPythonPackage rec {
     pytest-xdist
     pywinrm
     salt
+    tmpdirAsHomeHook
   ];
 
   # Markers don't get added when docker is not available (leads to warnings):
   # https://github.com/pytest-dev/pytest-testinfra/blob/9.0.0/test/conftest.py#L223
   preCheck = ''
-    export HOME=$(mktemp -d)
     sed -i '54imarkers = \
     \ttestinfra_hosts(host_selector): mark test to run on selected hosts \
     \tdestructive: mark test as destructive \
diff --git a/pkgs/development/python-modules/python-bugzilla/default.nix b/pkgs/development/python-modules/python-bugzilla/default.nix
index 1aa40b81c0fb..fe499bbf35da 100644
--- a/pkgs/development/python-modules/python-bugzilla/default.nix
+++ b/pkgs/development/python-modules/python-bugzilla/default.nix
@@ -7,6 +7,7 @@
   responses,
   pytestCheckHook,
   glibcLocalesUtf8,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -28,13 +29,9 @@ buildPythonPackage rec {
     pytestCheckHook
     glibcLocalesUtf8
     responses
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    mkdir -p check-phase
-    export HOME=$(pwd)/check-phase
-  '';
-
   meta = with lib; {
     homepage = "https://github.com/python-bugzilla/python-bugzilla";
     description = "Bugzilla XMLRPC access module";
diff --git a/pkgs/development/python-modules/python-lsp-server/default.nix b/pkgs/development/python-modules/python-lsp-server/default.nix
index 41b0ed328669..39926129fe36 100644
--- a/pkgs/development/python-modules/python-lsp-server/default.nix
+++ b/pkgs/development/python-modules/python-lsp-server/default.nix
@@ -36,6 +36,7 @@
   pandas,
   pytest-cov-stub,
   pytestCheckHook,
+  tmpdirAsHomeHook,
   websockets,
 
   testers,
@@ -112,6 +113,7 @@ buildPythonPackage rec {
     pandas
     pytest-cov-stub
     pytestCheckHook
+    tmpdirAsHomeHook
   ] ++ optional-dependencies.all;
 
   disabledTests = [
@@ -127,10 +129,6 @@ buildPythonPackage rec {
     "test_jedi_completion_with_fuzzy_enabled"
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   pythonImportsCheck = [
     "pylsp"
     "pylsp.python_lsp"
diff --git a/pkgs/development/python-modules/pytorch-metric-learning/default.nix b/pkgs/development/python-modules/pytorch-metric-learning/default.nix
index af57233b9cf2..81acd62d8f7f 100644
--- a/pkgs/development/python-modules/pytorch-metric-learning/default.nix
+++ b/pkgs/development/python-modules/pytorch-metric-learning/default.nix
@@ -22,6 +22,7 @@
   # tests
   cudaSupport ? config.cudaSupport,
   pytestCheckHook,
+  tmpdirAsHomeHook,
   torchvision,
 }:
 
@@ -64,7 +65,6 @@ buildPythonPackage rec {
   };
 
   preCheck = ''
-    export HOME=$TMP
     export TEST_DEVICE=cpu
     export TEST_DTYPES=float32,float64  # half-precision tests fail on CPU
   '';
@@ -72,6 +72,7 @@ buildPythonPackage rec {
   # package only requires `unittest`, but use `pytest` to exclude tests
   nativeCheckInputs = [
     pytestCheckHook
+    tmpdirAsHomeHook
     torchvision
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
diff --git a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
index ce0328f6f2e0..ea41f10d5432 100644
--- a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
+++ b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
@@ -13,6 +13,7 @@
   pytest-mock,
   pyvisa-sim,
   stdenv,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -29,6 +30,10 @@ buildPythonPackage rec {
     sha256 = "sha256-/W5oC5iqYifMR3/s7aSQ2yTJNmkemkc0KVxIU0Es3zY=";
   };
 
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
+
   build-system = [
     setuptools
     versioningit
@@ -59,10 +64,6 @@ buildPythonPackage rec {
       "test_stability_diagram_external"
     ];
 
-  postInstall = ''
-    export HOME="$TMPDIR"
-  '';
-
   meta = {
     description = "User contributed drivers for QCoDeS";
     homepage = "https://github.com/QCoDeS/Qcodes_contrib_drivers";
diff --git a/pkgs/development/python-modules/qcodes/default.nix b/pkgs/development/python-modules/qcodes/default.nix
index f2528a213b08..dc4c2c22ed35 100644
--- a/pkgs/development/python-modules/qcodes/default.nix
+++ b/pkgs/development/python-modules/qcodes/default.nix
@@ -55,6 +55,7 @@
   pytest-rerunfailures,
   pytest-xdist,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -69,6 +70,10 @@ buildPythonPackage rec {
     hash = "sha256-oNJVOz2FMMhUkYIajeWwRmHzLcXu5qTSQzjk0gciOnE=";
   };
 
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
+
   build-system = [
     setuptools
     versioningit
@@ -191,10 +196,6 @@ buildPythonPackage rec {
       --replace-fail 'asyncio_default_fixture_loop_scope = "function"' ""
   '';
 
-  postInstall = ''
-    export HOME="$TMPDIR"
-  '';
-
   meta = {
     description = "Python-based data acquisition framework";
     changelog = "https://github.com/QCoDeS/Qcodes/releases/tag/v${version}";
diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
index 62c404ff9720..150e23db8678 100644
--- a/pkgs/development/python-modules/qiskit-aer/default.nix
+++ b/pkgs/development/python-modules/qiskit-aer/default.nix
@@ -20,6 +20,7 @@
   scikit-build,
   # Check Inputs
   pytestCheckHook,
+  tmpdirAsHomeHook,
   ddt,
   fixtures,
   pytest-timeout,
@@ -125,6 +126,7 @@ buildPythonPackage rec {
     pytest-timeout
     qiskit-terra
     testtools
+    tmpdirAsHomeHook
   ];
 
   pytestFlagsArray = [
@@ -134,7 +136,6 @@ buildPythonPackage rec {
 
   preCheck = ''
     # Tests include a compiled "circuit" which is auto-built in $HOME
-    export HOME=$(mktemp -d)
     # move tests b/c by default try to find (missing) cython-ized code in /build/source dir
     cp -r $TMP/$sourceRoot/test $HOME
 
diff --git a/pkgs/development/python-modules/qiskit-ignis/default.nix b/pkgs/development/python-modules/qiskit-ignis/default.nix
index a51ad99805b9..060835860224 100644
--- a/pkgs/development/python-modules/qiskit-ignis/default.nix
+++ b/pkgs/development/python-modules/qiskit-ignis/default.nix
@@ -20,6 +20,7 @@
   ddt,
   pyfakefs,
   qiskit-aer,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -51,14 +52,12 @@ buildPythonPackage rec {
   # Tests
   pythonImportsCheck = [ "qiskit.ignis" ];
   dontUseSetuptoolsCheck = true;
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
   nativeCheckInputs = [
     pytestCheckHook
     ddt
     pyfakefs
     qiskit-aer
+    tmpdirAsHomeHook
   ];
   disabledTests =
     [
diff --git a/pkgs/development/python-modules/qtile-bonsai/default.nix b/pkgs/development/python-modules/qtile-bonsai/default.nix
index 38f10c885182..0abaefdf352b 100644
--- a/pkgs/development/python-modules/qtile-bonsai/default.nix
+++ b/pkgs/development/python-modules/qtile-bonsai/default.nix
@@ -12,6 +12,7 @@
   pyvirtualdisplay,
   pytestCheckHook,
   qtile,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -43,12 +44,9 @@ buildPythonPackage rec {
     xcffib
     qtile
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTestPaths = [
     # Needs a running DBUS
     "tests/integration/test_layout.py"
diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
index a7ac00187a39..99c6241bf4bd 100644
--- a/pkgs/development/python-modules/qtile-extras/default.nix
+++ b/pkgs/development/python-modules/qtile-extras/default.nix
@@ -15,6 +15,7 @@
   qtile,
   requests,
   setuptools-scm,
+  tmpdirAsHomeHook,
   xorgserver,
 }:
 
@@ -45,6 +46,7 @@ buildPythonPackage rec {
     python-dateutil
     qtile
     requests
+    tmpdirAsHomeHook
     xorgserver
     # stravalib  # marked as broken due to https://github.com/stravalib/stravalib/issues/379
   ];
@@ -77,7 +79,6 @@ buildPythonPackage rec {
   ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     export GDK_PIXBUF_MODULE_FILE=${librsvg}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache
     sed -i 's#/usr/bin/sleep#sleep#' test/widget/test_snapcast.py
   '';
diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
index 14fbd3a853d8..f15bd74668bb 100644
--- a/pkgs/development/python-modules/qutip/default.nix
+++ b/pkgs/development/python-modules/qutip/default.nix
@@ -16,6 +16,7 @@
   pythonOlder,
   scipy,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -53,6 +54,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-rerunfailures
+    tmpdirAsHomeHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   # QuTiP tries to access the home directory to create an rc file for us.
@@ -60,7 +62,6 @@ buildPythonPackage rec {
   # This is due to the Cython-compiled modules not being in the correct location
   # of the source tree.
   preCheck = ''
-    export HOME=$(mktemp -d);
     export OMP_NUM_THREADS=$NIX_BUILD_CORES
     mkdir -p test && cd test
   '';
diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
index e47fd1f14b35..7ae1814539d5 100644
--- a/pkgs/development/python-modules/radian/default.nix
+++ b/pkgs/development/python-modules/radian/default.nix
@@ -8,7 +8,7 @@
   ptyprocess,
   pythonOlder,
   jedi,
-  git,
+  gitMinimal,
   lineedit,
   prompt-toolkit,
   pygments,
@@ -17,6 +17,7 @@
   rPackages,
   setuptools,
   setuptools-scm,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -65,13 +66,13 @@ buildPythonPackage rec {
     pexpect
     ptyprocess
     jedi
-    git
+    gitMinimal
+    tmpdirAsHomeHook
   ];
 
   makeWrapperArgs = [ "--set R_HOME ${R}/lib/R" ];
 
   preCheck = ''
-    export HOME=$TMPDIR
     export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${R}/lib/R/lib
   '';
 
diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 3e490de15cb2..1526a2cd5574 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -35,6 +35,7 @@
   rich,
   sqlmodel,
   starlette-admin,
+  tmpdirAsHomeHook,
   tomlkit,
   twine,
   typer,
@@ -113,13 +114,10 @@ buildPythonPackage rec {
     plotly
     pandas
     pillow
+    tmpdirAsHomeHook
     unzip
   ];
 
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
   disabledTests = [
     # Tests touch network
     "test_find_and_check_urls"
diff --git a/pkgs/development/python-modules/reptor/default.nix b/pkgs/development/python-modules/reptor/default.nix
index db45305baa2a..c83ec68243cf 100644
--- a/pkgs/development/python-modules/reptor/default.nix
+++ b/pkgs/development/python-modules/reptor/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  addBinToPathHook,
   asgiref,
   buildPythonPackage,
   certifi,
@@ -21,6 +22,7 @@
   setuptools,
   sqlparse,
   termcolor,
+  tmpdirAsHomeHook,
   tomli,
   tomli-w,
   tomlkit,
@@ -74,14 +76,11 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    addBinToPathHook
     pytestCheckHook
+    tmpdirAsHomeHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    export PATH="$PATH:$out/bin";
-  '';
-
   pythonImportsCheck = [ "reptor" ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/requests-cache/default.nix b/pkgs/development/python-modules/requests-cache/default.nix
index 0c95519aab62..b9bf27b620be 100644
--- a/pkgs/development/python-modules/requests-cache/default.nix
+++ b/pkgs/development/python-modules/requests-cache/default.nix
@@ -25,6 +25,7 @@
   tenacity,
   time-machine,
   timeout-decorator,
+  tmpdirAsHomeHook,
   ujson,
   urllib3,
   url-normalize,
@@ -80,14 +81,11 @@ buildPythonPackage rec {
       tenacity
       time-machine
       timeout-decorator
+      tmpdirAsHomeHook
     ]
     ++ optional-dependencies.json
     ++ optional-dependencies.security;
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   pytestFlagsArray = [
     # Integration tests require local DBs
     "tests/unit"
diff --git a/pkgs/development/python-modules/ripser/default.nix b/pkgs/development/python-modules/ripser/default.nix
index d67de41c6d75..95fdf9bc9e12 100644
--- a/pkgs/development/python-modules/ripser/default.nix
+++ b/pkgs/development/python-modules/ripser/default.nix
@@ -9,6 +9,7 @@
   pythonOlder,
   scikit-learn,
   scipy,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -32,11 +33,13 @@ buildPythonPackage rec {
     persim
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   preCheck = ''
     # specifically needed for darwin
-    export HOME=$(mktemp -d)
     mkdir -p $HOME/.matplotlib
     echo "backend: ps" > $HOME/.matplotlib/matplotlibrc
   '';
diff --git a/pkgs/development/python-modules/rply/default.nix b/pkgs/development/python-modules/rply/default.nix
index 064a7a7a9040..1ac983d89697 100644
--- a/pkgs/development/python-modules/rply/default.nix
+++ b/pkgs/development/python-modules/rply/default.nix
@@ -5,6 +5,7 @@
   appdirs,
   py,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -24,12 +25,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     py
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   meta = with lib; {
     description = "Python Lex/Yacc that works with RPython";
     homepage = "https://github.com/alex/rply";
diff --git a/pkgs/development/python-modules/sacrebleu/default.nix b/pkgs/development/python-modules/sacrebleu/default.nix
index 602d635a2fe6..9c54cef92cb1 100644
--- a/pkgs/development/python-modules/sacrebleu/default.nix
+++ b/pkgs/development/python-modules/sacrebleu/default.nix
@@ -13,6 +13,7 @@
 
   # Check inputs
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 let
   pname = "sacrebleu";
@@ -43,7 +44,10 @@ buildPythonPackage {
     lxml
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   disabledTestPaths = [
     # require network access
@@ -51,10 +55,6 @@ buildPythonPackage {
     "test/test_dataset.py"
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "sacrebleu" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/safety/default.nix b/pkgs/development/python-modules/safety/default.nix
index 092c22518158..6e5e7b28b565 100644
--- a/pkgs/development/python-modules/safety/default.nix
+++ b/pkgs/development/python-modules/safety/default.nix
@@ -20,8 +20,9 @@
   typing-extensions,
   filelock,
   psutil,
-  git,
+  gitMinimal,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -78,8 +79,9 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    git
+    gitMinimal
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   # Disable tests depending on online services
@@ -94,10 +96,6 @@ buildPythonPackage rec {
   # ImportError: cannot import name 'get_command_for' from partially initialized module 'safety.cli_util' (most likely due to a circular import)
   disabledTestPaths = [ "tests/alerts/test_utils.py" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   meta = with lib; {
     description = "Checks installed dependencies for known vulnerabilities";
     mainProgram = "safety";
diff --git a/pkgs/development/python-modules/sasmodels/default.nix b/pkgs/development/python-modules/sasmodels/default.nix
index 80f3509009f3..31613a45959f 100644
--- a/pkgs/development/python-modules/sasmodels/default.nix
+++ b/pkgs/development/python-modules/sasmodels/default.nix
@@ -13,6 +13,7 @@
   pycuda,
   pyopencl,
   pythonOlder,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -50,11 +51,10 @@ buildPythonPackage rec {
     cuda = [ pycuda ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.full;
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ] ++ optional-dependencies.full;
 
   pythonImportsCheck = [ "sasmodels" ];
 
diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
index 24badfd1d1de..9157cf2ed5f3 100644
--- a/pkgs/development/python-modules/scancode-toolkit/default.nix
+++ b/pkgs/development/python-modules/scancode-toolkit/default.nix
@@ -51,6 +51,7 @@
   setuptools,
   spdx-tools,
   text-unidecode,
+  tmpdirAsHomeHook,
   toml,
   typecode,
   typecode-libmagic,
@@ -71,6 +72,10 @@ buildPythonPackage rec {
     hash = "sha256-o+c2aB9oAI5xyHj2xtQowSP4Wjq6RAAmasXjrzXR5ko=";
   };
 
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
+
   dontConfigure = true;
 
   build-system = [ setuptools ];
@@ -131,12 +136,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # Importing scancode needs a writeable home, and preCheck happens in between
-  # pythonImportsCheckPhase and pytestCheckPhase.
-  postInstall = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "scancode" ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index bec7644f688a..ad38121e0d9e 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -19,6 +19,7 @@
   pillow,
   joblib,
   threadpoolctl,
+  tmpdirAsHomeHook,
   pythonOlder,
 }:
 
@@ -68,6 +69,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-xdist
+    tmpdirAsHomeHook
   ];
 
   env.LC_ALL = "en_US.UTF-8";
@@ -103,7 +105,6 @@ buildPythonPackage rec {
 
   preCheck = ''
     cd $TMPDIR
-    export HOME=$TMPDIR
     export OMP_NUM_THREADS=1
   '';
 
diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
index 4e391874a85d..51ff1a2216ba 100644
--- a/pkgs/development/python-modules/scikit-survival/default.nix
+++ b/pkgs/development/python-modules/scikit-survival/default.nix
@@ -15,6 +15,7 @@
   scikit-learn,
   scipy,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -47,7 +48,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "sksurv" ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   # can remove scikit-learn after 0.23.1
   postPatch = ''
@@ -60,7 +64,6 @@ buildPythonPackage rec {
   # Hack needed to make pytest + cython work
   # https://github.com/NixOS/nixpkgs/pull/82410#issuecomment-827186298
   preCheck = ''
-    export HOME=$(mktemp -d)
     cp -r $TMP/$sourceRoot/tests $HOME
     pushd $HOME
   '';
diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index ad7b85eb7170..14e894f3fb6e 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -17,6 +17,7 @@
   pkg-config,
   setuptools,
   xcbuild,
+  tmpdirAsHomeHook,
 
   # buildInputs
   # Upstream has support for using Darwin's Accelerate package. However this
@@ -97,6 +98,10 @@ buildPythonPackage {
       --replace-fail "pybind11>=2.12.0,<2.13.0" "pybind11>=2.12.0" \
   '';
 
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
+
   build-system =
     [
       cython
@@ -155,7 +160,7 @@ buildPythonPackage {
       # library where these files are cached. See also:
       # https://github.com/scipy/scipy/pull/18518#issuecomment-1562350648 And at:
       # https://github.com/scipy/scipy/pull/17965#issuecomment-1560759962
-      export XDG_CACHE_HOME=$PWD; export HOME=$(mktemp -d); mkdir scipy-data
+      export XDG_CACHE_HOME=$PWD; mkdir scipy-data
     ''
     + (lib.concatStringsSep "\n" (
       lib.mapAttrsToList (
diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
index 939454a71975..0a6264ed157f 100644
--- a/pkgs/development/python-modules/semgrep/default.nix
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -1,12 +1,14 @@
-{ lib
-, callPackage
-, fetchFromGitHub
-, semgrep-core
-, buildPythonPackage
-, pythonPackages
-
-, pytestCheckHook
-, git
+{
+  lib,
+  callPackage,
+  fetchFromGitHub,
+  semgrep-core,
+  buildPythonPackage,
+  pythonPackages,
+
+  pytestCheckHook,
+  gitMinimal,
+  tmpdirAsHomeHook,
 }:
 
 # testing locally post build:
@@ -28,19 +30,19 @@ buildPythonPackage rec {
 
   # prepare a subset of the submodules as we only need a handful
   # and there are many many submodules total
-  postPatch = (lib.concatStringsSep "\n" (lib.mapAttrsToList
-    (
-      path: submodule: ''
+  postPatch =
+    (lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (path: submodule: ''
         # substitute ${path}
         # remove git submodule placeholder
         rm -r ${path}
         # link submodule
         ln -s ${submodule}/ ${path}
-      ''
-    )
-    passthru.submodulesSubset)) + ''
-    cd cli
-  '';
+      '') passthru.submodulesSubset
+    ))
+    + ''
+      cd cli
+    '';
 
   # tell cli/setup.py to not copy semgrep-core into the result
   # this means we can share a copy of semgrep-core and avoid an issue where it
@@ -76,13 +78,19 @@ buildPythonPackage rec {
 
   doCheck = true;
 
-  nativeCheckInputs = [ git pytestCheckHook ] ++ (with pythonPackages; [
-    flaky
-    pytest-snapshot
-    pytest-mock
-    pytest-freezegun
-    types-freezegun
-  ]);
+  nativeCheckInputs =
+    [
+      gitMinimal
+      pytestCheckHook
+      tmpdirAsHomeHook
+    ]
+    ++ (with pythonPackages; [
+      flaky
+      pytest-snapshot
+      pytest-mock
+      pytest-freezegun
+      types-freezegun
+    ]);
 
   disabledTestPaths = [
     "tests/default/e2e"
@@ -102,9 +110,6 @@ buildPythonPackage rec {
   ];
 
   preCheck = ''
-    # tests need a home directory
-    export HOME="$(mktemp -d)"
-
     # tests need access to `semgrep-core`
     export OLD_PATH="$PATH"
     export PATH="$PATH:${semgrepBinPath}"
diff --git a/pkgs/development/python-modules/send2trash/default.nix b/pkgs/development/python-modules/send2trash/default.nix
index ef0cef56e59d..0b67720e5db4 100644
--- a/pkgs/development/python-modules/send2trash/default.nix
+++ b/pkgs/development/python-modules/send2trash/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -23,11 +24,10 @@ buildPythonPackage rec {
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   meta = with lib; {
     description = "Send file to trash natively under macOS, Windows and Linux";
diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
index 599e853e5f72..5a25473de513 100644
--- a/pkgs/development/python-modules/sfepy/default.nix
+++ b/pkgs/development/python-modules/sfepy/default.nix
@@ -20,6 +20,7 @@
   openssh,
   pyvista,
   pytest,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -70,11 +71,13 @@ buildPythonPackage rec {
     rm sfepy/tests/test_quadratures.py
   '';
 
-  nativeCheckInputs = [ pytest ];
+  nativeCheckInputs = [
+    pytest
+    tmpdirAsHomeHook
+  ];
 
   checkPhase = ''
     export OMPI_MCA_plm_rsh_agent=${openssh}/bin/ssh
-    export HOME=$TMPDIR
     mv sfepy sfepy.hidden
     mkdir -p $HOME/.matplotlib
     echo "backend: ps" > $HOME/.matplotlib/matplotlibrc
diff --git a/pkgs/development/python-modules/sh/default.nix b/pkgs/development/python-modules/sh/default.nix
index bafc4dc661f4..dc12d65e594a 100644
--- a/pkgs/development/python-modules/sh/default.nix
+++ b/pkgs/development/python-modules/sh/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   poetry-core,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -21,15 +22,13 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ poetry-core ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pytestFlagsArray = [ "tests" ];
 
-  # A test needs the HOME directory to be different from $TMPDIR.
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests =
     [
       # Disable tests that fail on Hydra
diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
index 3c4a217fb2b3..a8c9a2105828 100644
--- a/pkgs/development/python-modules/shap/default.nix
+++ b/pkgs/development/python-modules/shap/default.nix
@@ -23,6 +23,7 @@
   setuptools,
   setuptools-scm,
   slicer,
+  tmpdirAsHomeHook,
   tqdm,
   transformers,
   xgboost,
@@ -99,7 +100,6 @@ buildPythonPackage rec {
       '';
     in
     ''
-      export HOME=$TMPDIR
       # when importing the local copy the extension is not found
       rm -r shap
 
@@ -119,6 +119,7 @@ buildPythonPackage rec {
     opencv4
     pyspark
     sentencepiece
+    tmpdirAsHomeHook
     #torch # we already skip all its tests due to slowness, adding it does nothing
     transformers
     xgboost
diff --git a/pkgs/development/python-modules/shimmy/default.nix b/pkgs/development/python-modules/shimmy/default.nix
index 79df5decf66e..71e7c6db9504 100644
--- a/pkgs/development/python-modules/shimmy/default.nix
+++ b/pkgs/development/python-modules/shimmy/default.nix
@@ -19,6 +19,7 @@
   imageio,
   pettingzoo,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -66,6 +67,7 @@ buildPythonPackage rec {
     imageio
     pettingzoo
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   disabledTestPaths = [
@@ -76,10 +78,6 @@ buildPythonPackage rec {
     "tests/test_openspiel.py"
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     # Require network access
     "test_check_env[bsuite/mnist_noise-v0]"
diff --git a/pkgs/development/python-modules/sigstore/default.nix b/pkgs/development/python-modules/sigstore/default.nix
index f4983e93590c..92097e22c682 100644
--- a/pkgs/development/python-modules/sigstore/default.nix
+++ b/pkgs/development/python-modules/sigstore/default.nix
@@ -23,6 +23,7 @@
   rfc8785,
   pyasn1,
   platformdirs,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -65,12 +66,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pretend
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "sigstore" ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/slack-bolt/default.nix b/pkgs/development/python-modules/slack-bolt/default.nix
index f9171318a0f1..66d10f254de8 100644
--- a/pkgs/development/python-modules/slack-bolt/default.nix
+++ b/pkgs/development/python-modules/slack-bolt/default.nix
@@ -36,6 +36,7 @@
   docker,
   pytest-asyncio,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -91,12 +92,9 @@ buildPythonPackage rec {
     docker
     pytest-asyncio
     pytestCheckHook
+    tmpdirAsHomeHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index 27c265bef36e..b3c3390ad14f 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -12,6 +12,7 @@
   pytestCheckHook,
   setuptools,
   sqlalchemy,
+  tmpdirAsHomeHook,
   websocket-client,
   websockets,
 }:
@@ -52,12 +53,9 @@ buildPythonPackage rec {
     psutil
     pytest-asyncio
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     # Requires internet access (to slack API)
     "test_start_raises_an_error_if_rtm_ws_url_is_not_returned"
diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
index 770e6d837350..133fad05775d 100644
--- a/pkgs/development/python-modules/slither-analyzer/default.nix
+++ b/pkgs/development/python-modules/slither-analyzer/default.nix
@@ -14,6 +14,7 @@
   withSolc ? false,
   testers,
   slither-analyzer,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -33,6 +34,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     makeWrapper
     setuptools-scm
+    tmpdirAsHomeHook
   ];
 
   propagatedBuildInputs = [
@@ -47,11 +49,6 @@ buildPythonPackage rec {
       --prefix PATH : "${lib.makeBinPath [ solc ]}"
   '';
 
-  # required for pythonImportsCheck
-  postInstall = ''
-    export HOME="$TEMP"
-  '';
-
   pythonImportsCheck = [
     "slither"
     "slither.all_exceptions"
diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
index 10cac80341fa..1081fc0a3b9c 100644
--- a/pkgs/development/python-modules/snowflake-connector-python/default.nix
+++ b/pkgs/development/python-modules/snowflake-connector-python/default.nix
@@ -24,6 +24,7 @@
   requests,
   setuptools,
   sortedcontainers,
+  tmpdirAsHomeHook,
   tomlkit,
   typing-extensions,
 }:
@@ -74,13 +75,10 @@ buildPythonPackage rec {
     secure-local-storage = [ keyring ];
   };
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   nativeCheckInputs = [
     pytest-xdist
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/softlayer/default.nix b/pkgs/development/python-modules/softlayer/default.nix
index 49550048e359..26d1886f4444 100644
--- a/pkgs/development/python-modules/softlayer/default.nix
+++ b/pkgs/development/python-modules/softlayer/default.nix
@@ -23,6 +23,7 @@
   sphinx,
   testtools,
   tkinter,
+  tmpdirAsHomeHook,
   zeep,
 }:
 
@@ -65,15 +66,10 @@ buildPythonPackage rec {
     sphinx
     testtools
     tkinter
+    tmpdirAsHomeHook
     zeep
   ];
 
-  # Otherwise soap_tests.py will fail to create directory
-  # Permission denied: '/homeless-shelter'
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pytestFlagsArray = lib.optionals stdenv.hostPlatform.isDarwin [
     # SoftLayer.exceptions.TransportError: TransportError(0): ('Connection aborted.', ConnectionResetError(54, 'Connection reset by peer'))
     "--deselect=tests/CLI/modules/hardware/hardware_basic_tests.py::HardwareCLITests"
diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
index 679351c90657..fcc9d378de06 100644
--- a/pkgs/development/python-modules/solo-python/default.nix
+++ b/pkgs/development/python-modules/solo-python/default.nix
@@ -12,6 +12,7 @@
   pyserial,
   pyusb,
   requests,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -28,7 +29,10 @@ buildPythonPackage rec {
     hash = "sha256-XVPYr7JwxeZfZ68+vQ7a7MNiAfJ2bvMbM3R1ryVJ+OU=";
   };
 
-  nativeBuildInputs = [ flit ];
+  nativeBuildInputs = [
+    flit
+    tmpdirAsHomeHook
+  ];
 
   propagatedBuildInputs = [
     click
@@ -41,10 +45,6 @@ buildPythonPackage rec {
     requests
   ];
 
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
-
   pythonImportsCheck = [
     "solo"
     "solo.cli"
diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 8a77c74e8c4b..ef6458e670ea 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -36,6 +36,7 @@
   html5lib,
   pytestCheckHook,
   pytest-xdist,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -92,13 +93,10 @@ buildPythonPackage rec {
     html5lib
     pytestCheckHook
     pytest-xdist
+    tmpdirAsHomeHook
     typing-extensions
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   disabledTests =
     [
       # requires network access
diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
index 9f11e06fa648..e9ecd89c8ea6 100644
--- a/pkgs/development/python-modules/spsdk/default.nix
+++ b/pkgs/development/python-modules/spsdk/default.nix
@@ -40,6 +40,7 @@
   pytestCheckHook,
   voluptuous,
   versionCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -62,6 +63,10 @@ buildPythonPackage rec {
       --replace-fail "setuptools>=72.1,<74" "setuptools"
   '';
 
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
@@ -110,10 +115,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "spsdk" ];
 
-  preInstallCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
   nativeCheckInputs = [
     ipykernel
     pytest-notebook
diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
index 157f66b1bd66..950148a3da07 100644
--- a/pkgs/development/python-modules/sqlfmt/default.nix
+++ b/pkgs/development/python-modules/sqlfmt/default.nix
@@ -13,6 +13,8 @@
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
+  addBinToPathHook,
+  tmpdirAsHomeHook,
   tomli,
   tqdm,
 }:
@@ -50,15 +52,12 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    addBinToPathHook
     pytest-asyncio
     pytestCheckHook
+    tmpdirAsHomeHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    export PATH="$PATH:$out/bin";
-  '';
-
   pythonImportsCheck = [ "sqlfmt" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/stestr/tests.nix b/pkgs/development/python-modules/stestr/tests.nix
index 21d1fd2c7a1e..ef47bfbe60dd 100644
--- a/pkgs/development/python-modules/stestr/tests.nix
+++ b/pkgs/development/python-modules/stestr/tests.nix
@@ -1,4 +1,9 @@
-{ buildPythonPackage, stestr }:
+{
+  buildPythonPackage,
+  stestr,
+  addBinToPathHook,
+  tmpdirAsHomeHook,
+}:
 
 buildPythonPackage {
   pname = "stestr-tests";
@@ -17,10 +22,9 @@ buildPythonPackage {
     pythonOutputDistPhase() { touch $dist; }
   '';
 
-  nativeCheckInputs = [ stestr ];
-
-  checkPhase = ''
-    export PATH=$out/bin:$PATH
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [
+    addBinToPathHook
+    stestr
+    tmpdirAsHomeHook
+  ];
 }
diff --git a/pkgs/development/python-modules/stups-cli-support/default.nix b/pkgs/development/python-modules/stups-cli-support/default.nix
index 7b37464a69be..af1d4e58ce54 100644
--- a/pkgs/development/python-modules/stups-cli-support/default.nix
+++ b/pkgs/development/python-modules/stups-cli-support/default.nix
@@ -8,6 +8,7 @@
   requests,
   pytestCheckHook,
   isPy3k,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -31,9 +32,10 @@ buildPythonPackage rec {
     requests
   ];
 
-  preCheck = "export HOME=$TEMPDIR";
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   meta = with lib; {
     description = "Helper library for all STUPS command line tools";
diff --git a/pkgs/development/python-modules/stups-fullstop/default.nix b/pkgs/development/python-modules/stups-fullstop/default.nix
index a2662d754c55..603cecac3cf6 100644
--- a/pkgs/development/python-modules/stups-fullstop/default.nix
+++ b/pkgs/development/python-modules/stups-fullstop/default.nix
@@ -9,6 +9,7 @@
   pytest,
   pytest-cov-stub,
   isPy3k,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -30,13 +31,10 @@ buildPythonPackage rec {
     stups-zign
   ];
 
-  preCheck = "
-    export HOME=$TEMPDIR
-  ";
-
   nativeCheckInputs = [
     pytest
     pytest-cov-stub
+    tmpdirAsHomeHook
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/stups-pierone/default.nix b/pkgs/development/python-modules/stups-pierone/default.nix
index 1415e07ab1af..50cabc5a3613 100644
--- a/pkgs/development/python-modules/stups-pierone/default.nix
+++ b/pkgs/development/python-modules/stups-pierone/default.nix
@@ -9,6 +9,7 @@
   pytestCheckHook,
   hypothesis,
   pythonOlder,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -35,13 +36,10 @@ buildPythonPackage rec {
     stups-zign
   ];
 
-  preCheck = ''
-    export HOME=$TEMPDIR
-  '';
-
   nativeCheckInputs = [
     pytestCheckHook
     hypothesis
+    tmpdirAsHomeHook
   ];
 
   pythonImportsCheck = [ "pierone" ];
diff --git a/pkgs/development/python-modules/stups-zign/default.nix b/pkgs/development/python-modules/stups-zign/default.nix
index 1c54cdb51212..6671b2376a27 100644
--- a/pkgs/development/python-modules/stups-zign/default.nix
+++ b/pkgs/development/python-modules/stups-zign/default.nix
@@ -8,6 +8,7 @@
   stups-cli-support,
   pytestCheckHook,
   isPy3k,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -38,11 +39,10 @@ buildPythonPackage rec {
     stups-cli-support
   ];
 
-  preCheck = "
-    export HOME=$TEMPDIR
-  ";
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   meta = with lib; {
     description = "OAuth2 token management command line utility";
diff --git a/pkgs/development/python-modules/subarulink/default.nix b/pkgs/development/python-modules/subarulink/default.nix
index c0c4fd0c244f..eeff4160cacb 100644
--- a/pkgs/development/python-modules/subarulink/default.nix
+++ b/pkgs/development/python-modules/subarulink/default.nix
@@ -8,6 +8,7 @@
   pytestCheckHook,
   pythonOlder,
   stdiomask,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -33,6 +34,7 @@ buildPythonPackage rec {
     cryptography
     pytest-asyncio
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   postPatch = ''
@@ -42,10 +44,6 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "subarulink" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/subunit2sql/default.nix b/pkgs/development/python-modules/subunit2sql/default.nix
index 402ee1a7bc3e..92d8340ebb36 100644
--- a/pkgs/development/python-modules/subunit2sql/default.nix
+++ b/pkgs/development/python-modules/subunit2sql/default.nix
@@ -10,6 +10,8 @@
   stestr,
   testresources,
   testscenarios,
+  addBinToPathHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -29,16 +31,17 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     mock
     oslo-concurrency
     stestr
     testresources
     testscenarios
+    tmpdirAsHomeHook
   ];
 
   checkPhase = ''
-    export PATH=$out/bin:$PATH
-    export HOME=$TMPDIR
+    runHook preCheck
 
     stestr run -e <(echo "
     subunit2sql.tests.db.test_api.TestDatabaseAPI.test_get_failing_test_ids_from_runs_by_key_value
@@ -48,6 +51,8 @@ buildPythonPackage rec {
     subunit2sql.tests.test_shell.TestMain.test_main
     subunit2sql.tests.test_shell.TestMain.test_main_with_targets
     ")
+
+    runHook postCheck
   '';
 
   pythonImportsCheck = [ "subunit2sql" ];
diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
index cc7c01702c3d..0298cb292b89 100644
--- a/pkgs/development/python-modules/sunpy/default.nix
+++ b/pkgs/development/python-modules/sunpy/default.nix
@@ -26,6 +26,7 @@
   scipy,
   setuptools-scm,
   sqlalchemy,
+  tmpdirAsHomeHook,
   tqdm,
   zeep,
 }:
@@ -90,6 +91,7 @@ buildPythonPackage rec {
       pytest-astropy
       pytest-mock
       pytestCheckHook
+      tmpdirAsHomeHook
     ]
     ++ optional-dependencies.asdf
     ++ optional-dependencies.database
@@ -105,10 +107,6 @@ buildPythonPackage rec {
   # darwin has write permission issues
   doCheck = stdenv.hostPlatform.isLinux;
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     "rst"
     "test_sunpy_warnings_logging"
diff --git a/pkgs/development/python-modules/tables/default.nix b/pkgs/development/python-modules/tables/default.nix
index 7dc18cefc481..065c771145f4 100644
--- a/pkgs/development/python-modules/tables/default.nix
+++ b/pkgs/development/python-modules/tables/default.nix
@@ -19,6 +19,7 @@
   python,
   pytest,
   py-cpuinfo,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -82,10 +83,12 @@ buildPythonPackage rec {
     "--blosc2=${lib.getDev blosc2.c-blosc2}"
   ];
 
-  nativeCheckInputs = [ pytest ];
+  nativeCheckInputs = [
+    pytest
+    tmpdirAsHomeHook
+  ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     cd ..
   '';
 
diff --git a/pkgs/development/python-modules/templateflow/default.nix b/pkgs/development/python-modules/templateflow/default.nix
index 100d8a4c8518..956360dfd213 100644
--- a/pkgs/development/python-modules/templateflow/default.nix
+++ b/pkgs/development/python-modules/templateflow/default.nix
@@ -9,6 +9,7 @@
   nipreps-versions,
   pybids,
   requests,
+  tmpdirAsHomeHook,
   tqdm,
 }:
 
@@ -26,6 +27,10 @@ buildPythonPackage rec {
     hash = "sha256-COS767n2aC65m6AJihZb4NhJ4ZK9YkTAZR7Hcnc/LMs=";
   };
 
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
+
   build-system = [
     setuptools-scm
     hatchling
@@ -41,10 +46,6 @@ buildPythonPackage rec {
 
   doCheck = false; # most tests try to download data
 
-  postFixup = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "templateflow" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/timetagger/default.nix b/pkgs/development/python-modules/timetagger/default.nix
index e7b1dcdf5169..f55a2e90315b 100644
--- a/pkgs/development/python-modules/timetagger/default.nix
+++ b/pkgs/development/python-modules/timetagger/default.nix
@@ -14,6 +14,7 @@
   pytestCheckHook,
   pythonOlder,
   requests,
+  tmpdirAsHomeHook,
   uvicorn,
 }:
 
@@ -43,14 +44,11 @@ buildPythonPackage rec {
     uvicorn
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   nativeCheckInputs = [
     nodejs
     pytestCheckHook
     requests
+    tmpdirAsHomeHook
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index b7826c8c01f2..52df68508496 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -36,6 +36,7 @@
   safetensors,
   sentencepiece,
   tiktoken,
+  tmpdirAsHomeHook,
   torch,
   tqdm,
   transformers,
@@ -130,15 +131,12 @@ buildPythonPackage rec {
     safetensors
     sentencepiece
     tiktoken
+    tmpdirAsHomeHook
     torch
     tqdm
     transformers
   ] ++ networkx.optional-dependencies.extra;
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests =
     [
       # Fixed in https://github.com/tinygrad/tinygrad/pull/7792
diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
index 81d9c74792be..9ad08afd1805 100644
--- a/pkgs/development/python-modules/tokenizers/default.nix
+++ b/pkgs/development/python-modules/tokenizers/default.nix
@@ -25,6 +25,7 @@
   pytestCheckHook,
   requests,
   tiktoken,
+  tmpdirAsHomeHook,
 }:
 
 let
@@ -117,6 +118,7 @@ buildPythonPackage rec {
     pytestCheckHook
     requests
     tiktoken
+    tmpdirAsHomeHook
   ];
 
   postUnpack = ''
@@ -125,10 +127,6 @@ buildPythonPackage rec {
     ln -s ${test-data}/* $sourceRoot/tests/data/
   '';
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   pythonImportsCheck = [ "tokenizers" ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/torch-geometric/default.nix b/pkgs/development/python-modules/torch-geometric/default.nix
index 3c8d06334daa..0bfb5feab31b 100644
--- a/pkgs/development/python-modules/torch-geometric/default.nix
+++ b/pkgs/development/python-modules/torch-geometric/default.nix
@@ -57,6 +57,7 @@
 
   # tests
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -148,12 +149,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests =
     [
       # TODO: try to re-enable when triton will have been updated to 3.0
diff --git a/pkgs/development/python-modules/torchinfo/default.nix b/pkgs/development/python-modules/torchinfo/default.nix
index f86da623e86c..40ea8e5fbdb3 100644
--- a/pkgs/development/python-modules/torchinfo/default.nix
+++ b/pkgs/development/python-modules/torchinfo/default.nix
@@ -7,6 +7,7 @@
   torch,
   torchvision,
   pytestCheckHook,
+  tmpdirAsHomeHook,
   transformers,
 }:
 
@@ -40,13 +41,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    tmpdirAsHomeHook
     transformers
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     # Skip as it downloads pretrained weights (require network access)
     "test_eval_order_doesnt_matter"
diff --git a/pkgs/development/python-modules/trackpy/default.nix b/pkgs/development/python-modules/trackpy/default.nix
index 115cbdc2fbdb..f54e6a7e2d25 100644
--- a/pkgs/development/python-modules/trackpy/default.nix
+++ b/pkgs/development/python-modules/trackpy/default.nix
@@ -12,6 +12,7 @@
   pythonOlder,
   pyyaml,
   scipy,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -38,11 +39,13 @@ buildPythonPackage rec {
     scipy
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # specifically needed for darwin
-    export HOME=$(mktemp -d)
     mkdir -p $HOME/.matplotlib
     echo "backend: ps" > $HOME/.matplotlib/matplotlibrc
   '';
diff --git a/pkgs/development/python-modules/transitions/default.nix b/pkgs/development/python-modules/transitions/default.nix
index 545e5667da8c..5775a771b8df 100644
--- a/pkgs/development/python-modules/transitions/default.nix
+++ b/pkgs/development/python-modules/transitions/default.nix
@@ -11,6 +11,7 @@
   pytestCheckHook,
   setuptools,
   six,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -35,11 +36,11 @@ buildPythonPackage rec {
     mock
     graphviz
     pycodestyle
+    tmpdirAsHomeHook
   ];
 
   preCheck = ''
     export FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf
-    export HOME=$TMPDIR
   '';
 
   disabledTests =
diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
index ac07699d1cf4..b16c1588edff 100644
--- a/pkgs/development/python-modules/trio/default.nix
+++ b/pkgs/development/python-modules/trio/default.nix
@@ -22,6 +22,7 @@
   pyopenssl,
   pytestCheckHook,
   pytest-trio,
+  tmpdirAsHomeHook,
   trustme,
   yapf,
 }:
@@ -66,12 +67,12 @@ buildPythonPackage rec {
     pyopenssl
     pytestCheckHook
     pytest-trio'
+    tmpdirAsHomeHook
     trustme
     yapf
   ];
 
   preCheck = ''
-    export HOME=$TMPDIR
     # $out is first in path which causes "import file mismatch"
     PYTHONPATH=$PWD/src:$PYTHONPATH
   '';
diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 69ddb4ad716c..67d3cbe9b50c 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -25,6 +25,7 @@
   rocmSupport ? config.rocmSupport,
   rocmPackages,
   triton,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage {
@@ -105,6 +106,7 @@ buildPythonPackage {
     # because we only support cudaPackages on x86_64-linux atm
     lit
     llvm
+    tmpdirAsHomeHook
   ];
 
   buildInputs = [
@@ -133,9 +135,6 @@ buildPythonPackage {
     # Ensure that the build process uses the requested number of cores
     export MAX_JOBS="$NIX_BUILD_CORES"
 
-    # Upstream's setup.py tries to write cache somewhere in ~/
-    export HOME=$(mktemp -d)
-
     # Upstream's github actions patch setup.cfg to write base-dir. May be redundant
     echo "
     [build_ext]
@@ -201,13 +200,15 @@ buildPythonPackage {
     ];
 
     dontBuild = true;
-    nativeCheckInputs = [ pytestCheckHook ];
+    nativeCheckInputs = [
+      pytestCheckHook
+      tmpdirAsHomeHook
+    ];
 
     doCheck = true;
 
     preCheck = ''
       cd python/test/unit
-      export HOME=$TMPDIR
     '';
     checkPhase = "pytestCheckPhase";
 
diff --git a/pkgs/development/python-modules/trx-python/default.nix b/pkgs/development/python-modules/trx-python/default.nix
index d3cefddc8e83..7069af7a2338 100644
--- a/pkgs/development/python-modules/trx-python/default.nix
+++ b/pkgs/development/python-modules/trx-python/default.nix
@@ -10,6 +10,7 @@
   numpy,
   pytestCheckHook,
   psutil,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -41,12 +42,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     psutil
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   pytestFlagsArray = [ "trx/tests" ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/trytond/default.nix b/pkgs/development/python-modules/trytond/default.nix
index f6a47adc7bcd..75512b94fca2 100644
--- a/pkgs/development/python-modules/trytond/default.nix
+++ b/pkgs/development/python-modules/trytond/default.nix
@@ -22,6 +22,7 @@
   pillow,
   withPostgresql ? true,
   psycopg2,
+  tmpdirAsHomeHook,
   unittestCheckHook,
 }:
 
@@ -64,10 +65,12 @@ buildPythonPackage rec {
     ++ passlib.optional-dependencies.argon2
     ++ lib.optional withPostgresql psycopg2;
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  nativeCheckInputs = [
+    tmpdirAsHomeHook
+    unittestCheckHook
+  ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     export TRYTOND_DATABASE_URI="sqlite://"
     export DB_NAME=":memory:";
   '';
diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index dae031fe710e..aed2adda1210 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -13,6 +13,7 @@
   pythonOlder,
   rich,
   shellingham,
+  tmpdirAsHomeHook,
   typing-extensions,
 }:
 
@@ -50,15 +51,12 @@ buildPythonPackage rec {
       pytest-sugar
       pytest-xdist
       pytestCheckHook
+      tmpdirAsHomeHook
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       procps
     ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   disabledTests =
     [
       "test_scripts"
diff --git a/pkgs/development/python-modules/ubelt/default.nix b/pkgs/development/python-modules/ubelt/default.nix
index 9c501d0e5594..036de69ae669 100644
--- a/pkgs/development/python-modules/ubelt/default.nix
+++ b/pkgs/development/python-modules/ubelt/default.nix
@@ -11,6 +11,7 @@
   xxhash,
   pytestCheckHook,
   requests,
+  tmpdirAsHomeHook,
   xdoctest,
 }:
 
@@ -44,13 +45,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     requests
+    tmpdirAsHomeHook
     xdoctest
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # fail due to sandbox environment
     "CacheStamp.expired"
diff --git a/pkgs/development/python-modules/umap-learn/default.nix b/pkgs/development/python-modules/umap-learn/default.nix
index a429e0e4fde2..9c0a98bebe95 100644
--- a/pkgs/development/python-modules/umap-learn/default.nix
+++ b/pkgs/development/python-modules/umap-learn/default.nix
@@ -19,6 +19,7 @@
   seaborn,
   tensorflow,
   tensorflow-probability,
+  tmpdirAsHomeHook,
   tqdm,
 }:
 
@@ -67,11 +68,10 @@ buildPythonPackage rec {
     all = plot ++ parametric_umap ++ tbb;
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   disabledTests = [
     # Plot functionality requires additional packages.
diff --git a/pkgs/development/python-modules/unstructured-inference/default.nix b/pkgs/development/python-modules/unstructured-inference/default.nix
index 047d38464e5b..9925a3973947 100644
--- a/pkgs/development/python-modules/unstructured-inference/default.nix
+++ b/pkgs/development/python-modules/unstructured-inference/default.nix
@@ -19,6 +19,7 @@
   mypy,
   pytest-cov-stub,
   pdf2image,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -57,15 +58,12 @@ buildPythonPackage rec {
     pytest-cov-stub
     pdf2image
     huggingface-hub
+    tmpdirAsHomeHook
   ];
 
   # This dependency needs to be updated properly
   doCheck = false;
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     # not sure why this fails
     "test_get_path_oob_move_deeply_nested"
diff --git a/pkgs/development/python-modules/upass/default.nix b/pkgs/development/python-modules/upass/default.nix
index 616afc78bcd4..83d1a49236ed 100644
--- a/pkgs/development/python-modules/upass/default.nix
+++ b/pkgs/development/python-modules/upass/default.nix
@@ -5,6 +5,7 @@
   pyperclip,
   urwid,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -19,6 +20,10 @@ buildPythonPackage rec {
     hash = "sha256-IlNqPmDaRZ3yRV8O6YKjQkZ3fKNcFgzJHtIX0ADrOyU=";
   };
 
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -26,11 +31,10 @@ buildPythonPackage rec {
     urwid
   ];
 
-  # Projec thas no tests
+  # Project thas no tests
   doCheck = false;
 
   postInstall = ''
-    export HOME=$(mktemp -d);
     mkdir $HOME/.config
   '';
 
diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
index fb49f9b6e9cc..30a096a1fc70 100644
--- a/pkgs/development/python-modules/uproot/default.nix
+++ b/pkgs/development/python-modules/uproot/default.nix
@@ -22,6 +22,7 @@
   pytest-timeout,
   rangehttpserver,
   scikit-hep-testdata,
+  tmpdirAsHomeHook,
   xxhash,
 }:
 
@@ -58,12 +59,9 @@ buildPythonPackage rec {
     pytest-timeout
     rangehttpserver
     scikit-hep-testdata
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
   disabledTests =
     [
       # Tests that try to download files
diff --git a/pkgs/development/python-modules/velbus-aio/default.nix b/pkgs/development/python-modules/velbus-aio/default.nix
index cbbe9107c87b..cc2cbbcdcdfb 100644
--- a/pkgs/development/python-modules/velbus-aio/default.nix
+++ b/pkgs/development/python-modules/velbus-aio/default.nix
@@ -10,6 +10,7 @@
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -39,12 +40,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "velbusaio" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index 660859b95769..680a8be596d8 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -17,6 +17,7 @@
   pytest-timeout,
   pytestCheckHook,
   time-machine,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -49,12 +50,9 @@ buildPythonPackage rec {
     pytest-mock
     pytest-timeout
     pytestCheckHook
+    tmpdirAsHomeHook
   ] ++ lib.optionals (!isPyPy) [ time-machine ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTestPaths = [
     # Ignore tests which require network access
     "tests/unit/create/test_creator.py"
diff --git a/pkgs/development/python-modules/virtualenvwrapper/default.nix b/pkgs/development/python-modules/virtualenvwrapper/default.nix
index 6466e08496f6..a6c600ad7dcb 100644
--- a/pkgs/development/python-modules/virtualenvwrapper/default.nix
+++ b/pkgs/development/python-modules/virtualenvwrapper/default.nix
@@ -6,6 +6,7 @@
   pip,
   pkgs,
   stevedore,
+  tmpdirAsHomeHook,
   virtualenv,
   virtualenv-clone,
   python,
@@ -21,8 +22,9 @@ buildPythonPackage rec {
     hash = "sha256-ES5+o0qaPOkKrqVBgvDTr+9NGpE+63XpiiY7SXjNc8Y=";
   };
 
-  # pip depend on $HOME setting
-  preConfigure = "export HOME=$TMPDIR";
+  nativeBuildInputs = [
+    tmpdirAsHomeHook
+  ];
 
   buildInputs = [
     pbr
diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 0872f5283e6f..d95ca00c8595 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -70,6 +70,7 @@
   scikit-learn,
   soundfile,
   tenacity,
+  tmpdirAsHomeHook,
   torch,
   tqdm,
 }:
@@ -235,14 +236,11 @@ buildPythonPackage rec {
     scikit-learn
     soundfile
     tenacity
+    tmpdirAsHomeHook
     torch
     tqdm
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTestPaths = [
     # Require docker access
     "tests/release_tests/test_launch"
diff --git a/pkgs/development/python-modules/wcmatch/default.nix b/pkgs/development/python-modules/wcmatch/default.nix
index 4faf5b1805ce..96c179627ac3 100644
--- a/pkgs/development/python-modules/wcmatch/default.nix
+++ b/pkgs/development/python-modules/wcmatch/default.nix
@@ -5,6 +5,7 @@
   hatchling,
   pytestCheckHook,
   bracex,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -21,18 +22,17 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ bracex ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   disabledTests = [ "TestTilde" ];
 
   pythonImportsCheck = [ "wcmatch" ];
 
   meta = with lib; {
-    description = "Wilcard File Name matching library";
+    description = "Wildcard File Name matching library";
     homepage = "https://github.com/facelessuser/wcmatch";
     license = licenses.mit;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index bc6c57e94083..ec61b3359291 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -20,6 +20,7 @@
   pythonOlder,
   substituteAll,
   tinycss2,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -63,6 +64,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     ghostscript
+    tmpdirAsHomeHook
   ];
 
   disabledTests = [
@@ -85,11 +87,6 @@ buildPythonPackage rec {
       --replace "--isort --flake8 --cov --no-cov-on-fail" ""
   '';
 
-  preCheck = ''
-    # Fontconfig wants to create a cache.
-    export HOME=$TMPDIR
-  '';
-
   pythonImportsCheck = [ "weasyprint" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/weaviate-client/default.nix b/pkgs/development/python-modules/weaviate-client/default.nix
index 9aaf080a7863..634d8d4610d2 100644
--- a/pkgs/development/python-modules/weaviate-client/default.nix
+++ b/pkgs/development/python-modules/weaviate-client/default.nix
@@ -22,6 +22,7 @@
   pytest-asyncio,
   flask,
   fastapi,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -68,10 +69,10 @@ buildPythonPackage rec {
     pytest-httpserver
     pytest-asyncio
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     sed -i '/raw.githubusercontent.com/,+1d' test/test_util.py
     substituteInPlace pytest.ini \
       --replace-fail "--benchmark-skip" ""
diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
index 2b30eea9343d..2f2d4f9d9bad 100644
--- a/pkgs/development/python-modules/wfuzz/default.nix
+++ b/pkgs/development/python-modules/wfuzz/default.nix
@@ -14,6 +14,7 @@
   setuptools,
   six,
   fetchpatch2,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -58,12 +59,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     netaddr
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTestPaths = [
     # The tests are requiring a local web server
     "tests/test_acceptance.py"
diff --git a/pkgs/development/python-modules/wn/default.nix b/pkgs/development/python-modules/wn/default.nix
index 822a5740d2dd..bb92a220ee92 100644
--- a/pkgs/development/python-modules/wn/default.nix
+++ b/pkgs/development/python-modules/wn/default.nix
@@ -7,6 +7,7 @@
   flit-core,
   requests,
   tomli,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -28,11 +29,10 @@ buildPythonPackage rec {
     tomli
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "wn" ];
 
diff --git a/pkgs/development/python-modules/xdoctest/default.nix b/pkgs/development/python-modules/xdoctest/default.nix
index 4c22f44105a4..ba6ebfdf6ccc 100644
--- a/pkgs/development/python-modules/xdoctest/default.nix
+++ b/pkgs/development/python-modules/xdoctest/default.nix
@@ -4,7 +4,9 @@
   fetchFromGitHub,
   setuptools,
   wheel,
+  addBinToPathHook,
   pytestCheckHook,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -24,12 +26,11 @@ buildPythonPackage rec {
     wheel
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-    export PATH=$out/bin:$PATH
-  '';
+  nativeCheckInputs = [
+    addBinToPathHook
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "xdoctest" ];
 
diff --git a/pkgs/development/python-modules/yabadaba/default.nix b/pkgs/development/python-modules/yabadaba/default.nix
index 4e748ac1c800..9223d2eb6feb 100644
--- a/pkgs/development/python-modules/yabadaba/default.nix
+++ b/pkgs/development/python-modules/yabadaba/default.nix
@@ -12,6 +12,7 @@
   pytestCheckHook,
   pythonOlder,
   setuptools,
+  tmpdirAsHomeHook,
   tqdm,
 }:
 
@@ -42,14 +43,13 @@ buildPythonPackage rec {
     tqdm
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tmpdirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "yabadaba" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   meta = with lib; {
     description = "Abstraction layer allowing for common interactions with databases and records";
     homepage = "https://github.com/usnistgov/yabadaba";
diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
index 432592060be3..4279b8a8335c 100644
--- a/pkgs/development/python-modules/yamlfix/default.nix
+++ b/pkgs/development/python-modules/yamlfix/default.nix
@@ -11,6 +11,7 @@
   pythonOlder,
   ruyaml,
   setuptools,
+  tmpdirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -42,12 +43,9 @@ buildPythonPackage rec {
     pytest-freezegun
     pytest-xdist
     pytestCheckHook
+    tmpdirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "yamlfix" ];
 
   pytestFlagsArray = [
diff --git a/pkgs/development/python-modules/zeep/default.nix b/pkgs/development/python-modules/zeep/default.nix
index 5af2e4e7813c..c33774338cbd 100644
--- a/pkgs/development/python-modules/zeep/default.nix
+++ b/pkgs/development/python-modules/zeep/default.nix
@@ -23,6 +23,7 @@
   requests-file,
   requests-mock,
   setuptools,
+  tmpdirAsHomeHook,
   xmlsec,
 }:
 
@@ -71,6 +72,7 @@ buildPythonPackage rec {
     pytest-httpx
     pytestCheckHook
     requests-mock
+    tmpdirAsHomeHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   disabledTests = [
@@ -82,10 +84,6 @@ buildPythonPackage rec {
     "test_password_digest"
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   meta = with lib; {
     changelog = "https://github.com/mvantellingen/python-zeep/releases/tag/${version}";
     description = "Python SOAP client";
