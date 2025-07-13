From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] treewide: modernize Python package pytest flags
Date: Sun, 13 Jul 2025 08:57:08 +0000
Message-ID: <424782.patch.624897829bf5@nixpkgs.nixlore.dev>
In-Reply-To: <424782@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782/commits/624897829bf52e44f4d1277200357e2ae7244a55
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `(enabled|disabled)(TestPaths|TestMarks|Tests)` and `pytestFlags`
instead of the `__structuredAttrs`-incompatible `pytestFlagsArray`.
---
 pkgs/applications/networking/gns3/server.nix  |  11 +-
 pkgs/by-name/aw/aws-sam-cli/package.nix       |  10 +-
 pkgs/by-name/er/errbot/package.nix            |   2 +-
 pkgs/by-name/ga/gallery-dl/package.nix        |   8 +-
 pkgs/by-name/ha/hatch/package.nix             |  52 ++++----
 pkgs/by-name/ir/iredis/package.nix            |  19 +--
 pkgs/by-name/mi/migra/package.nix             |   5 +-
 pkgs/by-name/mu/music-assistant/package.nix   |   8 +-
 pkgs/by-name/ni/nixos-render-docs/package.nix |   5 +-
 pkgs/by-name/pd/pdm/package.nix               |   2 +-
 pkgs/by-name/po/poetry/unwrapped.nix          |   4 +-
 pkgs/by-name/ro/rockcraft/package.nix         |   2 +-
 pkgs/by-name/sh/sherlock/package.nix          |   5 +-
 pkgs/by-name/sn/snallygaster/package.nix      |   4 +-
 pkgs/by-name/sv/svtplay-dl/package.nix        |   5 +-
 pkgs/by-name/ta/tahoe-lafs/package.nix        |   2 +-
 pkgs/by-name/vu/vulnix/package.nix            |   2 +-
 pkgs/by-name/yt/ytdl-sub/package.nix          |   4 +-
 pkgs/development/embedded/platformio/core.nix | 125 +++++++++--------
 .../python-modules/ahocorasick-rs/default.nix |   2 +-
 .../python-modules/aiocache/default.nix       |  10 +-
 .../python-modules/aiomqtt/default.nix        |   5 +-
 .../python-modules/anndata/default.nix        |   2 +-
 .../python-modules/anyio/default.nix          |  11 +-
 .../array-api-compat/default.nix              |   5 +-
 .../python-modules/arviz/default.nix          |   8 +-
 .../python-modules/autobahn/default.nix       |   7 +-
 .../python-modules/automat/default.nix        |   2 +-
 .../aws-sam-translator/default.nix            |   7 +-
 .../python-modules/ax-platform/default.nix    |   7 +-
 .../python-modules/beaker/default.nix         |   6 +-
 .../beancount-plugin-utils/default.nix        |   6 +-
 .../boost-histogram/default.nix               |   2 +-
 .../python-modules/bork/default.nix           |   2 +-
 .../python-modules/bytewax/default.nix        |   5 +-
 .../python-modules/canmatrix/default.nix      |   8 +-
 .../python-modules/cartopy/default.nix        |   9 +-
 .../python-modules/curl-cffi/default.nix      |   7 +-
 .../python-modules/dask/default.nix           |   9 +-
 .../python-modules/datasette/default.nix      |  10 +-
 .../python-modules/deltalake/default.nix      |   7 +-
 .../python-modules/devito/default.nix         |  68 +++++-----
 .../python-modules/diceware/default.nix       |   4 +-
 .../python-modules/diofant/default.nix        |  14 +-
 .../python-modules/dj-stripe/default.nix      | 126 +++++++++---------
 .../django-crispy-forms/default.nix           |   5 +-
 .../python-modules/django-q2/default.nix      |   2 +-
 .../python-modules/django-redis/default.nix   |   5 +-
 .../python-modules/dotwiz/default.nix         |   6 +-
 .../python-modules/dtw-python/default.nix     |   2 +-
 .../python-modules/duckdb-engine/default.nix  |   9 +-
 .../f5-icontrol-rest/default.nix              |   2 +-
 .../python-modules/faker/default.nix          |   2 +-
 .../python-modules/fakeredis/default.nix      |   2 +-
 .../python-modules/fastcrc/default.nix        |   2 +-
 .../python-modules/fastjsonschema/default.nix |   4 +-
 .../python-modules/fiona/default.nix          |   4 +-
 .../python-modules/firedrake-fiat/default.nix |   2 +-
 .../python-modules/flask-dramatiq/default.nix |   5 +-
 .../python-modules/flask-restx/default.nix    |  14 +-
 .../python-modules/flask-unsign/default.nix   |   2 +-
 .../python-modules/flax/default.nix           |   5 +-
 .../python-modules/geodatasets/default.nix    |   4 +-
 .../python-modules/getmac/default.nix         |   2 +-
 .../geventhttpclient/default.nix              |   2 +-
 .../python-modules/gilknocker/default.nix     |   2 +-
 .../python-modules/google-auth/default.nix    |   8 +-
 .../python-modules/gpuctypes/default.nix      |  13 +-
 .../python-modules/gql/default.nix            |   7 +-
 .../python-modules/gradio/client.nix          |  12 +-
 .../python-modules/gradio/default.nix         |   9 +-
 .../python-modules/graphql-core/default.nix   |   2 +-
 .../python-modules/graspologic/default.nix    |  21 +--
 .../great-expectations/default.nix            |   7 +-
 .../python-modules/gremlinpython/default.nix  |  33 +++--
 .../python-modules/holoviews/default.nix      |   5 +-
 .../python-modules/homf/default.nix           |   2 +-
 .../python-modules/httplib2/default.nix       |   2 +-
 .../python-modules/ibis-framework/default.nix |   6 +-
 .../python-modules/ical/default.nix           |   2 +-
 .../python-modules/ignite/default.nix         |  25 ++--
 .../python-modules/imageio/default.nix        |   2 +-
 .../python-modules/isort/default.nix          |   8 +-
 .../python-modules/jax/default.nix            |  29 ++--
 .../jsonrpc-websocket/default.nix             |   5 +-
 .../python-modules/jsonstreams/default.nix    |   8 +-
 .../jupyter-collaboration/default.nix         |  10 +-
 .../python-modules/kanidm/default.nix         |   2 +-
 .../python-modules/kserve/default.nix         |  34 +++--
 .../python-modules/labgrid/default.nix        |   2 +-
 .../python-modules/lancedb/default.nix        |   2 +-
 .../langchain-deepseek/default.nix            |   2 +-
 .../langchain-fireworks/default.nix           |   2 +-
 .../langchain-mistralai/default.nix           |   2 +-
 .../langchain-perplexity/default.nix          |   2 +-
 .../python-modules/langchain-xai/default.nix  |   2 +-
 .../python-modules/langchain/default.nix      |   7 +-
 .../python-modules/lastversion/default.nix    |   6 +-
 .../python-modules/ldap3/default.nix          |   2 +-
 .../python-modules/libipld/default.nix        |   2 +-
 .../python-modules/limits/default.nix         |   2 +-
 .../python-modules/llm/default.nix            |   5 +-
 .../python-modules/magic-wormhole/default.nix |   2 +-
 .../python-modules/manifest-ml/default.nix    |   4 +-
 .../python-modules/ml-collections/default.nix |   7 +-
 .../python-modules/mlx/default.nix            |   2 +-
 .../python-modules/mmengine/default.nix       |   8 +-
 .../python-modules/mne/default.nix            |   9 +-
 .../python-modules/moto/default.nix           |  13 +-
 .../python-modules/ndindex/default.nix        |   5 +-
 .../python-modules/nestedtext/default.nix     |   7 +-
 .../python-modules/numba/default.nix          |   2 +-
 .../python-modules/numbagg/default.nix        |   2 +-
 pkgs/development/python-modules/numpy/1.nix   |   5 +-
 pkgs/development/python-modules/numpy/2.nix   |   5 +-
 .../python-modules/nutpie/default.nix         |   2 +-
 .../python-modules/nvchecker/default.nix      |   2 +-
 .../python-modules/odc-geo/default.nix        |   2 +-
 .../python-modules/odc-stac/default.nix       |   2 +-
 .../python-modules/ome-zarr/default.nix       |  34 ++---
 .../python-modules/omegaconf/default.nix      |   5 +-
 .../default.nix                               |   2 +-
 .../python-modules/opuslib/default.nix        |   7 +-
 .../python-modules/owslib/default.nix         |   4 +-
 .../python-modules/pandas/default.nix         |  17 ++-
 .../python-modules/pandera/default.nix        |  10 +-
 .../python-modules/papermill/default.nix      |  15 +--
 .../python-modules/pdf2docx/default.nix       |   6 +-
 .../python-modules/pdoc/default.nix           |   4 +-
 .../python-modules/pillow/default.nix         |   8 +-
 .../python-modules/pipx/default.nix           |   7 +-
 .../python-modules/polars/default.nix         |   7 +-
 .../python-modules/pomegranate/default.nix    |   8 +-
 .../python-modules/psycopg/default.nix        |  12 +-
 .../python-modules/py7zr/default.nix          |   2 +-
 .../python-modules/pyadjoint-ad/default.nix   |   2 +-
 .../python-modules/pydal/default.nix          |  25 ++--
 .../python-modules/pygerber/default.nix       |   2 +-
 .../python-modules/pyiceberg/default.nix      |   5 +-
 .../python-modules/pyicu/default.nix          |   6 +-
 .../python-modules/pylit/default.nix          |   2 +-
 .../python-modules/pymanopt/default.nix       |   6 +-
 .../python-modules/pymatgen/default.nix       |   8 +-
 .../python-modules/pymoo/default.nix          |   2 +-
 .../python-modules/pyogrio/default.nix        |   4 +-
 .../pyopenweathermap/default.nix              |   5 +-
 .../python-modules/pypdf/default.nix          |   5 +-
 .../python-modules/pypinyin/default.nix       |   2 +-
 .../python-modules/pyppmd/default.nix         |   2 +-
 .../python-modules/pyquery/default.nix        |   4 +-
 .../python-modules/pyradiomics/default.nix    |   5 -
 .../python-modules/pyscf/default.nix          |  16 +--
 .../python-modules/pyshark/default.nix        |   2 +-
 .../python-modules/pystac-client/default.nix  |   7 +-
 .../python-modules/pytensor/default.nix       |   2 +-
 .../pytest-factoryboy/default.nix             |   2 +-
 .../python-modules/pytest-flask/default.nix   |   4 +-
 .../python-modules/python-creole/default.nix  |  13 +-
 .../python-modules/python-efl/default.nix     |   2 +-
 .../python-modules/python-olm/default.nix     |   2 +-
 .../pytorch-pfn-extras/default.nix            |  10 +-
 .../python-modules/pyzmq/default.nix          |   5 +-
 .../python-modules/qcodes/default.nix         |   9 +-
 .../qiskit-machine-learning/default.nix       |   6 +-
 .../python-modules/rasterio/default.nix       |   2 +-
 .../python-modules/ratelimit/default.nix      |   2 +-
 .../python-modules/rdflib/default.nix         |   6 +-
 .../python-modules/reproject/default.nix      |  18 ++-
 .../python-modules/returns/default.nix        |   2 +-
 .../python-modules/schemainspect/default.nix  |   6 +-
 .../scikit-build-core/default.nix             |   5 +-
 .../python-modules/scikit-image/default.nix   |  54 ++++----
 .../python-modules/scipp/default.nix          |   2 +-
 .../setuptools-git-versioning/default.nix     |   3 +-
 .../python-modules/simple-parsing/default.nix |   2 +-
 .../python-modules/simpy/default.nix          |   2 +-
 .../python-modules/six/default.nix            |  12 +-
 .../python-modules/slicedimage/default.nix    |   2 +-
 .../python-modules/smbus-cffi/default.nix     |   2 +-
 .../python-modules/softlayer/default.nix      |   6 +-
 .../python-modules/spacy/default.nix          |   2 +-
 .../python-modules/sqlbag/default.nix         |   8 +-
 .../starkbank-ecdsa/default.nix               |   7 +-
 .../python-modules/swh-model/default.nix      |   8 +-
 .../python-modules/tbats/default.nix          |  10 +-
 .../tensorflow-datasets/default.nix           |  10 +-
 .../python-modules/torcheval/default.nix      |  53 ++++----
 .../trino-python-client/default.nix           |   2 +-
 .../python-modules/txtai/default.nix          |  31 +++--
 .../python-modules/typogrify/default.nix      |   5 +-
 .../unstructured-client/default.nix           |   7 +-
 .../python-modules/urwid/default.nix          |   2 +-
 .../python-modules/uuid6/default.nix          |   2 +-
 .../python-modules/uvloop/default.nix         |  27 ++--
 .../python-modules/valkey/default.nix         |   5 +-
 .../python-modules/warcio/default.nix         |   7 +-
 .../python-modules/werkzeug/default.nix       |   4 +-
 .../tools/devpi-server/default.nix            |  14 +-
 pkgs/development/tools/hotdoc/default.nix     |  15 ++-
 .../yandex-station/package.nix                |   4 +-
 pkgs/servers/home-assistant/default.nix       |  27 ++--
 pkgs/tools/audio/beets/plugins/filetote.nix   |   6 +-
 202 files changed, 957 insertions(+), 814 deletions(-)

diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
index a0ece3a08305..e580cdd43390 100644
--- a/pkgs/applications/networking/gns3/server.nix
+++ b/pkgs/applications/networking/gns3/server.nix
@@ -79,11 +79,14 @@ python3Packages.buildPythonApplication {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [
-    # fails on ofborg because of lack of cpu vendor information
-    "--deselect=tests/controller/gns3vm/test_virtualbox_gns3_vm.py::test_cpu_vendor_id"
+  pytestFlags = [
     # Rerun failed tests up to three times (flaky tests)
-    "--reruns 3"
+    "--reruns=3"
+  ];
+
+  disabledTestPaths = [
+    # fails on ofborg because of lack of cpu vendor information
+    "tests/controller/gns3vm/test_virtualbox_gns3_vm.py::test_cpu_vendor_id"
   ];
 
   passthru.tests = {
diff --git a/pkgs/by-name/aw/aws-sam-cli/package.nix b/pkgs/by-name/aw/aws-sam-cli/package.nix
index 996af6a74f75..7c369c80a931 100644
--- a/pkgs/by-name/aw/aws-sam-cli/package.nix
+++ b/pkgs/by-name/aw/aws-sam-cli/package.nix
@@ -105,11 +105,13 @@ python3.pkgs.buildPythonApplication rec {
     export PATH="$PATH:$out/bin:${lib.makeBinPath [ git ]}"
   '';
 
-  pytestFlagsArray = [
-    "tests"
+  pytestFlags = [
     # Disable warnings
-    "-W"
-    "ignore::DeprecationWarning"
+    "-Wignore::DeprecationWarning"
+  ];
+
+  enabledTestPaths = [
+    "tests"
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/by-name/er/errbot/package.nix b/pkgs/by-name/er/errbot/package.nix
index 071643f5ab1c..d164c7be9c78 100644
--- a/pkgs/by-name/er/errbot/package.nix
+++ b/pkgs/by-name/er/errbot/package.nix
@@ -51,7 +51,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   # errbot-backend-slackv3 has not been packaged
-  pytestFlagsArray = [ "--ignore=tests/backend_tests/slack_test.py" ];
+  disabledTestPaths = [ "tests/backend_tests/slack_test.py" ];
 
   disabledTests = [
     # require networking
diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
index acc5f57b012f..1ba521d414f1 100644
--- a/pkgs/by-name/ga/gallery-dl/package.nix
+++ b/pkgs/by-name/ga/gallery-dl/package.nix
@@ -36,13 +36,13 @@ python3Packages.buildPythonApplication {
     "test_init"
   ];
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # requires network access
-    "--ignore=test/test_results.py"
-    "--ignore=test/test_downloader.py"
+    "test/test_results.py"
+    "test/test_downloader.py"
 
     # incompatible with pytestCheckHook
-    "--ignore=test/test_ytdl.py"
+    "test/test_ytdl.py"
   ];
 
   pythonImportsCheck = [ "gallery_dl" ];
diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
index da80f9ed5b67..cf202210dea5 100644
--- a/pkgs/by-name/ha/hatch/package.nix
+++ b/pkgs/by-name/ha/hatch/package.nix
@@ -72,34 +72,6 @@ python3Packages.buildPythonApplication rec {
 
   versionCheckProgramArg = "--version";
 
-  pytestFlagsArray =
-    [
-      # AssertionError on the version metadata
-      # https://github.com/pypa/hatch/issues/1877
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_all"
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_license_expression"
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_all"
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_license_expression"
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_all"
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_expression"
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_files"
-      "--deselect=tests/backend/metadata/test_spec.py::TestProjectMetadataFromCoreMetadata::test_license_files"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # Dependency/versioning errors in the CLI tests, only seem to show up on Darwin
-      # https://github.com/pypa/hatch/issues/1893
-      "--deselect=tests/cli/env/test_create.py::test_sync_dependencies_pip"
-      "--deselect=tests/cli/env/test_create.py::test_sync_dependencies_uv"
-      "--deselect=tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_no_compatibility_check_if_exists"
-      "--deselect=tests/cli/run/test_run.py::TestScriptRunner::test_dependencies"
-      "--deselect=tests/cli/run/test_run.py::TestScriptRunner::test_dependencies_from_tool_config"
-      "--deselect=tests/cli/run/test_run.py::test_dependency_hash_checking"
-      "--deselect=tests/cli/run/test_run.py::test_sync_dependencies"
-      "--deselect=tests/cli/run/test_run.py::test_sync_project_dependencies"
-      "--deselect=tests/cli/run/test_run.py::test_sync_project_features"
-      "--deselect=tests/cli/version/test_version.py::test_no_compatibility_check_if_exists"
-    ];
-
   disabledTests =
     [
       # AssertionError: assert (1980, 1, 2, 0, 0, 0) == (2020, 2, 2, 0, 0, 0)
@@ -157,6 +129,17 @@ python3Packages.buildPythonApplication rec {
       # https://github.com/pypa/hatch/issues/1850
       "tests/backend/licenses/test_parse.py"
       "tests/backend/licenses/test_supported.py"
+
+      # AssertionError on the version metadata
+      # https://github.com/pypa/hatch/issues/1877
+      "tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_all"
+      "tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_license_expression"
+      "tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_all"
+      "tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_license_expression"
+      "tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_all"
+      "tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_expression"
+      "tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_files"
+      "tests/backend/metadata/test_spec.py::TestProjectMetadataFromCoreMetadata::test_license_files"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # AssertionError: assert [call('test h...2p32/bin/sh')] == [call('test h..., shell=True)]
@@ -165,6 +148,19 @@ python3Packages.buildPythonApplication rec {
       # != call('test hatch-test.py3.10', shell=True)
       "tests/cli/fmt/test_fmt.py"
       "tests/cli/test/test_test.py"
+
+      # Dependency/versioning errors in the CLI tests, only seem to show up on Darwin
+      # https://github.com/pypa/hatch/issues/1893
+      "tests/cli/env/test_create.py::test_sync_dependencies_pip"
+      "tests/cli/env/test_create.py::test_sync_dependencies_uv"
+      "tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_no_compatibility_check_if_exists"
+      "tests/cli/run/test_run.py::TestScriptRunner::test_dependencies"
+      "tests/cli/run/test_run.py::TestScriptRunner::test_dependencies_from_tool_config"
+      "tests/cli/run/test_run.py::test_dependency_hash_checking"
+      "tests/cli/run/test_run.py::test_sync_dependencies"
+      "tests/cli/run/test_run.py::test_sync_project_dependencies"
+      "tests/cli/run/test_run.py::test_sync_project_features"
+      "tests/cli/version/test_version.py::test_no_compatibility_check_if_exists"
     ];
 
   passthru = {
diff --git a/pkgs/by-name/ir/iredis/package.nix b/pkgs/by-name/ir/iredis/package.nix
index f66a871376f6..45dd8ac2820e 100644
--- a/pkgs/by-name/ir/iredis/package.nix
+++ b/pkgs/by-name/ir/iredis/package.nix
@@ -45,19 +45,22 @@ python3.pkgs.buildPythonApplication rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray =
+  enabledTestPaths = [
+    # Only execute unittests, because cli tests require a running Redis
+    "tests/unittests/"
+  ];
+
+  disabledTestPaths =
     [
       # Fails on sandbox
-      "--ignore=tests/unittests/test_client.py"
-      "--deselect=tests/unittests/test_render_functions.py::test_render_unixtime_config_raw"
-      "--deselect=tests/unittests/test_render_functions.py::test_render_time"
-      # Only execute unittests, because cli tests require a running Redis
-      "tests/unittests/"
+      "tests/unittests/test_client.py"
+      "tests/unittests/test_render_functions.py::test_render_unixtime_config_raw"
+      "tests/unittests/test_render_functions.py::test_render_time"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # Flaky tests
-      "--deselect=tests/unittests/test_entry.py::test_command_shell_options_higher_priority"
-      "--deselect=tests/unittests/test_utils.py::test_timer"
+      "tests/unittests/test_entry.py::test_command_shell_options_higher_priority"
+      "tests/unittests/test_utils.py::test_timer"
     ];
 
   pythonImportsCheck = [ "iredis" ];
diff --git a/pkgs/by-name/mi/migra/package.nix b/pkgs/by-name/mi/migra/package.nix
index 73ad73000298..0829c79e0493 100644
--- a/pkgs/by-name/mi/migra/package.nix
+++ b/pkgs/by-name/mi/migra/package.nix
@@ -44,9 +44,12 @@ python3.pkgs.buildPythonApplication rec {
     "test_singleschema"
   ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "-x"
     "-svv"
+  ];
+
+  enabledTestPaths = [
     "tests"
   ];
 
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index f56a60fc09d3..4053264eff5e 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -149,11 +149,11 @@ python.pkgs.buildPythonApplication rec {
     ++ (providerPackages.jellyfin python.pkgs)
     ++ (providerPackages.opensubsonic python.pkgs);
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # blocks in poll()
-    "--deselect=tests/providers/jellyfin/test_init.py::test_initial_sync"
-    "--deselect=tests/core/test_server_base.py::test_start_and_stop_server"
-    "--deselect=tests/core/test_server_base.py::test_events"
+    "tests/providers/jellyfin/test_init.py::test_initial_sync"
+    "tests/core/test_server_base.py::test_start_and_stop_server"
+    "tests/core/test_server_base.py::test_events"
   ];
 
   pythonImportsCheck = [ "music_assistant" ];
diff --git a/pkgs/by-name/ni/nixos-render-docs/package.nix b/pkgs/by-name/ni/nixos-render-docs/package.nix
index 2b417bf86383..21644f6c4b4c 100644
--- a/pkgs/by-name/ni/nixos-render-docs/package.nix
+++ b/pkgs/by-name/ni/nixos-render-docs/package.nix
@@ -51,8 +51,11 @@ python.pkgs.buildPythonApplication rec {
     mdit-py-plugins
   ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "-vvrP"
+  ];
+
+  enabledTestPaths = [
     "tests/"
   ];
 
diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index 768b4311fca7..7bddb9c35873 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -101,7 +101,7 @@ python.pkgs.buildPythonApplication rec {
     pytest-httpserver
   ];
 
-  pytestFlagsArray = [ "-m 'not network'" ];
+  disabledTestMarks = [ "network" ];
 
   preCheck = ''
     export HOME=$TMPDIR
diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index 6c70694ff3f6..e73f7432b66d 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -147,8 +147,8 @@ buildPythonPackage rec {
     "test_threading_atomic_cached_property_different_instances"
   ];
 
-  pytestFlagsArray = [
-    "-m 'not network'"
+  disabledTestMarks = [
+    "network"
   ];
 
   # Allow for package to use pep420's native namespaces
diff --git a/pkgs/by-name/ro/rockcraft/package.nix b/pkgs/by-name/ro/rockcraft/package.nix
index be29de5fcc69..72eed82d00ac 100644
--- a/pkgs/by-name/ro/rockcraft/package.nix
+++ b/pkgs/by-name/ro/rockcraft/package.nix
@@ -52,7 +52,7 @@ python3Packages.buildPythonApplication rec {
     ]
     ++ [ dpkg ];
 
-  pytestFlagsArray = [ "tests/unit" ];
+  enabledTestPaths = [ "tests/unit" ];
 
   disabledTests = [
     "test_project_all_platforms_invalid"
diff --git a/pkgs/by-name/sh/sherlock/package.nix b/pkgs/by-name/sh/sherlock/package.nix
index 196a15ad6963..c873e26e70ea 100644
--- a/pkgs/by-name/sh/sherlock/package.nix
+++ b/pkgs/by-name/sh/sherlock/package.nix
@@ -66,9 +66,8 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [ "stem" ];
 
-  pytestFlagsArray = [
-    "-m"
-    "'not online'"
+  disabledTestMarks = [
+    "online"
   ];
 
   meta = {
diff --git a/pkgs/by-name/sn/snallygaster/package.nix b/pkgs/by-name/sn/snallygaster/package.nix
index a482cfbe3806..986766ef54d3 100644
--- a/pkgs/by-name/sn/snallygaster/package.nix
+++ b/pkgs/by-name/sn/snallygaster/package.nix
@@ -26,9 +26,9 @@ python3Packages.buildPythonApplication rec {
 
   nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # we are not interested in linting the project
-    "--ignore=tests/test_codingstyle.py"
+    "tests/test_codingstyle.py"
   ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/sv/svtplay-dl/package.nix b/pkgs/by-name/sv/svtplay-dl/package.nix
index d961bc36b796..0936ff04a2dd 100644
--- a/pkgs/by-name/sv/svtplay-dl/package.nix
+++ b/pkgs/by-name/sv/svtplay-dl/package.nix
@@ -59,8 +59,11 @@ buildPythonApplication {
     requests-mock
   ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--doctest-modules"
+  ];
+
+  enabledTestPaths = [
     "lib"
   ];
 
diff --git a/pkgs/by-name/ta/tahoe-lafs/package.nix b/pkgs/by-name/ta/tahoe-lafs/package.nix
index b761c484062d..5680ce76fd7d 100644
--- a/pkgs/by-name/ta/tahoe-lafs/package.nix
+++ b/pkgs/by-name/ta/tahoe-lafs/package.nix
@@ -26,7 +26,7 @@ let
           input: (input.pname or null) != "pytest-twisted"
         ) oldAttrs.nativeCheckInputs;
 
-        pytestFlagsArray = null;
+        doCheck = false;
       });
     };
   };
diff --git a/pkgs/by-name/vu/vulnix/package.nix b/pkgs/by-name/vu/vulnix/package.nix
index 0f79378429e0..3f2728bee9b4 100644
--- a/pkgs/by-name/vu/vulnix/package.nix
+++ b/pkgs/by-name/vu/vulnix/package.nix
@@ -49,7 +49,7 @@ python3Packages.buildPythonApplication rec {
 
   postBuild = "make -C doc";
 
-  pytestFlagsArray = [ "src/vulnix" ];
+  enabledTestPaths = [ "src/vulnix" ];
 
   postInstall = ''
     install -D -t $doc/share/doc/vulnix README.rst CHANGES.rst
diff --git a/pkgs/by-name/yt/ytdl-sub/package.nix b/pkgs/by-name/yt/ytdl-sub/package.nix
index 1332029d60ea..c669adb6719c 100644
--- a/pkgs/by-name/yt/ytdl-sub/package.nix
+++ b/pkgs/by-name/yt/ytdl-sub/package.nix
@@ -59,10 +59,10 @@ python3Packages.buildPythonApplication rec {
     "test_thumbnail"
   ];
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # According to documentation, e2e tests can be flaky:
     # "This checksum can be inaccurate for end-to-end tests"
-    "--ignore=tests/e2e"
+    "tests/e2e"
   ];
 
   passthru.updateScript = ./update.sh;
diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index 7ad77d944485..95716bb22a86 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -117,6 +117,10 @@ buildPythonApplication rec {
       --fish <(_PIO_COMPLETE=fish_source $out/bin/pio)
   '';
 
+  enabledTestPaths = [
+    "tests"
+  ];
+
   disabledTestPaths = [
     "tests/commands/pkg/test_install.py"
     "tests/commands/pkg/test_list.py"
@@ -131,8 +135,66 @@ buildPythonApplication rec {
     "tests/commands/test_run.py"
     "tests/commands/test_test.py"
     "tests/misc/test_maintenance.py"
+
     # requires internet connection
     "tests/misc/ino2cpp/test_ino2cpp.py"
+
+    "commands/pkg/test_exec.py::test_pkg_specified"
+    "commands/pkg/test_exec.py::test_unrecognized_options"
+    "commands/test_ci.py::test_ci_boards"
+    "commands/test_ci.py::test_ci_build_dir"
+    "commands/test_ci.py::test_ci_keep_build_dir"
+    "commands/test_ci.py::test_ci_lib_and_board"
+    "commands/test_ci.py::test_ci_project_conf"
+    "commands/test_init.py::test_init_custom_framework"
+    "commands/test_init.py::test_init_duplicated_boards"
+    "commands/test_init.py::test_init_enable_auto_uploading"
+    "commands/test_init.py::test_init_ide_atom"
+    "commands/test_init.py::test_init_ide_clion"
+    "commands/test_init.py::test_init_ide_eclipse"
+    "commands/test_init.py::test_init_ide_vscode"
+    "commands/test_init.py::test_init_incorrect_board"
+    "commands/test_init.py::test_init_special_board"
+    "commands/test_lib.py::test_global_install_archive"
+    "commands/test_lib.py::test_global_install_registry"
+    "commands/test_lib.py::test_global_install_repository"
+    "commands/test_lib.py::test_global_lib_list"
+    "commands/test_lib.py::test_global_lib_uninstall"
+    "commands/test_lib.py::test_global_lib_update"
+    "commands/test_lib.py::test_global_lib_update_check"
+    "commands/test_lib.py::test_install_duplicates"
+    "commands/test_lib.py::test_lib_show"
+    "commands/test_lib.py::test_lib_stats"
+    "commands/test_lib.py::test_saving_deps"
+    "commands/test_lib.py::test_search"
+    "commands/test_lib.py::test_update"
+    "commands/test_lib_complex.py::test_global_install_archive"
+    "commands/test_lib_complex.py::test_global_install_registry"
+    "commands/test_lib_complex.py::test_global_install_repository"
+    "commands/test_lib_complex.py::test_global_lib_list"
+    "commands/test_lib_complex.py::test_global_lib_uninstall"
+    "commands/test_lib_complex.py::test_global_lib_update"
+    "commands/test_lib_complex.py::test_global_lib_update_check"
+    "commands/test_lib_complex.py::test_install_duplicates"
+    "commands/test_lib_complex.py::test_lib_show"
+    "commands/test_lib_complex.py::test_lib_stats"
+    "commands/test_lib_complex.py::test_search"
+    "package/test_manager.py::test_download"
+    "package/test_manager.py::test_install_force"
+    "package/test_manager.py::test_install_from_registry"
+    "package/test_manager.py::test_install_lib_depndencies"
+    "package/test_manager.py::test_registry"
+    "package/test_manager.py::test_uninstall"
+    "package/test_manager.py::test_update_with_metadata"
+    "package/test_manager.py::test_update_without_metadata"
+    "test_builder.py::test_build_flags"
+    "test_builder.py::test_build_unflags"
+    "test_builder.py::test_debug_custom_build_flags"
+    "test_builder.py::test_debug_default_build_flags"
+    "test_misc.py::test_api_cache"
+    "test_misc.py::test_ping_internet_ips"
+    "test_misc.py::test_platformio_cli"
+    "test_pkgmanifest.py::test_packages"
   ];
 
   disabledTests = [
@@ -142,69 +204,6 @@ buildPythonApplication rec {
     "test_metadata_dump"
   ];
 
-  pytestFlagsArray =
-    [
-      "tests"
-    ]
-    ++ (map (e: "--deselect tests/${e}") [
-      "commands/pkg/test_exec.py::test_pkg_specified"
-      "commands/pkg/test_exec.py::test_unrecognized_options"
-      "commands/test_ci.py::test_ci_boards"
-      "commands/test_ci.py::test_ci_build_dir"
-      "commands/test_ci.py::test_ci_keep_build_dir"
-      "commands/test_ci.py::test_ci_lib_and_board"
-      "commands/test_ci.py::test_ci_project_conf"
-      "commands/test_init.py::test_init_custom_framework"
-      "commands/test_init.py::test_init_duplicated_boards"
-      "commands/test_init.py::test_init_enable_auto_uploading"
-      "commands/test_init.py::test_init_ide_atom"
-      "commands/test_init.py::test_init_ide_clion"
-      "commands/test_init.py::test_init_ide_eclipse"
-      "commands/test_init.py::test_init_ide_vscode"
-      "commands/test_init.py::test_init_incorrect_board"
-      "commands/test_init.py::test_init_special_board"
-      "commands/test_lib.py::test_global_install_archive"
-      "commands/test_lib.py::test_global_install_registry"
-      "commands/test_lib.py::test_global_install_repository"
-      "commands/test_lib.py::test_global_lib_list"
-      "commands/test_lib.py::test_global_lib_uninstall"
-      "commands/test_lib.py::test_global_lib_update"
-      "commands/test_lib.py::test_global_lib_update_check"
-      "commands/test_lib.py::test_install_duplicates"
-      "commands/test_lib.py::test_lib_show"
-      "commands/test_lib.py::test_lib_stats"
-      "commands/test_lib.py::test_saving_deps"
-      "commands/test_lib.py::test_search"
-      "commands/test_lib.py::test_update"
-      "commands/test_lib_complex.py::test_global_install_archive"
-      "commands/test_lib_complex.py::test_global_install_registry"
-      "commands/test_lib_complex.py::test_global_install_repository"
-      "commands/test_lib_complex.py::test_global_lib_list"
-      "commands/test_lib_complex.py::test_global_lib_uninstall"
-      "commands/test_lib_complex.py::test_global_lib_update"
-      "commands/test_lib_complex.py::test_global_lib_update_check"
-      "commands/test_lib_complex.py::test_install_duplicates"
-      "commands/test_lib_complex.py::test_lib_show"
-      "commands/test_lib_complex.py::test_lib_stats"
-      "commands/test_lib_complex.py::test_search"
-      "package/test_manager.py::test_download"
-      "package/test_manager.py::test_install_force"
-      "package/test_manager.py::test_install_from_registry"
-      "package/test_manager.py::test_install_lib_depndencies"
-      "package/test_manager.py::test_registry"
-      "package/test_manager.py::test_uninstall"
-      "package/test_manager.py::test_update_with_metadata"
-      "package/test_manager.py::test_update_without_metadata"
-      "test_builder.py::test_build_flags"
-      "test_builder.py::test_build_unflags"
-      "test_builder.py::test_debug_custom_build_flags"
-      "test_builder.py::test_debug_default_build_flags"
-      "test_misc.py::test_api_cache"
-      "test_misc.py::test_ping_internet_ips"
-      "test_misc.py::test_platformio_cli"
-      "test_pkgmanifest.py::test_packages"
-    ]);
-
   passthru = {
     python = python3Packages.python;
   };
diff --git a/pkgs/development/python-modules/ahocorasick-rs/default.nix b/pkgs/development/python-modules/ahocorasick-rs/default.nix
index 047ef8e91d00..e8c3b47854db 100644
--- a/pkgs/development/python-modules/ahocorasick-rs/default.nix
+++ b/pkgs/development/python-modules/ahocorasick-rs/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     hypothesis
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   pythonImportsCheck = [ "ahocorasick_rs" ];
 
diff --git a/pkgs/development/python-modules/aiocache/default.nix b/pkgs/development/python-modules/aiocache/default.nix
index 1d837754cb93..7a3ac7cac54e 100644
--- a/pkgs/development/python-modules/aiocache/default.nix
+++ b/pkgs/development/python-modules/aiocache/default.nix
@@ -48,11 +48,8 @@ buildPythonPackage rec {
     redisTestHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  pytestFlagsArray = [
-    "-W"
-    "ignore::DeprecationWarning"
-    # TypeError: object MagicMock can't be used in 'await' expression
-    "--deselect=tests/ut/backends/test_redis.py::TestRedisBackend::test_close"
+  pytestFlags = [
+    "-Wignore::DeprecationWarning"
     # Tests can time out and leave redis/valkey in an unusable state for later tests
     "-x"
   ];
@@ -77,6 +74,9 @@ buildPythonPackage rec {
     "tests/performance/"
     # Full of timing-sensitive tests
     "tests/ut/backends/test_redis.py"
+
+    # TypeError: object MagicMock can't be used in 'await' expression
+    "tests/ut/backends/test_redis.py::TestRedisBackend::test_close"
   ];
 
   __darwinAllowLocalNetworking = true;
diff --git a/pkgs/development/python-modules/aiomqtt/default.nix b/pkgs/development/python-modules/aiomqtt/default.nix
index 16ddf7e8913c..67afc6e13efe 100644
--- a/pkgs/development/python-modules/aiomqtt/default.nix
+++ b/pkgs/development/python-modules/aiomqtt/default.nix
@@ -34,9 +34,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aiomqtt" ];
 
-  pytestFlagsArray = [
-    "-m"
-    "'not network'"
+  disabledTestMarks = [
+    "network"
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
index 4e79d8b013d8..9f4559fdbe9b 100644
--- a/pkgs/development/python-modules/anndata/default.nix
+++ b/pkgs/development/python-modules/anndata/default.nix
@@ -76,7 +76,7 @@ buildPythonPackage rec {
   # Optionally disable pytest-xdist to make it easier to debug the test suite.
   # Test suite takes ~5 minutes without pytest-xdist. Note that some tests will
   # fail when running without pytest-xdist ("worker_id not found").
-  # pytestFlagsArray = [ "-o" "addopts=" ];
+  # pytestFlags = [ "-oaddopts=" ];
 
   disabledTestPaths = [
     # Tests that require scanpy, creating a circular dependency chain
diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
index 9a6fac31c3e8..d0e2ac142466 100644
--- a/pkgs/development/python-modules/anyio/default.nix
+++ b/pkgs/development/python-modules/anyio/default.nix
@@ -75,11 +75,12 @@ buildPythonPackage rec {
     uvloop
   ] ++ optional-dependencies.trio;
 
-  pytestFlagsArray = [
-    "-W"
-    "ignore::trio.TrioDeprecationWarning"
-    "-m"
-    "'not network'"
+  pytestFlags = [
+    "-Wignore::trio.TrioDeprecationWarning"
+  ];
+
+  disabledTestMarks = [
+    "network"
   ];
 
   preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/development/python-modules/array-api-compat/default.nix b/pkgs/development/python-modules/array-api-compat/default.nix
index 49ba3d13eb73..8d3fcd3aa569 100644
--- a/pkgs/development/python-modules/array-api-compat/default.nix
+++ b/pkgs/development/python-modules/array-api-compat/default.nix
@@ -44,9 +44,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "array_api_compat" ];
 
   # CUDA (used via cupy) is not available in the testing sandbox
-  pytestFlagsArray = [
-    "-k"
-    "'not cupy'"
+  disabledTests = [
+    "cupy"
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index 997d9921c5bd..46a57f74f3e0 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -84,13 +84,15 @@ buildPythonPackage rec {
     zarr
   ];
 
-  pytestFlagsArray = [
+  enabledTestPaths = [
     "arviz/tests/base_tests/"
+  ];
 
+  disabledTestPaths = [
     # AttributeError: module 'zarr.storage' has no attribute 'DirectoryStore'
     # https://github.com/arviz-devs/arviz/issues/2357
-    "--deselect=arviz/tests/base_tests/test_data_zarr.py::TestDataZarr::test_io_function"
-    "--deselect=arviz/tests/base_tests/test_data_zarr.py::TestDataZarr::test_io_method"
+    "arviz/tests/base_tests/test_data_zarr.py::TestDataZarr::test_io_function"
+    "arviz/tests/base_tests/test_data_zarr.py::TestDataZarr::test_io_method"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
index 5b71a43facc0..d9348cd6a62a 100644
--- a/pkgs/development/python-modules/autobahn/default.nix
+++ b/pkgs/development/python-modules/autobahn/default.nix
@@ -75,11 +75,14 @@ buildPythonPackage rec {
     export USE_ASYNCIO=1
   '';
 
-  pytestFlagsArray = [
-    "--ignore=./autobahn/twisted"
+  enabledTestPaths = [
     "./autobahn"
   ];
 
+  disabledTestPaths = [
+    "./autobahn/twisted"
+  ];
+
   pythonImportsCheck = [ "autobahn" ];
 
   optional-dependencies = lib.fix (self: {
diff --git a/pkgs/development/python-modules/automat/default.nix b/pkgs/development/python-modules/automat/default.nix
index 094824ae06e9..76bfc2a42dd4 100644
--- a/pkgs/development/python-modules/automat/default.nix
+++ b/pkgs/development/python-modules/automat/default.nix
@@ -32,7 +32,7 @@ let
       pytestCheckHook
     ];
 
-    pytestFlagsArray = [ "--benchmark-disable" ];
+    pytestFlags = [ "--benchmark-disable" ];
 
     # escape infinite recursion with twisted
     doCheck = false;
diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index 9d32314de912..b0b56f38cba2 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -57,9 +57,12 @@ buildPythonPackage rec {
     export AWS_DEFAULT_REGION=us-east-1
   '';
 
-  pytestFlagsArray = [
+  enabledTestPaths = [
     "tests"
-    ''-m "not slow"''
+  ];
+
+  disabledTestMarks = [
+    "slow"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
index c99f7ae07f99..a12b24859b73 100644
--- a/pkgs/development/python-modules/ax-platform/default.nix
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -66,10 +66,6 @@ buildPythonPackage rec {
     sqlalchemy
     tabulate
   ];
-  pytestFlagsArray = [
-    # Hangs forever
-    "--deselect=ax/analysis/plotly/tests/test_top_surfaces.py::TestTopSurfacesAnalysis::test_online"
-  ];
 
   disabledTestPaths = [
     "ax/benchmark"
@@ -80,6 +76,9 @@ buildPythonPackage rec {
     "ax/service/tests/test_ax_client.py"
     "ax/service/tests/test_scheduler.py"
     "ax/service/tests/test_with_db_settings_base.py"
+
+    # Hangs forever
+    "ax/analysis/plotly/tests/test_top_surfaces.py::TestTopSurfacesAnalysis::test_online"
   ];
 
   disabledTests =
diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
index 1b37178ff23a..8251500a19ac 100644
--- a/pkgs/development/python-modules/beaker/default.nix
+++ b/pkgs/development/python-modules/beaker/default.nix
@@ -58,9 +58,9 @@ buildPythonPackage rec {
 
   # Can not run memcached tests because it immediately tries to connect.
   # Disable external tests because they need to connect to a live database.
-  pytestFlagsArray = [
-    "--ignore=tests/test_memcached.py"
-    "--ignore-glob='tests/test_managers/test_ext_*'"
+  disabledTestPaths = [
+    "tests/test_memcached.py"
+    "tests/test_managers/test_ext_*"
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/beancount-plugin-utils/default.nix b/pkgs/development/python-modules/beancount-plugin-utils/default.nix
index 01fb3178182c..d4a6446dceea 100644
--- a/pkgs/development/python-modules/beancount-plugin-utils/default.nix
+++ b/pkgs/development/python-modules/beancount-plugin-utils/default.nix
@@ -31,7 +31,11 @@ buildPythonPackage rec {
     regex
   ];
 
-  pytestFlagsArray = [ "--fixtures tests/" ];
+  pytestFlags = [ "--fixtures" ];
+
+  enabledTestPaths = [
+    "tests/"
+  ];
 
   pythonImportsCheck = [ "beancount" ];
 
diff --git a/pkgs/development/python-modules/boost-histogram/default.nix b/pkgs/development/python-modules/boost-histogram/default.nix
index 610674ea032a..11e569659ab8 100644
--- a/pkgs/development/python-modules/boost-histogram/default.nix
+++ b/pkgs/development/python-modules/boost-histogram/default.nix
@@ -58,7 +58,7 @@ buildPythonPackage rec {
     pytest-benchmark
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
     # Segfaults: boost_histogram/_internal/hist.py", line 799 in sum
diff --git a/pkgs/development/python-modules/bork/default.nix b/pkgs/development/python-modules/bork/default.nix
index cd6220610bab..e90a73431efb 100644
--- a/pkgs/development/python-modules/bork/default.nix
+++ b/pkgs/development/python-modules/bork/default.nix
@@ -57,7 +57,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pytestFlagsArray = [ "-m 'not network'" ];
+  disabledTestMarks = [ "network" ];
 
   disabledTests = [
     # tries to call python -m bork
diff --git a/pkgs/development/python-modules/bytewax/default.nix b/pkgs/development/python-modules/bytewax/default.nix
index 204f1af73b14..d5ac41491d04 100644
--- a/pkgs/development/python-modules/bytewax/default.nix
+++ b/pkgs/development/python-modules/bytewax/default.nix
@@ -84,8 +84,11 @@ buildPythonPackage rec {
     pytest-benchmark
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--benchmark-disable"
+  ];
+
+  enabledTestPaths = [
     "pytests"
   ];
 
diff --git a/pkgs/development/python-modules/canmatrix/default.nix b/pkgs/development/python-modules/canmatrix/default.nix
index 511afe5f353a..780d110f6a94 100644
--- a/pkgs/development/python-modules/canmatrix/default.nix
+++ b/pkgs/development/python-modules/canmatrix/default.nix
@@ -58,9 +58,13 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  pytestFlagsArray = [
+  pytestFlags = [
     # long_envvar_name_imports requires stable key value pair ordering
-    "-s src/canmatrix"
+    "-s"
+  ];
+
+  enabledTestPaths = [
+    "src/canmatrix"
     "tests/"
   ];
 
diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
index 9b40977a9213..5f5f5af821e5 100644
--- a/pkgs/development/python-modules/cartopy/default.nix
+++ b/pkgs/development/python-modules/cartopy/default.nix
@@ -76,11 +76,14 @@ buildPythonPackage rec {
     export HOME=$TMPDIR
   '';
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--pyargs"
     "cartopy"
-    "-m"
-    "'not network and not natural_earth'"
+  ];
+
+  disabledTestMarks = [
+    "network"
+    "natural_earth"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
index 6ba6faedf147..6294177d069e 100644
--- a/pkgs/development/python-modules/curl-cffi/default.nix
+++ b/pkgs/development/python-modules/curl-cffi/default.nix
@@ -74,10 +74,13 @@ buildPythonPackage rec {
     rm -r curl_cffi
   '';
 
-  pytestFlags = [
+  enabledTestPaths = [
     "tests/unittest"
+  ];
+
+  disabledTestPaths = [
     # test accesses network
-    "--deselect tests/unittest/test_smoke.py::test_async"
+    "tests/unittest/test_smoke.py::test_async"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index 724477ee7ffd..a1e1e4f6d0af 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -112,11 +112,14 @@ buildPythonPackage rec {
     ++ optional-dependencies.dataframe;
   versionCheckProgramArg = "--version";
 
-  pytestFlagsArray = [
+  pytestFlags = [
     # Rerun failed tests up to three times
-    "--reruns 3"
+    "--reruns=3"
+  ];
+
+  disabledTestMarks = [
     # Don't run tests that require network access
-    "-m 'not network'"
+    "network"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/datasette/default.nix b/pkgs/development/python-modules/datasette/default.nix
index 10bd7e91037b..61bd43a42884 100644
--- a/pkgs/development/python-modules/datasette/default.nix
+++ b/pkgs/development/python-modules/datasette/default.nix
@@ -87,13 +87,15 @@ buildPythonPackage rec {
     trustme
   ];
 
+  pytestFlags = [
+    # datasette/app.py:14: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
+    "-Wignore::DeprecationWarning"
+  ];
+
   # takes 30-180 mins to run entire test suite, not worth the CPU resources, slows down reviews
   # with pytest-xdist, it still takes around 10 mins with 32 cores
   # just run the csv tests, as this should give some indictation of correctness
-  pytestFlagsArray = [
-    # datasette/app.py:14: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
-    "-W"
-    "ignore::DeprecationWarning"
+  enabledTestPaths = [
     "tests/test_csv.py"
   ];
 
diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
index 8732a1b2aa1a..45d2db8f6543 100644
--- a/pkgs/development/python-modules/deltalake/default.nix
+++ b/pkgs/development/python-modules/deltalake/default.nix
@@ -78,9 +78,12 @@ buildPythonPackage rec {
     rm -rf deltalake
   '';
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--benchmark-disable"
-    "-m 'not integration'"
+  ];
+
+  disabledTestMarks = [
+    "integration"
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
index d4bcd7e0e9e6..b5b43a499ca5 100644
--- a/pkgs/development/python-modules/devito/default.nix
+++ b/pkgs/development/python-modules/devito/default.nix
@@ -73,39 +73,15 @@ buildPythonPackage rec {
     scipy
   ];
 
-  pytestFlagsArray =
-    [
-      "-x"
-      # Tests marked as 'parallel' require mpi and fail in the sandbox:
-      # FileNotFoundError: [Errno 2] No such file or directory: 'mpiexec'
-      "-m 'not parallel'"
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-      # assert np.all(f.data == check)
-      # assert Data(False)
-      "--deselect tests/test_data.py::TestDataReference::test_w_data"
-
-      # AssertionError: assert 'omp for schedule(dynamic,1)' == 'omp for coll...le(dynamic,1)'
-      "--deselect tests/test_dle.py::TestNestedParallelism::test_nested_cache_blocking_structure_subdims"
-
-      # codepy.CompileError: module compilation failed
-      # FAILED compiler invocation
-      "--deselect tests/test_dle.py::TestNodeParallelism::test_dynamic_nthreads"
-
-      # AssertionError: assert all(not i.pragmas for i in iters[2:])
-      "--deselect tests/test_dle.py::TestNodeParallelism::test_incr_perfect_sparse_outer"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # IndexError: tuple index out of range
-      "--deselect tests/test_dle.py::TestNestedParallelism"
-
-      # codepy.CompileError: module compilation failed
-      "--deselect tests/test_autotuner.py::test_nested_nthreads"
+  pytestFlags = [
+    "-x"
+  ];
 
-      # assert np.all(np.isclose(f0.data, check0))
-      # assert Data(false)
-      "--deselect tests/test_interpolation.py::TestSubDomainInterpolation::test_inject_subdomain"
-    ];
+  disabledTestMarks = [
+    # Tests marked as 'parallel' require mpi and fail in the sandbox:
+    # FileNotFoundError: [Errno 2] No such file or directory: 'mpiexec'
+    "parallel"
+  ];
 
   disabledTests =
     [
@@ -143,7 +119,33 @@ buildPythonPackage rec {
       [
         # Flaky: codepy.CompileError: module compilation failed
         "tests/test_dse.py"
-      ];
+      ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      # assert np.all(f.data == check)
+      # assert Data(False)
+      "tests/test_data.py::TestDataReference::test_w_data"
+
+      # AssertionError: assert 'omp for schedule(dynamic,1)' == 'omp for coll...le(dynamic,1)'
+      "tests/test_dle.py::TestNestedParallelism::test_nested_cache_blocking_structure_subdims"
+
+      # codepy.CompileError: module compilation failed
+      # FAILED compiler invocation
+      "tests/test_dle.py::TestNodeParallelism::test_dynamic_nthreads"
+
+      # AssertionError: assert all(not i.pragmas for i in iters[2:])
+      "tests/test_dle.py::TestNodeParallelism::test_incr_perfect_sparse_outer"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # IndexError: tuple index out of range
+      "tests/test_dle.py::TestNestedParallelism"
+
+      # codepy.CompileError: module compilation failed
+      "tests/test_autotuner.py::test_nested_nthreads"
+
+      # assert np.all(np.isclose(f0.data, check0))
+      # assert Data(false)
+      "tests/test_interpolation.py::TestSubDomainInterpolation::test_inject_subdomain"
+    ];
 
   pythonImportsCheck = [ "devito" ];
 
diff --git a/pkgs/development/python-modules/diceware/default.nix b/pkgs/development/python-modules/diceware/default.nix
index 8bdf831cc580..6eaaf2362413 100644
--- a/pkgs/development/python-modules/diceware/default.nix
+++ b/pkgs/development/python-modules/diceware/default.nix
@@ -25,9 +25,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pytestFlagsArray = [
+  disabledTestMarks = [
     # see https://github.com/ulif/diceware/commit/a7d844df76cd4b95a717f21ef5aa6167477b6733
-    "-m 'not packaging'"
+    "packaging"
   ];
 
   pythonImportsCheck = [ "diceware" ];
diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
index fc1bbff2f9de..696e8e4e63ad 100644
--- a/pkgs/development/python-modules/diofant/default.nix
+++ b/pkgs/development/python-modules/diofant/default.nix
@@ -55,12 +55,6 @@ buildPythonPackage rec {
 
   doCheck = false; # some tests get stuck easily
 
-  pytestFlagsArray = [
-    "-W"
-    "ignore::DeprecationWarning"
-    "-m 'not slow'"
-  ];
-
   nativeCheckInputs = [
     hypothesis
     pexpect
@@ -69,6 +63,14 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pytestFlags = [
+    "-Wignore::DeprecationWarning"
+  ];
+
+  disabledTestMarks = [
+    "slow"
+  ];
+
   disabledTests = [
     # AssertionError: assert '9.9012134805...5147838841057' == '2.7182818284...2178525166427'
     "test_evalf_fast_series"
diff --git a/pkgs/development/python-modules/dj-stripe/default.nix b/pkgs/development/python-modules/dj-stripe/default.nix
index 85995369785e..ec8fed73a89e 100644
--- a/pkgs/development/python-modules/dj-stripe/default.nix
+++ b/pkgs/development/python-modules/dj-stripe/default.nix
@@ -45,69 +45,69 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [
-    "--deselect=tests/test_customer.py::TestCustomer::test_customer_sync_unsupported_source"
-    "--deselect=tests/test_customer.py::TestCustomer::test_upcoming_invoice_plan"
-    "--deselect=tests/test_customer.py::TestCustomerLegacy::test_upcoming_invoice"
-    "--deselect=tests/test_event_handlers.py::TestCustomerEvents::test_customer_default_source_deleted"
-    "--deselect=tests/test_event_handlers.py::TestCustomerEvents::test_customer_deleted"
-    "--deselect=tests/test_event_handlers.py::TestCustomerEvents::test_customer_source_double_delete"
-    "--deselect=tests/test_event_handlers.py::TestPlanEvents::test_plan_created"
-    "--deselect=tests/test_event_handlers.py::TestPlanEvents::test_plan_deleted"
-    "--deselect=tests/test_event_handlers.py::TestPlanEvents::test_plan_updated_request_object"
-    "--deselect=tests/test_event_handlers.py::TestTaxIdEvents::test_tax_id_created"
-    "--deselect=tests/test_event_handlers.py::TestTaxIdEvents::test_tax_id_deleted"
-    "--deselect=tests/test_event_handlers.py::TestTaxIdEvents::test_tax_id_updated"
-    "--deselect=tests/test_invoice.py::InvoiceTest::test_upcoming_invoice"
-    "--deselect=tests/test_invoice.py::InvoiceTest::test_upcoming_invoice_with_subscription"
-    "--deselect=tests/test_invoice.py::InvoiceTest::test_upcoming_invoice_with_subscription_plan"
-    "--deselect=tests/test_invoice.py::TestInvoiceDecimal::test_decimal_tax_percent"
-    "--deselect=tests/test_plan.py::PlanCreateTest::test_create_from_djstripe_product"
-    "--deselect=tests/test_plan.py::PlanCreateTest::test_create_from_product_id"
-    "--deselect=tests/test_plan.py::PlanCreateTest::test_create_from_stripe_product"
-    "--deselect=tests/test_plan.py::PlanCreateTest::test_create_with_metadata"
-    "--deselect=tests/test_price.py::PriceCreateTest::test_create_from_djstripe_product"
-    "--deselect=tests/test_price.py::PriceCreateTest::test_create_from_product_id"
-    "--deselect=tests/test_price.py::PriceCreateTest::test_create_from_stripe_product"
-    "--deselect=tests/test_price.py::PriceCreateTest::test_create_with_metadata"
-    "--deselect=tests/test_settings.py::TestSubscriberModelRetrievalMethod::test_bad_callback"
-    "--deselect=tests/test_settings.py::TestSubscriberModelRetrievalMethod::test_no_callback"
-    "--deselect=tests/test_settings.py::TestStripeApiVersion::test_global_stripe_api_version"
-    "--deselect=tests/test_subscription.py::TestSubscriptionDecimal::test_decimal_application_fee_percent"
-    "--deselect=tests/test_tax_id.py::TestTaxIdStr::test___str__"
-    "--deselect=tests/test_tax_id.py::TestTransfer::test__api_create"
-    "--deselect=tests/test_tax_id.py::TestTransfer::test__api_create_no_customer"
-    "--deselect=tests/test_tax_id.py::TestTransfer::test__api_create_no_id_kwarg"
-    "--deselect=tests/test_tax_id.py::TestTransfer::test_api_list"
-    "--deselect=tests/test_tax_id.py::TestTransfer::test_api_retrieve"
-    "--deselect=tests/test_tax_rates.py::TestTaxRateDecimal::test_decimal_tax_percent"
-    "--deselect=tests/test_transfer_reversal.py::TestTransfer::test_api_list"
-    "--deselect=tests/test_transfer_reversal.py::TestTransfer::test_api_retrieve"
-    "--deselect=tests/test_usage_record.py::TestUsageRecord::test___str__"
-    "--deselect=tests/test_usage_record.py::TestUsageRecord::test__api_create"
-    "--deselect=tests/test_usage_record_summary.py::TestUsageRecordSummary::test___str__"
-    "--deselect=tests/test_usage_record_summary.py::TestUsageRecordSummary::test_api_list"
-    "--deselect=tests/test_usage_record_summary.py::TestUsageRecordSummary::test_sync_from_stripe_data"
-    "--deselect=tests/test_views.py::TestConfirmCustomActionView::test__cancel_subscription_instances_stripe_invalid_request_error"
-    "--deselect=tests/test_views.py::TestConfirmCustomActionView::test__release_subscription_schedule_stripe_invalid_request_error"
-    "--deselect=tests/test_views.py::TestConfirmCustomActionView::test__cancel_subscription_schedule_stripe_invalid_request_error"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test___str__"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_error"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_good_connect_account"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_good_platform_account"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_invalid_verify_signature_fail"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_no_signature"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_no_validation_pass"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_remote_addr_is_empty_string"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_remote_addr_is_none"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_reraise_exception"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_retrieve_event_fail"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_retrieve_event_pass"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_test_event"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_verify_signature_pass"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_with_custom_callback"
-    "--deselect=tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_with_transfer_event_duplicate"
-    "--deselect=tests/test_webhooks.py::TestGetRemoteIp::test_get_remote_ip_remote_addr_is_none"
+  disabledTestPaths = [
+    "tests/test_customer.py::TestCustomer::test_customer_sync_unsupported_source"
+    "tests/test_customer.py::TestCustomer::test_upcoming_invoice_plan"
+    "tests/test_customer.py::TestCustomerLegacy::test_upcoming_invoice"
+    "tests/test_event_handlers.py::TestCustomerEvents::test_customer_default_source_deleted"
+    "tests/test_event_handlers.py::TestCustomerEvents::test_customer_deleted"
+    "tests/test_event_handlers.py::TestCustomerEvents::test_customer_source_double_delete"
+    "tests/test_event_handlers.py::TestPlanEvents::test_plan_created"
+    "tests/test_event_handlers.py::TestPlanEvents::test_plan_deleted"
+    "tests/test_event_handlers.py::TestPlanEvents::test_plan_updated_request_object"
+    "tests/test_event_handlers.py::TestTaxIdEvents::test_tax_id_created"
+    "tests/test_event_handlers.py::TestTaxIdEvents::test_tax_id_deleted"
+    "tests/test_event_handlers.py::TestTaxIdEvents::test_tax_id_updated"
+    "tests/test_invoice.py::InvoiceTest::test_upcoming_invoice"
+    "tests/test_invoice.py::InvoiceTest::test_upcoming_invoice_with_subscription"
+    "tests/test_invoice.py::InvoiceTest::test_upcoming_invoice_with_subscription_plan"
+    "tests/test_invoice.py::TestInvoiceDecimal::test_decimal_tax_percent"
+    "tests/test_plan.py::PlanCreateTest::test_create_from_djstripe_product"
+    "tests/test_plan.py::PlanCreateTest::test_create_from_product_id"
+    "tests/test_plan.py::PlanCreateTest::test_create_from_stripe_product"
+    "tests/test_plan.py::PlanCreateTest::test_create_with_metadata"
+    "tests/test_price.py::PriceCreateTest::test_create_from_djstripe_product"
+    "tests/test_price.py::PriceCreateTest::test_create_from_product_id"
+    "tests/test_price.py::PriceCreateTest::test_create_from_stripe_product"
+    "tests/test_price.py::PriceCreateTest::test_create_with_metadata"
+    "tests/test_settings.py::TestSubscriberModelRetrievalMethod::test_bad_callback"
+    "tests/test_settings.py::TestSubscriberModelRetrievalMethod::test_no_callback"
+    "tests/test_settings.py::TestStripeApiVersion::test_global_stripe_api_version"
+    "tests/test_subscription.py::TestSubscriptionDecimal::test_decimal_application_fee_percent"
+    "tests/test_tax_id.py::TestTaxIdStr::test___str__"
+    "tests/test_tax_id.py::TestTransfer::test__api_create"
+    "tests/test_tax_id.py::TestTransfer::test__api_create_no_customer"
+    "tests/test_tax_id.py::TestTransfer::test__api_create_no_id_kwarg"
+    "tests/test_tax_id.py::TestTransfer::test_api_list"
+    "tests/test_tax_id.py::TestTransfer::test_api_retrieve"
+    "tests/test_tax_rates.py::TestTaxRateDecimal::test_decimal_tax_percent"
+    "tests/test_transfer_reversal.py::TestTransfer::test_api_list"
+    "tests/test_transfer_reversal.py::TestTransfer::test_api_retrieve"
+    "tests/test_usage_record.py::TestUsageRecord::test___str__"
+    "tests/test_usage_record.py::TestUsageRecord::test__api_create"
+    "tests/test_usage_record_summary.py::TestUsageRecordSummary::test___str__"
+    "tests/test_usage_record_summary.py::TestUsageRecordSummary::test_api_list"
+    "tests/test_usage_record_summary.py::TestUsageRecordSummary::test_sync_from_stripe_data"
+    "tests/test_views.py::TestConfirmCustomActionView::test__cancel_subscription_instances_stripe_invalid_request_error"
+    "tests/test_views.py::TestConfirmCustomActionView::test__release_subscription_schedule_stripe_invalid_request_error"
+    "tests/test_views.py::TestConfirmCustomActionView::test__cancel_subscription_schedule_stripe_invalid_request_error"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test___str__"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_error"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_good_connect_account"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_good_platform_account"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_invalid_verify_signature_fail"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_no_signature"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_no_validation_pass"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_remote_addr_is_empty_string"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_remote_addr_is_none"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_reraise_exception"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_retrieve_event_fail"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_retrieve_event_pass"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_test_event"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_verify_signature_pass"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_with_custom_callback"
+    "tests/test_webhooks.py::TestWebhookEventTrigger::test_webhook_with_transfer_event_duplicate"
+    "tests/test_webhooks.py::TestGetRemoteIp::test_get_remote_ip_remote_addr_is_none"
   ];
 
   pythonImportsCheck = [ "djstripe" ];
diff --git a/pkgs/development/python-modules/django-crispy-forms/default.nix b/pkgs/development/python-modules/django-crispy-forms/default.nix
index 6a353b2776dc..95a359023de2 100644
--- a/pkgs/development/python-modules/django-crispy-forms/default.nix
+++ b/pkgs/development/python-modules/django-crispy-forms/default.nix
@@ -33,8 +33,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--ds=crispy_forms.tests.test_settings"
+  ];
+
+  enabledTestPaths = [
     "crispy_forms/tests/"
   ];
 
diff --git a/pkgs/development/python-modules/django-q2/default.nix b/pkgs/development/python-modules/django-q2/default.nix
index 3b388ab34cf5..58ea0ef97a0a 100644
--- a/pkgs/development/python-modules/django-q2/default.nix
+++ b/pkgs/development/python-modules/django-q2/default.nix
@@ -99,7 +99,7 @@ buildPythonPackage rec {
     "django_q/tests/test_commands.py"
   ];
 
-  pytestFlagsArray = [ "-vv" ];
+  pytestFlags = [ "-vv" ];
 
   __darwinAllowLocalNetworking = true;
 
diff --git a/pkgs/development/python-modules/django-redis/default.nix b/pkgs/development/python-modules/django-redis/default.nix
index 5ef1907e22f1..81ab7982629a 100644
--- a/pkgs/development/python-modules/django-redis/default.nix
+++ b/pkgs/development/python-modules/django-redis/default.nix
@@ -67,9 +67,8 @@ buildPythonPackage rec {
   # https://github.com/jazzband/django-redis/issues/777
   dontUsePytestXdist = true;
 
-  pytestFlagsArray = [
-    "-W"
-    "ignore::DeprecationWarning"
+  pytestFlags = [
+    "-Wignore::DeprecationWarning"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/dotwiz/default.nix b/pkgs/development/python-modules/dotwiz/default.nix
index 03376177ebd3..ab11cac578f0 100644
--- a/pkgs/development/python-modules/dotwiz/default.nix
+++ b/pkgs/development/python-modules/dotwiz/default.nix
@@ -27,9 +27,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dotwiz" ];
 
-  pytestFlagsArray = [
-    "--ignore=benchmarks"
-    "--ignore-glob=*integration*"
+  disabledTestPaths = [
+    "benchmarks"
+    "integration*"
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/dtw-python/default.nix b/pkgs/development/python-modules/dtw-python/default.nix
index b613bb819028..6bdadfac010d 100644
--- a/pkgs/development/python-modules/dtw-python/default.nix
+++ b/pkgs/development/python-modules/dtw-python/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   # We need to run tests on real built package: https://github.com/NixOS/nixpkgs/issues/255262
   # tests/ are not included to output package, so we have to set path explicitly
   preCheck = ''
-    appendToVar pytestFlagsArray "$src/tests"
+    appendToVar enabledTestPaths "$src/tests"
     cd $out
   '';
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/duckdb-engine/default.nix b/pkgs/development/python-modules/duckdb-engine/default.nix
index 61ffd36874a8..a8c3d5fb3ffc 100644
--- a/pkgs/development/python-modules/duckdb-engine/default.nix
+++ b/pkgs/development/python-modules/duckdb-engine/default.nix
@@ -63,16 +63,15 @@ buildPythonPackage rec {
       snapshottest
     ];
 
-  pytestFlagsArray = [
-    "-m"
-    "'not remote_data'"
-  ];
-
   disabledTestPaths = lib.optionals (pythonAtLeast "3.12") [
     # requires snapshottest
     "duckdb_engine/tests/test_datatypes.py"
   ];
 
+  disabledTestMarks = [
+    "remote_data"
+  ];
+
   disabledTests = [
     # user agent not available in nixpkgs
     "test_user_agent"
diff --git a/pkgs/development/python-modules/f5-icontrol-rest/default.nix b/pkgs/development/python-modules/f5-icontrol-rest/default.nix
index a6e342fb14ca..2ea25246e63a 100644
--- a/pkgs/development/python-modules/f5-icontrol-rest/default.nix
+++ b/pkgs/development/python-modules/f5-icontrol-rest/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   # needs to be updated to newer pytest version and requires physical device
   doCheck = false;
 
-  pytestFlags = [ "icontrol/test" ];
+  enabledTestPaths = [ "icontrol/test" ];
 
   pythonImportsCheck = [ "icontrol" ];
 
diff --git a/pkgs/development/python-modules/faker/default.nix b/pkgs/development/python-modules/faker/default.nix
index e02a83d91c09..6ae251e20af2 100644
--- a/pkgs/development/python-modules/faker/default.nix
+++ b/pkgs/development/python-modules/faker/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   ];
 
   # avoid tests which import random2, an abandoned library
-  pytestFlagsArray = [ "--ignore=tests/providers/test_ssn.py" ];
+  disabledTestPaths = [ "tests/providers/test_ssn.py" ];
   pythonImportsCheck = [ "faker" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
index 4ad025d29c9f..78151cd6f485 100644
--- a/pkgs/development/python-modules/fakeredis/default.nix
+++ b/pkgs/development/python-modules/fakeredis/default.nix
@@ -55,7 +55,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "fakeredis" ];
 
-  pytestFlagsArray = [ "-m 'not slow'" ];
+  disabledTestMarks = [ "slow" ];
 
   preCheck = ''
     redisTestPort=6390
diff --git a/pkgs/development/python-modules/fastcrc/default.nix b/pkgs/development/python-modules/fastcrc/default.nix
index 08f3ecacb279..94c4fed846b0 100644
--- a/pkgs/development/python-modules/fastcrc/default.nix
+++ b/pkgs/development/python-modules/fastcrc/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage {
     pytest-benchmark
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   # Python source files interfere with testing
   preCheck = ''
diff --git a/pkgs/development/python-modules/fastjsonschema/default.nix b/pkgs/development/python-modules/fastjsonschema/default.nix
index ad250ee1715c..0327f26f5201 100644
--- a/pkgs/development/python-modules/fastjsonschema/default.nix
+++ b/pkgs/development/python-modules/fastjsonschema/default.nix
@@ -38,9 +38,9 @@ buildPythonPackage rec {
       "test_compile_to_code_custom_format" # cannot import temporary module created during test
     ];
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # fastjsonschema.exceptions.JsonSchemaDefinitionException: Unknown format uuid/duration
-    "--deselect=tests/json_schema/test_draft2019.py::test"
+    "tests/json_schema/test_draft2019.py::test"
   ];
 
   pythonImportsCheck = [ "fastjsonschema" ];
diff --git a/pkgs/development/python-modules/fiona/default.nix b/pkgs/development/python-modules/fiona/default.nix
index c6dbee62dd7e..c69c661eaf99 100644
--- a/pkgs/development/python-modules/fiona/default.nix
+++ b/pkgs/development/python-modules/fiona/default.nix
@@ -75,10 +75,10 @@ buildPythonPackage rec {
     rm -r fiona # prevent importing local fiona
   '';
 
-  pytestFlagsArray = [
+  disabledTestMarks = [
     # Tests with gdal marker do not test the functionality of Fiona,
     # but they are used to check GDAL driver capabilities.
-    "-m 'not gdal'"
+    "gdal"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/firedrake-fiat/default.nix b/pkgs/development/python-modules/firedrake-fiat/default.nix
index 45fbe6ad8841..10f348818690 100644
--- a/pkgs/development/python-modules/firedrake-fiat/default.nix
+++ b/pkgs/development/python-modules/firedrake-fiat/default.nix
@@ -58,7 +58,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--skip-download"
   ];
 
diff --git a/pkgs/development/python-modules/flask-dramatiq/default.nix b/pkgs/development/python-modules/flask-dramatiq/default.nix
index 4aa30f39808a..36671a230517 100644
--- a/pkgs/development/python-modules/flask-dramatiq/default.nix
+++ b/pkgs/development/python-modules/flask-dramatiq/default.nix
@@ -61,8 +61,11 @@ buildPythonPackage {
     python3 ./example.py db upgrade
   '';
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "-x"
+  ];
+
+  disabledTestPaths = [
     "tests/func/"
     "tests/unit"
   ];
diff --git a/pkgs/development/python-modules/flask-restx/default.nix b/pkgs/development/python-modules/flask-restx/default.nix
index c9c63350d335..69db0d959cf2 100644
--- a/pkgs/development/python-modules/flask-restx/default.nix
+++ b/pkgs/development/python-modules/flask-restx/default.nix
@@ -60,15 +60,17 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray =
+  pytestFlags = [
+    "--benchmark-disable"
+  ];
+  disabledTestPaths =
     [
-      "--benchmark-disable"
-      "--deselect=tests/test_inputs.py::URLTest::test_check"
-      "--deselect=tests/test_inputs.py::EmailTest::test_valid_value_check"
-      "--deselect=tests/test_logging.py::LoggingTest::test_override_app_level"
+      "tests/test_inputs.py::URLTest::test_check"
+      "tests/test_inputs.py::EmailTest::test_valid_value_check"
+      "tests/test_logging.py::LoggingTest::test_override_app_level"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "--deselect=tests/test_inputs.py::EmailTest::test_invalid_values_check"
+      "tests/test_inputs.py::EmailTest::test_invalid_values_check"
     ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/flask-unsign/default.nix b/pkgs/development/python-modules/flask-unsign/default.nix
index 970e7ddb9c9d..5fddee23c387 100644
--- a/pkgs/development/python-modules/flask-unsign/default.nix
+++ b/pkgs/development/python-modules/flask-unsign/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "flask_unsign" ];
 
-  pytestFlagsArray = [ "tests/flask_unsign.py" ];
+  enabledTestPaths = [ "tests/flask_unsign.py" ];
 
   meta = {
     description = "Command line tool to fetch, decode, brute-force and craft session cookies of Flask applications";
diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index 0ddc30d8fe1c..bad48ac61bc5 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -83,11 +83,10 @@ buildPythonPackage rec {
     tensorflow
   ];
 
-  pytestFlagsArray = [
-    "-W"
+  pytestFlags = [
     # DeprecationWarning: Triggering of __jax_array__() during abstractification is deprecated.
     # To avoid this error, either explicitly convert your object using jax.numpy.array(), or register your object as a pytree.
-    "ignore::DeprecationWarning"
+    "-Wignore::DeprecationWarning"
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/geodatasets/default.nix b/pkgs/development/python-modules/geodatasets/default.nix
index f9f93fff2be5..c6f941755078 100644
--- a/pkgs/development/python-modules/geodatasets/default.nix
+++ b/pkgs/development/python-modules/geodatasets/default.nix
@@ -38,9 +38,9 @@ buildPythonPackage rec {
     export HOME=$TMPDIR
   '';
 
-  pytestFlagsArray = [
+  disabledTestMarks = [
     # disable tests which require network access
-    "-m 'not request'"
+    "request"
   ];
 
   pythonImportsCheck = [ "geodatasets" ];
diff --git a/pkgs/development/python-modules/getmac/default.nix b/pkgs/development/python-modules/getmac/default.nix
index 9e6149fa77ac..3915b8ebf488 100644
--- a/pkgs/development/python-modules/getmac/default.nix
+++ b/pkgs/development/python-modules/getmac/default.nix
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     "test_initialize_method_cache_valid_types"
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   pythonImportsCheck = [ "getmac" ];
 
diff --git a/pkgs/development/python-modules/geventhttpclient/default.nix b/pkgs/development/python-modules/geventhttpclient/default.nix
index cdcfe2a80f1f..8e6f94e0bef7 100644
--- a/pkgs/development/python-modules/geventhttpclient/default.nix
+++ b/pkgs/development/python-modules/geventhttpclient/default.nix
@@ -48,7 +48,7 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  pytestFlagsArray = [ "-m 'not network'" ];
+  disabledTestMarks = [ "network" ];
 
   pythonImportsCheck = [ "geventhttpclient" ];
 
diff --git a/pkgs/development/python-modules/gilknocker/default.nix b/pkgs/development/python-modules/gilknocker/default.nix
index 06e0376e50d7..fb6b432f3131 100644
--- a/pkgs/development/python-modules/gilknocker/default.nix
+++ b/pkgs/development/python-modules/gilknocker/default.nix
@@ -54,7 +54,7 @@ buildPythonPackage rec {
     pytest-rerunfailures
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   meta = {
     description = "Knock on the Python GIL, determine how busy it is";
diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
index f2e481d82714..328dc7ff83cc 100644
--- a/pkgs/development/python-modules/google-auth/default.nix
+++ b/pkgs/development/python-modules/google-auth/default.nix
@@ -81,6 +81,9 @@ buildPythonPackage rec {
     "system_tests/"
     # Requires a running aiohttp event loop
     "tests_async/"
+
+    # cryptography 44 compat issue
+    "tests/transport/test__mtls_helper.py::TestDecryptPrivateKey::test_success"
   ];
 
   pythonImportsCheck = [
@@ -88,11 +91,6 @@ buildPythonPackage rec {
     "google.oauth2"
   ];
 
-  pytestFlagsArray = [
-    # cryptography 44 compat issue
-    "--deselect=tests/transport/test__mtls_helper.py::TestDecryptPrivateKey::test_success"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   meta = {
diff --git a/pkgs/development/python-modules/gpuctypes/default.nix b/pkgs/development/python-modules/gpuctypes/default.nix
index 9b3bb75434f9..ece918da31c8 100644
--- a/pkgs/development/python-modules/gpuctypes/default.nix
+++ b/pkgs/development/python-modules/gpuctypes/default.nix
@@ -72,16 +72,15 @@ buildPythonPackage rec {
     ++ lib.optionals (!cudaSupport) [ "test/test_cuda.py" ];
 
   # Require GPU access to run (not available in the sandbox)
-  pytestFlagsArray =
+  disabledTests =
     lib.optionals (!testCudaRuntime) [
-      "-k"
-      "'not TestCUDADevice'"
+      "TestCUDADevice"
     ]
     ++ lib.optionals (!testRocmRuntime) [
-      "-k"
-      "'not TestHIPDevice'"
-    ]
-    ++ lib.optionals (testCudaRuntime || testOpenclRuntime || testRocmRuntime) [ "-v" ];
+      "TestHIPDevice"
+    ];
+
+  pytestFlags = lib.optionals (testCudaRuntime || testOpenclRuntime || testRocmRuntime) [ "-v" ];
 
   # Running these tests requires special configuration on the builder.
   # e.g. https://github.com/NixOS/nixpkgs/pull/256230 implements a nix
diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
index 818d16cfd922..203eaf39e590 100644
--- a/pkgs/development/python-modules/gql/default.nix
+++ b/pkgs/development/python-modules/gql/default.nix
@@ -82,9 +82,12 @@ buildPythonPackage rec {
     export PATH=$out/bin:$PATH
   '';
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--asyncio-mode=auto"
-    "-m 'not online'"
+  ];
+
+  disabledTestMarks = [
+    "online"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index 222dd15797af..7c18729a9b1b 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -86,10 +86,16 @@ buildPythonPackage rec {
     cat ${./conftest-skip-network-errors.py} >> test/conftest.py
   '';
 
-  pytestFlagsArray = [
+  pytestFlags = [
+    #"-x" "-Wignore" # uncomment for debugging help
+  ];
+
+  enabledTestPaths = [
     "test/"
-    "-m 'not flaky'"
-    #"-x" "-W" "ignore" # uncomment for debugging help
+  ];
+
+  disabledTestMarks = [
+    "flaky"
   ];
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 3cc2be55271e..d436879e21c7 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -322,10 +322,13 @@ buildPythonPackage rec {
     "test/test_docker/test_reverse_proxy_root_path/test_reverse_proxy_root_path.py"
   ];
 
-  pytestFlagsArray = [
+  disabledTestMarks = [
+    "flaky"
+  ];
+
+  pytestFlags = [
     "-x" # abort on first failure
-    "-m 'not flaky'"
-    #"-W" "ignore" # uncomment for debugging help
+    #"-Wignore" # uncomment for debugging help
   ];
 
   # check the binary works outside the build env
diff --git a/pkgs/development/python-modules/graphql-core/default.nix b/pkgs/development/python-modules/graphql-core/default.nix
index 1d1966183540..fa1aa996d623 100644
--- a/pkgs/development/python-modules/graphql-core/default.nix
+++ b/pkgs/development/python-modules/graphql-core/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   pythonImportsCheck = [ "graphql" ];
 
diff --git a/pkgs/development/python-modules/graspologic/default.nix b/pkgs/development/python-modules/graspologic/default.nix
index 7833df472eb7..dcfe08564835 100644
--- a/pkgs/development/python-modules/graspologic/default.nix
+++ b/pkgs/development/python-modules/graspologic/default.nix
@@ -73,18 +73,23 @@ buildPythonPackage rec {
     pytestCheckHook
     testfixtures
   ];
-  pytestFlagsArray = [
+
+  enabledTestPaths = [
     "tests"
-    "--ignore=docs"
-    "--ignore=tests/test_sklearn.py"
   ];
+
   disabledTests = [ "gridplot_outputs" ];
 
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
-    # SIGABRT
-    "tests/test_plot.py"
-    "tests/test_plot_matrix.py"
-  ];
+  disabledTestPaths =
+    [
+      "docs"
+      "tests/test_sklearn.py"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # SIGABRT
+      "tests/test_plot.py"
+      "tests/test_plot_matrix.py"
+    ];
 
   meta = with lib; {
     description = "Package for graph statistical algorithms";
diff --git a/pkgs/development/python-modules/great-expectations/default.nix b/pkgs/development/python-modules/great-expectations/default.nix
index fe2f4f5274c5..b5c4a6b21207 100644
--- a/pkgs/development/python-modules/great-expectations/default.nix
+++ b/pkgs/development/python-modules/great-expectations/default.nix
@@ -121,6 +121,12 @@ buildPythonPackage rec {
     "tests/render"
   ];
 
+  disabledTestMarks = [
+    "postgresql"
+    "snowflake"
+    "spark"
+  ];
+
   disabledTests = [
     # tries to access network:
     "test_checkpoint_run_with_data_docs_and_slack_actions_emit_page_links"
@@ -128,7 +134,6 @@ buildPythonPackage rec {
   ];
 
   pythonImportsCheck = [ "great_expectations" ];
-  pytestFlagsArray = [ "-m 'not spark and not postgresql and not snowflake'" ];
 
   meta = {
     broken = true; # 408 tests fail
diff --git a/pkgs/development/python-modules/gremlinpython/default.nix b/pkgs/development/python-modules/gremlinpython/default.nix
index dce3effc7cb1..78effa31c6cb 100644
--- a/pkgs/development/python-modules/gremlinpython/default.nix
+++ b/pkgs/development/python-modules/gremlinpython/default.nix
@@ -16,6 +16,8 @@
 }:
 
 buildPythonPackage rec {
+  __structuredAttrs = true;
+
   pname = "gremlinpython";
   version = "3.7.3";
   format = "setuptools";
@@ -73,23 +75,20 @@ buildPythonPackage rec {
     "tests/process/test_dsl.py"
     "tests/structure/io/test_functionalityio.py"
   ];
-  pytestFlagsArray =
-    let
-      fullDisabled = builtins.concatStringsSep " or " [
-        "test_transaction_commit"
-        "test_transaction_rollback"
-        "test_transaction_no_begin"
-        "test_multi_commit_transaction"
-        "test_multi_rollback_transaction"
-        "test_multi_commit_and_rollback"
-        "test_transaction_close_tx"
-        "test_transaction_close_tx_from_parent"
-      ];
-    in
-    [
-      # disabledTests doesn't quite allow us to be precise enough for this
-      "-k 'not ((TestFunctionalGraphSONIO and (test_timestamp or test_datetime or test_uuid)) or ${fullDisabled})'"
-    ];
+
+  disabledTests = [
+    "TestFunctionalGraphSONIO and test_timestamp"
+    "TestFunctionalGraphSONIO and test_datetime"
+    "TestFunctionalGraphSONIO and test_uuid"
+    "test_transaction_commit"
+    "test_transaction_rollback"
+    "test_transaction_no_begin"
+    "test_multi_commit_transaction"
+    "test_multi_rollback_transaction"
+    "test_multi_commit_and_rollback"
+    "test_transaction_close_tx"
+    "test_transaction_close_tx_from_parent"
+  ];
 
   meta = with lib; {
     description = "Gremlin-Python implements Gremlin, the graph traversal language of Apache TinkerPop, within the Python language";
diff --git a/pkgs/development/python-modules/holoviews/default.nix b/pkgs/development/python-modules/holoviews/default.nix
index 6dd3950c2587..7569f2f9c0f6 100644
--- a/pkgs/development/python-modules/holoviews/default.nix
+++ b/pkgs/development/python-modules/holoviews/default.nix
@@ -58,9 +58,8 @@ buildPythonPackage rec {
     flaky
   ];
 
-  pytestFlagsArray = [
-    "-W"
-    "ignore::FutureWarning"
+  pytestFlags = [
+    "-Wignore::FutureWarning"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/homf/default.nix b/pkgs/development/python-modules/homf/default.nix
index c5289c6d1359..1e28dcf06f32 100644
--- a/pkgs/development/python-modules/homf/default.nix
+++ b/pkgs/development/python-modules/homf/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
 
   # There are currently no checks which do not require network access, which breaks the check hook somehow?
   # nativeCheckInputs = [ pytestCheckHook ];
-  # pytestFlagsArray = [ "-m 'not network'" ];
+  # disabledTestMarks = [ "network" ];
 
   nativeBuildInputs = [ versionCheckHook ];
 
diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
index 9a2201ae6969..68dc27e353d4 100644
--- a/pkgs/development/python-modules/httplib2/default.nix
+++ b/pkgs/development/python-modules/httplib2/default.nix
@@ -63,7 +63,7 @@ buildPythonPackage rec {
       "test_connection_close"
     ];
 
-  pytestFlagsArray = [ "--ignore python2" ];
+  disabledTestPaths = [ "python2" ];
 
   pythonImportsCheck = [ "httplib2" ];
 
diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index a68bfb2bbf0b..ed9435190676 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -143,12 +143,12 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ] ++ lib.concatMap (name: optional-dependencies.${name}) testBackends;
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--benchmark-disable"
-    "-m"
-    "'${lib.concatStringsSep " or " testBackends} or core'"
   ];
 
+  enabledTestMarks = testBackends ++ [ "core" ];
+
   disabledTests = [
     # tries to download duckdb extensions
     "test_attach_sqlite"
diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index 443d386c4be4..3ad0df116de4 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     syrupy
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   pythonImportsCheck = [ "ical" ];
 
diff --git a/pkgs/development/python-modules/ignite/default.nix b/pkgs/development/python-modules/ignite/default.nix
index 85ba22b81f08..50184ac63b06 100644
--- a/pkgs/development/python-modules/ignite/default.nix
+++ b/pkgs/development/python-modules/ignite/default.nix
@@ -46,20 +46,23 @@ buildPythonPackage rec {
   # runs successfully in 3.9, however, async isn't correctly closed so it will fail after test suite.
   doCheck = pythonOlder "3.9";
 
+  enabledTestPaths = [
+    "tests/"
+  ];
+
   # Some packages are not in NixPkgs; other tests try to build distributed
   # models, which doesn't work in the sandbox.
   # avoid tests which need special packages
-  pytestFlagsArray = [
-    "--ignore=tests/ignite/contrib/handlers/test_clearml_logger.py"
-    "--ignore=tests/ignite/contrib/handlers/test_lr_finder.py"
-    "--ignore=tests/ignite/contrib/handlers/test_trains_logger.py"
-    "--ignore=tests/ignite/metrics/nlp/test_bleu.py"
-    "--ignore=tests/ignite/metrics/nlp/test_rouge.py"
-    "--ignore=tests/ignite/metrics/gan" # requires pytorch_fid; tries to download model to $HOME
-    "--ignore=tests/ignite/metrics/test_dill.py"
-    "--ignore=tests/ignite/metrics/test_psnr.py"
-    "--ignore=tests/ignite/metrics/test_ssim.py"
-    "tests/"
+  disabledTestPaths = [
+    "tests/ignite/contrib/handlers/test_clearml_logger.py"
+    "tests/ignite/contrib/handlers/test_lr_finder.py"
+    "tests/ignite/contrib/handlers/test_trains_logger.py"
+    "tests/ignite/metrics/nlp/test_bleu.py"
+    "tests/ignite/metrics/nlp/test_rouge.py"
+    "tests/ignite/metrics/gan" # requires pytorch_fid; tries to download model to $HOME
+    "tests/ignite/metrics/test_dill.py"
+    "tests/ignite/metrics/test_psnr.py"
+    "tests/ignite/metrics/test_ssim.py"
   ];
 
   # disable tests which need specific packages
diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index b0ec295e10a7..1196d4af0171 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -84,7 +84,7 @@ buildPythonPackage rec {
     ++ fsspec.optional-dependencies.github
     ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  pytestFlagsArray = [ "-m 'not needs_internet'" ];
+  disabledTestMarks = [ "needs_internet" ];
 
   preCheck = ''
     export IMAGEIO_USERDIR=$(mktemp -d)
diff --git a/pkgs/development/python-modules/isort/default.nix b/pkgs/development/python-modules/isort/default.nix
index 1a56040b083a..af72a6adc212 100644
--- a/pkgs/development/python-modules/isort/default.nix
+++ b/pkgs/development/python-modules/isort/default.nix
@@ -49,10 +49,10 @@ buildPythonPackage rec {
     export PATH=$PATH:$out/bin
   '';
 
-  pytestFlagsArray = [
-    "--ignore=tests/benchmark/" # requires pytest-benchmark
-    "--ignore=tests/integration/" # pulls in 10 other packages
-    "--ignore=tests/unit/profiles/test_black.py" # causes infinite recursion to include black
+  disabledTestPaths = [
+    "tests/benchmark/" # requires pytest-benchmark
+    "tests/integration/" # pulls in 10 other packages
+    "tests/unit/profiles/test_black.py" # causes infinite recursion to include black
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index c48a8b175464..f62ad7f98cbf 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -83,23 +83,26 @@ buildPythonPackage rec {
   # high parallelism will result in the tests getting stuck
   dontUsePytestXdist = true;
 
+  pytestFlags = [
+    "--numprocesses=4"
+    "-Wignore::DeprecationWarning"
+  ];
+
   # NOTE: Don't run the tests in the experimental directory as they require flax
   # which creates a circular dependency. See https://discourse.nixos.org/t/how-to-nix-ify-python-packages-with-circular-dependencies/14648/2.
   # Not a big deal, this is how the JAX docs suggest running the test suite
   # anyhow.
-  pytestFlagsArray =
-    [
-      "--numprocesses=4"
-      "-W ignore::DeprecationWarning"
-      "tests/"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # SystemError: nanobind::detail::nb_func_error_except(): exception could not be translated!
-      # reported at: https://github.com/jax-ml/jax/issues/26106
-      "--deselect tests/pjit_test.py::PJitErrorTest::testAxisResourcesMismatch"
-      "--deselect tests/shape_poly_test.py::ShapePolyTest"
-      "--deselect tests/tree_util_test.py::TreeTest"
-    ];
+  enabledTestPaths = [
+    "tests/"
+  ];
+
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # SystemError: nanobind::detail::nb_func_error_except(): exception could not be translated!
+    # reported at: https://github.com/jax-ml/jax/issues/26106
+    "tests/pjit_test.py::PJitErrorTest::testAxisResourcesMismatch"
+    "tests/shape_poly_test.py::ShapePolyTest"
+    "tests/tree_util_test.py::TreeTest"
+  ];
 
   # Prevents `tests/export_back_compat_test.py::CompatTest::test_*` tests from failing on darwin with
   # PermissionError: [Errno 13] Permission denied: '/tmp/back_compat_testdata/test_*.py'
diff --git a/pkgs/development/python-modules/jsonrpc-websocket/default.nix b/pkgs/development/python-modules/jsonrpc-websocket/default.nix
index 6a906ed55167..8047a7a7ebec 100644
--- a/pkgs/development/python-modules/jsonrpc-websocket/default.nix
+++ b/pkgs/development/python-modules/jsonrpc-websocket/default.nix
@@ -38,8 +38,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--asyncio-mode=auto"
+  ];
+
+  enabledTestPaths = [
     "tests.py"
   ];
 
diff --git a/pkgs/development/python-modules/jsonstreams/default.nix b/pkgs/development/python-modules/jsonstreams/default.nix
index 9367c986e06c..7fef695cf559 100644
--- a/pkgs/development/python-modules/jsonstreams/default.nix
+++ b/pkgs/development/python-modules/jsonstreams/default.nix
@@ -22,7 +22,13 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ six ];
 
   nativeCheckInputs = [ pytestCheckHook ];
-  pytestFlagsArray = [ "tests --doctest-modules jsonstreams" ];
+
+  pytestFlags = [ "--doctest-modules" ];
+
+  enabledTestPaths = [
+    "tests"
+    "jsonstreams"
+  ];
 
   meta = with lib; {
     broken = stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/development/python-modules/jupyter-collaboration/default.nix b/pkgs/development/python-modules/jupyter-collaboration/default.nix
index dace73df26e3..36d795e2d0d1 100644
--- a/pkgs/development/python-modules/jupyter-collaboration/default.nix
+++ b/pkgs/development/python-modules/jupyter-collaboration/default.nix
@@ -55,13 +55,15 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     # pytest.PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: '/build/source/pytest-cache-files-plraagdr'
-    "-p"
-    "no:cacheprovider"
-    "$src/tests"
+    "-pno:cacheprovider"
   ];
 
+  preCheck = ''
+    appendToVar enabledTestPaths "$src/tests"
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
diff --git a/pkgs/development/python-modules/kanidm/default.nix b/pkgs/development/python-modules/kanidm/default.nix
index e565a0019678..042ac0c0188a 100644
--- a/pkgs/development/python-modules/kanidm/default.nix
+++ b/pkgs/development/python-modules/kanidm/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "-m 'not network'" ];
+  disabledTestMarks = [ "network" ];
 
   pythonImportsCheck = [ "kanidm" ];
 
diff --git a/pkgs/development/python-modules/kserve/default.nix b/pkgs/development/python-modules/kserve/default.nix
index 4307c502f8b3..96460ce7b6f4 100644
--- a/pkgs/development/python-modules/kserve/default.nix
+++ b/pkgs/development/python-modules/kserve/default.nix
@@ -132,32 +132,30 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "kserve" ];
 
-  pytestFlagsArray =
+  disabledTestPaths =
     [
+      # Looks for a config file at the root of the repository
+      "test/test_inference_service_client.py"
+
       # AssertionError
-      "--deselect=test/test_server.py::TestTFHttpServerLoadAndUnLoad::test_unload"
+      "test/test_server.py::TestTFHttpServerLoadAndUnLoad::test_unload"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # RuntimeError: Failed to start GCS
-      "--deselect=test/test_dataplane.py::TestDataPlane::test_explain"
-      "--deselect=test/test_dataplane.py::TestDataPlane::test_infer"
-      "--deselect=test/test_dataplane.py::TestDataPlane::test_model_metadata"
-      "--deselect=test/test_dataplane.py::TestDataPlane::test_server_readiness"
-      "--deselect=test/test_server.py::TestRayServer::test_explain"
-      "--deselect=test/test_server.py::TestRayServer::test_health_handler"
-      "--deselect=test/test_server.py::TestRayServer::test_infer"
-      "--deselect=test/test_server.py::TestRayServer::test_list_handler"
-      "--deselect=test/test_server.py::TestRayServer::test_liveness_handler"
-      "--deselect=test/test_server.py::TestRayServer::test_predict"
+      "test/test_dataplane.py::TestDataPlane::test_explain"
+      "test/test_dataplane.py::TestDataPlane::test_infer"
+      "test/test_dataplane.py::TestDataPlane::test_model_metadata"
+      "test/test_dataplane.py::TestDataPlane::test_server_readiness"
+      "test/test_server.py::TestRayServer::test_explain"
+      "test/test_server.py::TestRayServer::test_health_handler"
+      "test/test_server.py::TestRayServer::test_infer"
+      "test/test_server.py::TestRayServer::test_list_handler"
+      "test/test_server.py::TestRayServer::test_liveness_handler"
+      "test/test_server.py::TestRayServer::test_predict"
       # Permission Error
-      "--deselect=test/test_server.py::TestMutiProcessServer::test_rest_server_multiprocess"
+      "test/test_server.py::TestMutiProcessServer::test_rest_server_multiprocess"
     ];
 
-  disabledTestPaths = [
-    # Looks for a config file at the root of the repository
-    "test/test_inference_service_client.py"
-  ];
-
   disabledTests =
     [
       # Require network access
diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index 27c7f542572c..f0e6b5b61a9e 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -95,7 +95,7 @@ buildPythonPackage rec {
     "test_timing"
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   meta = with lib; {
     description = "Embedded control & testing library";
diff --git a/pkgs/development/python-modules/lancedb/default.nix b/pkgs/development/python-modules/lancedb/default.nix
index 1f946f440893..7fc6fc227285 100644
--- a/pkgs/development/python-modules/lancedb/default.nix
+++ b/pkgs/development/python-modules/lancedb/default.nix
@@ -92,7 +92,7 @@ buildPythonPackage rec {
     cd python/python/tests
   '';
 
-  pytestFlagsArray = [ "-m 'not slow'" ];
+  disabledTestMarks = [ "slow" ];
 
   disabledTests = [
     # require tantivy which is not packaged in nixpkgs
diff --git a/pkgs/development/python-modules/langchain-deepseek/default.nix b/pkgs/development/python-modules/langchain-deepseek/default.nix
index 9ddeb8eb4310..8f82cbfb84a5 100644
--- a/pkgs/development/python-modules/langchain-deepseek/default.nix
+++ b/pkgs/development/python-modules/langchain-deepseek/default.nix
@@ -56,7 +56,7 @@ buildPythonPackage rec {
     syrupy
   ];
 
-  pytestFlagsArray = [ "tests/unit_tests" ];
+  enabledTestPaths = [ "tests/unit_tests" ];
 
   pythonImportsCheck = [ "langchain_deepseek" ];
 
diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
index 69f52f87cf9b..460c842ebebd 100644
--- a/pkgs/development/python-modules/langchain-fireworks/default.nix
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -58,7 +58,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "tests/unit_tests" ];
+  enabledTestPaths = [ "tests/unit_tests" ];
 
   pythonImportsCheck = [ "langchain_fireworks" ];
 
diff --git a/pkgs/development/python-modules/langchain-mistralai/default.nix b/pkgs/development/python-modules/langchain-mistralai/default.nix
index 6cc5a0baeec6..ceb636cc52cd 100644
--- a/pkgs/development/python-modules/langchain-mistralai/default.nix
+++ b/pkgs/development/python-modules/langchain-mistralai/default.nix
@@ -58,7 +58,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "tests/unit_tests" ];
+  enabledTestPaths = [ "tests/unit_tests" ];
 
   pythonImportsCheck = [ "langchain_mistralai" ];
 
diff --git a/pkgs/development/python-modules/langchain-perplexity/default.nix b/pkgs/development/python-modules/langchain-perplexity/default.nix
index acc783d3b46b..f54812f06cd6 100644
--- a/pkgs/development/python-modules/langchain-perplexity/default.nix
+++ b/pkgs/development/python-modules/langchain-perplexity/default.nix
@@ -56,7 +56,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "tests/unit_tests" ];
+  enabledTestPaths = [ "tests/unit_tests" ];
 
   pythonImportsCheck = [ "langchain_perplexity" ];
 
diff --git a/pkgs/development/python-modules/langchain-xai/default.nix b/pkgs/development/python-modules/langchain-xai/default.nix
index f1126507fe82..fd964d749e4a 100644
--- a/pkgs/development/python-modules/langchain-xai/default.nix
+++ b/pkgs/development/python-modules/langchain-xai/default.nix
@@ -58,7 +58,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "tests/unit_tests" ];
+  enabledTestPaths = [ "tests/unit_tests" ];
 
   pythonImportsCheck = [ "langchain_xai" ];
 
diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 164414e35f56..bb36c2777ade 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -101,10 +101,13 @@ buildPythonPackage rec {
     toml
   ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
+    "--only-core"
+  ];
+
+  enabledTestPaths = [
     # integration_tests require network access, database access and require `OPENAI_API_KEY`, etc.
     "tests/unit_tests"
-    "--only-core"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
index 48d3b15ff000..3de4ad995d5c 100644
--- a/pkgs/development/python-modules/lastversion/default.nix
+++ b/pkgs/development/python-modules/lastversion/default.nix
@@ -62,9 +62,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pytestFlags = [
+  enabledTestPaths = [
     "tests/test_cli.py"
-    "-k"
+  ];
+
+  enabledTests = [
     "test_cli_format"
   ];
 
diff --git a/pkgs/development/python-modules/ldap3/default.nix b/pkgs/development/python-modules/ldap3/default.nix
index 92870e2fbc6e..0f5aa1bf18ae 100644
--- a/pkgs/development/python-modules/ldap3/default.nix
+++ b/pkgs/development/python-modules/ldap3/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
-  pytestFlagsArray = [ "test/" ];
+  enabledTestPaths = [ "test/" ];
 
   preCheck = ''
     export SERVER=NONE
diff --git a/pkgs/development/python-modules/libipld/default.nix b/pkgs/development/python-modules/libipld/default.nix
index 21fafc0c727b..72c18fcb691b 100644
--- a/pkgs/development/python-modules/libipld/default.nix
+++ b/pkgs/development/python-modules/libipld/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
     pytest-xdist
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   disabledTests = [
     # touches network
diff --git a/pkgs/development/python-modules/limits/default.nix b/pkgs/development/python-modules/limits/default.nix
index f2e76f1cf317..1d7cb3806150 100644
--- a/pkgs/development/python-modules/limits/default.nix
+++ b/pkgs/development/python-modules/limits/default.nix
@@ -98,7 +98,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   disabledTests = [
     "test_moving_window_memcached"
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index da9d75d496eb..2b7894354fe3 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -219,8 +219,11 @@ let
       cp ${llm-echo.src}/llm_echo.py llm_echo.py
     '';
 
-    pytestFlagsArray = [
+    pytestFlags = [
       "-svv"
+    ];
+
+    enabledTestPaths = [
       "tests/"
     ];
 
diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
index bc7d2684cf2d..d6471d208d29 100644
--- a/pkgs/development/python-modules/magic-wormhole/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole/default.nix
@@ -106,7 +106,7 @@ buildPythonPackage rec {
     ++ optional-dependencies.dilation
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ unixtools.locale ];
 
-  pytestFlagsArray = [ "src/wormhole/test" ];
+  enabledTestPaths = [ "src/wormhole/test" ];
 
   __darwinAllowLocalNetworking = true;
 
diff --git a/pkgs/development/python-modules/manifest-ml/default.nix b/pkgs/development/python-modules/manifest-ml/default.nix
index 3772b33f2a29..915690a1b217 100644
--- a/pkgs/development/python-modules/manifest-ml/default.nix
+++ b/pkgs/development/python-modules/manifest-ml/default.nix
@@ -90,9 +90,9 @@ buildPythonPackage rec {
     export HOME=$TMPDIR
   '';
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # this file tries importing `deepspeed`, which is not yet packaged in nixpkgs
-    "--ignore=tests/test_huggingface_api.py"
+    "tests/test_huggingface_api.py"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/ml-collections/default.nix b/pkgs/development/python-modules/ml-collections/default.nix
index 25eeecf1ae1f..24001a85b1a7 100644
--- a/pkgs/development/python-modules/ml-collections/default.nix
+++ b/pkgs/development/python-modules/ml-collections/default.nix
@@ -36,9 +36,12 @@ buildPythonPackage rec {
     pytest-xdist
   ];
 
-  pytestFlagsArray = [
+  enabledTestPaths = [
     "ml_collections/"
-    "--ignore=ml_collections/config_dict/examples/examples_test.py" # From github workflows
+  ];
+
+  disabledTestPaths = [
+    "ml_collections/config_dict/examples/examples_test.py" # From github workflows
   ];
 
   pythonImportsCheck = [ "ml_collections" ];
diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index b05c0224608b..6e9306c258ff 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -111,7 +111,7 @@ let
       pytestCheckHook
     ];
 
-    pytestFlagsArray = [
+    enabledTestPaths = [
       "python/tests/"
     ];
 
diff --git a/pkgs/development/python-modules/mmengine/default.nix b/pkgs/development/python-modules/mmengine/default.nix
index a5debed6a138..52d2ff2a84c7 100644
--- a/pkgs/development/python-modules/mmengine/default.nix
+++ b/pkgs/development/python-modules/mmengine/default.nix
@@ -107,16 +107,16 @@ buildPythonPackage rec {
       export MKL_NUM_THREADS=1
     '';
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # Require unpackaged aim
-    "--deselect tests/test_visualizer/test_vis_backend.py::TestAimVisBackend"
+    "tests/test_visualizer/test_vis_backend.py::TestAimVisBackend"
 
     # Cannot find SSL certificate
     # _pygit2.GitError: OpenSSL error: failed to load certificates: error:00000000:lib(0)::reason(0)
-    "--deselect tests/test_visualizer/test_vis_backend.py::TestDVCLiveVisBackend"
+    "tests/test_visualizer/test_vis_backend.py::TestDVCLiveVisBackend"
 
     # AttributeError: type object 'MagicMock' has no attribute ...
-    "--deselect tests/test_fileio/test_backends/test_petrel_backend.py::TestPetrelBackend"
+    "tests/test_fileio/test_backends/test_petrel_backend.py::TestPetrelBackend"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/mne/default.nix b/pkgs/development/python-modules/mne/default.nix
index 308e455b6cd4..64371b27b48b 100644
--- a/pkgs/development/python-modules/mne/default.nix
+++ b/pkgs/development/python-modules/mne/default.nix
@@ -93,12 +93,17 @@ buildPythonPackage rec {
     "test_simulate_raw_bem"
   ];
 
-  pytestFlagsArray = [
-    "-m 'not (slowtest or ultraslowtest or pgtest)'"
+  pytestFlag = [
     # removes 700k lines form pytest log, remove this when scipy is at v1.17.0
     "--disable-warnings"
   ];
 
+  disabledTestMarks = [
+    "slowtest"
+    "ultraslowtest"
+    "pgtest"
+  ];
+
   pythonImportsCheck = [ "mne" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
index 3cd880c4f99d..661799438977 100644
--- a/pkgs/development/python-modules/moto/default.nix
+++ b/pkgs/development/python-modules/moto/default.nix
@@ -316,13 +316,14 @@ buildPythonPackage rec {
   env.AWS_ACCESS_KEY_ID = "ak";
   env.AWS_SECRET_ACCESS_KEY = "sk";
 
-  pytestFlagsArray = [
-    "-m"
-    "'not network and not requires_docker'"
-
+  pytestFlags = [
     # Matches upstream configuration, presumably due to expensive setup/teardown.
-    "--dist"
-    "loadscope"
+    "--dist=loadscope"
+  ];
+
+  disabledTestMarks = [
+    "network"
+    "requires_docker"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/ndindex/default.nix b/pkgs/development/python-modules/ndindex/default.nix
index 2c8fec5e26d3..86eeca4b0b4b 100644
--- a/pkgs/development/python-modules/ndindex/default.nix
+++ b/pkgs/development/python-modules/ndindex/default.nix
@@ -68,9 +68,8 @@ buildPythonPackage rec {
     sympy
   ] ++ optional-dependencies.arrays;
 
-  pytestFlagsArray = [
-    "--hypothesis-profile"
-    "ci"
+  pytestFlags = [
+    "--hypothesis-profile=ci"
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/nestedtext/default.nix b/pkgs/development/python-modules/nestedtext/default.nix
index 5ef27b3c99de..40aa93be7120 100644
--- a/pkgs/development/python-modules/nestedtext/default.nix
+++ b/pkgs/development/python-modules/nestedtext/default.nix
@@ -43,12 +43,9 @@ buildPythonPackage rec {
   # enabled when building passthru.tests.
   doCheck = false;
 
-  pytestFlagsArray = [
-    # Avoids an ImportMismatchError.
-    "--ignore=build"
-  ];
-
   disabledTestPaths = [
+    # Avoids an ImportMismatchError.
+    "build"
     # Examples are prefixed with test_
     "examples/"
   ];
diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 4f90733b5cf7..44338da97646 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -112,7 +112,7 @@ buildPythonPackage rec {
     cd $out
   '';
 
-  pytestFlagsArray = lib.optionals (!doFullCheck) [
+  enabledTestPaths = lib.optionals (!doFullCheck) [
     # These are the most basic tests. Running all tests is too expensive, and
     # some of them fail (also differently on different platforms), so it will
     # be too hard to maintain such a `disabledTests` list.
diff --git a/pkgs/development/python-modules/numbagg/default.nix b/pkgs/development/python-modules/numbagg/default.nix
index fc0fa55f0718..6ec6156d5def 100644
--- a/pkgs/development/python-modules/numbagg/default.nix
+++ b/pkgs/development/python-modules/numbagg/default.nix
@@ -54,7 +54,7 @@ buildPythonPackage rec {
     pytest-benchmark
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   meta = {
     description = "Fast N-dimensional aggregation functions with Numba";
diff --git a/pkgs/development/python-modules/numpy/1.nix b/pkgs/development/python-modules/numpy/1.nix
index 5d7216286564..b8812efd342d 100644
--- a/pkgs/development/python-modules/numpy/1.nix
+++ b/pkgs/development/python-modules/numpy/1.nix
@@ -143,9 +143,8 @@ buildPythonPackage rec {
   '';
 
   # https://github.com/numpy/numpy/blob/a277f6210739c11028f281b8495faf7da298dbef/numpy/_pytesttester.py#L180
-  pytestFlagsArray = [
-    "-m"
-    "not\\ slow" # fast test suite
+  disabledTestMarks = [
+    "slow" # fast test suite
   ];
 
   # https://github.com/numpy/numpy/issues/24548
diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
index e3f8a01cdb3d..62c9de57d35d 100644
--- a/pkgs/development/python-modules/numpy/2.nix
+++ b/pkgs/development/python-modules/numpy/2.nix
@@ -131,9 +131,8 @@ buildPythonPackage rec {
   '';
 
   # https://github.com/numpy/numpy/blob/a277f6210739c11028f281b8495faf7da298dbef/numpy/_pytesttester.py#L180
-  pytestFlagsArray = [
-    "-m"
-    "not\\ slow" # fast test suite
+  disabledTestMarks = [
+    "slow" # fast test suite
   ];
 
   disabledTests =
diff --git a/pkgs/development/python-modules/nutpie/default.nix b/pkgs/development/python-modules/nutpie/default.nix
index 83a8a010d139..94226b74f7b7 100644
--- a/pkgs/development/python-modules/nutpie/default.nix
+++ b/pkgs/development/python-modules/nutpie/default.nix
@@ -81,7 +81,7 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "-v"
   ];
 
diff --git a/pkgs/development/python-modules/nvchecker/default.nix b/pkgs/development/python-modules/nvchecker/default.nix
index 7356b900ff19..31c200d60d7b 100644
--- a/pkgs/development/python-modules/nvchecker/default.nix
+++ b/pkgs/development/python-modules/nvchecker/default.nix
@@ -69,7 +69,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "nvchecker" ];
 
-  pytestFlagsArray = [ "-m 'not needs_net'" ];
+  disabledTestMarks = [ "needs_net" ];
 
   optional-dependencies = {
     # vercmp = [ pyalpm ];
diff --git a/pkgs/development/python-modules/odc-geo/default.nix b/pkgs/development/python-modules/odc-geo/default.nix
index c2d4b7f2b922..c6b91386b600 100644
--- a/pkgs/development/python-modules/odc-geo/default.nix
+++ b/pkgs/development/python-modules/odc-geo/default.nix
@@ -81,7 +81,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ optional-dependencies.all;
 
-  pytestFlagsArray = [ "-m 'not network'" ];
+  disabledTestMarks = [ "network" ];
 
   disabledTests = [
     # AttributeError (fixes: https://github.com/opendatacube/odc-geo/pull/202)
diff --git a/pkgs/development/python-modules/odc-stac/default.nix b/pkgs/development/python-modules/odc-stac/default.nix
index f4b3fa4a1214..740bb341efdd 100644
--- a/pkgs/development/python-modules/odc-stac/default.nix
+++ b/pkgs/development/python-modules/odc-stac/default.nix
@@ -68,7 +68,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ optional-dependencies.botocore;
 
-  pytestFlagsArray = [ "-m 'not network'" ];
+  disabledTestMarks = [ "network" ];
 
   disabledTests = [
     # pystac href error (possible related to network)
diff --git a/pkgs/development/python-modules/ome-zarr/default.nix b/pkgs/development/python-modules/ome-zarr/default.nix
index 4adc430736f4..85f5ae077103 100644
--- a/pkgs/development/python-modules/ome-zarr/default.nix
+++ b/pkgs/development/python-modules/ome-zarr/default.nix
@@ -58,25 +58,25 @@ buildPythonPackage rec {
     "test_s3_info"
   ];
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # Fail with RecursionError
     # https://github.com/ome/ome-zarr-py/issues/352
-    "--deselect=tests/test_cli.py::TestCli::test_astronaut_download"
-    "--deselect=tests/test_cli.py::TestCli::test_astronaut_info"
-    "--deselect=tests/test_cli.py::TestCli::test_coins_info"
-    "--deselect=tests/test_emitter.py::test_close"
-    "--deselect=tests/test_emitter.py::test_create_wrong_encoding"
-    "--deselect=tests/test_node.py::TestNode::test_image"
-    "--deselect=tests/test_node.py::TestNode::test_label"
-    "--deselect=tests/test_node.py::TestNode::test_labels"
-    "--deselect=tests/test_ome_zarr.py::TestOmeZarr::test_download"
-    "--deselect=tests/test_ome_zarr.py::TestOmeZarr::test_info"
-    "--deselect=tests/test_reader.py::TestReader::test_image"
-    "--deselect=tests/test_reader.py::TestReader::test_label"
-    "--deselect=tests/test_reader.py::TestReader::test_labels"
-    "--deselect=tests/test_starting_points.py::TestStartingPoints::test_label"
-    "--deselect=tests/test_starting_points.py::TestStartingPoints::test_labels"
-    "--deselect=tests/test_starting_points.py::TestStartingPoints::test_top_level"
+    "tests/test_cli.py::TestCli::test_astronaut_download"
+    "tests/test_cli.py::TestCli::test_astronaut_info"
+    "tests/test_cli.py::TestCli::test_coins_info"
+    "tests/test_emitter.py::test_close"
+    "tests/test_emitter.py::test_create_wrong_encoding"
+    "tests/test_node.py::TestNode::test_image"
+    "tests/test_node.py::TestNode::test_label"
+    "tests/test_node.py::TestNode::test_labels"
+    "tests/test_ome_zarr.py::TestOmeZarr::test_download"
+    "tests/test_ome_zarr.py::TestOmeZarr::test_info"
+    "tests/test_reader.py::TestReader::test_image"
+    "tests/test_reader.py::TestReader::test_label"
+    "tests/test_reader.py::TestReader::test_labels"
+    "tests/test_starting_points.py::TestStartingPoints::test_label"
+    "tests/test_starting_points.py::TestStartingPoints::test_labels"
+    "tests/test_starting_points.py::TestStartingPoints::test_top_level"
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
index 0c9e7ab833fe..0040f6a1f7f8 100644
--- a/pkgs/development/python-modules/omegaconf/default.nix
+++ b/pkgs/development/python-modules/omegaconf/default.nix
@@ -65,9 +65,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "omegaconf" ];
 
-  pytestFlagsArray = [
-    "-W"
-    "ignore::DeprecationWarning"
+  pytestFlags = [
+    "-Wignore::DeprecationWarning"
   ];
 
   disabledTests =
diff --git a/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix b/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix
index c00498f74cec..d677dbda8762 100644
--- a/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage {
     requests
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   pythonImportsCheck = [ "opentelemetry.propagators.aws" ];
 
diff --git a/pkgs/development/python-modules/opuslib/default.nix b/pkgs/development/python-modules/opuslib/default.nix
index d97adbefb8a1..02d2caa52373 100644
--- a/pkgs/development/python-modules/opuslib/default.nix
+++ b/pkgs/development/python-modules/opuslib/default.nix
@@ -47,8 +47,11 @@ buildPythonPackage {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pytestFlagsArray = [
-    "tests/{decoder,encoder,hl_decoder,hl_encoder}.py"
+  enabledTestPaths = [
+    "tests/decoder.py"
+    "tests/encoder.py"
+    "tests/hl_decoder.py"
+    "tests/hl_encoder.py"
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index 739d8cbba372..6e8fd74abaab 100644
--- a/pkgs/development/python-modules/owslib/default.nix
+++ b/pkgs/development/python-modules/owslib/default.nix
@@ -55,9 +55,9 @@ buildPythonPackage rec {
     export PY_IGNORE_IMPORTMISMATCH=1
   '';
 
-  pytestFlagsArray = [
+  disabledTestMarks = [
     # Disable tests which require network access
-    "-m 'not online'"
+    "online"
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index f08952fe98e9..66e02ceee498 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -210,14 +210,19 @@ let
 
     __darwinAllowLocalNetworking = true;
 
-    pytestFlagsArray = [
-      # https://github.com/pandas-dev/pandas/blob/main/test_fast.sh
-      "-m"
-      "'not single_cpu and not slow and not network and not db and not slow_arm'"
+    pytestFlags = [
       # https://github.com/pandas-dev/pandas/issues/54907
       "--no-strict-data-files"
-      "--numprocesses"
-      "4"
+      "--numprocesses=4"
+    ];
+
+    disabledTestMarks = [
+      # https://github.com/pandas-dev/pandas/blob/main/test_fast.sh
+      "single_cpu"
+      "slow"
+      "network"
+      "db"
+      "slow_arm"
     ];
 
     disabledTests =
diff --git a/pkgs/development/python-modules/pandera/default.nix b/pkgs/development/python-modules/pandera/default.nix
index a5c37022473d..7ed6e538cd52 100644
--- a/pkgs/development/python-modules/pandera/default.nix
+++ b/pkgs/development/python-modules/pandera/default.nix
@@ -108,18 +108,16 @@ buildPythonPackage rec {
     pyarrow
   ] ++ optional-dependencies.all;
 
-  pytestFlagsArray = [
-    # KeyError: 'dask'
-    "--deselect=tests/dask/test_dask.py::test_series_schema"
-    "--deselect=tests/dask/test_dask_accessor.py::test_dataframe_series_add_schema"
-  ];
-
   disabledTestPaths = [
     "tests/fastapi/test_app.py" # tries to access network
     "tests/pandas/test_docs_setting_column_widths.py" # tests doc generation, requires sphinx
     "tests/modin" # requires modin, not in nixpkgs
     "tests/mypy/test_pandas_static_type_checking.py" # some typing failures
     "tests/pyspark" # requires spark
+
+    # KeyError: 'dask'
+    "tests/dask/test_dask.py::test_series_schema"
+    "tests/dask/test_dask_accessor.py::test_dataframe_series_add_schema"
   ];
 
   disabledTests =
diff --git a/pkgs/development/python-modules/papermill/default.nix b/pkgs/development/python-modules/papermill/default.nix
index 594fd654d594..00c707c33618 100644
--- a/pkgs/development/python-modules/papermill/default.nix
+++ b/pkgs/development/python-modules/papermill/default.nix
@@ -92,15 +92,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "papermill" ];
 
-  # Using pytestFlagsArray to prevent disabling false positives
-  pytestFlagsArray = [
-    # AssertionError: 'error' != 'display_data'
-    "--deselect=papermill/tests/test_execute.py::TestBrokenNotebook2::test"
-
-    # AssertionError: '\x1b[31mSystemExit\x1b[39m\x1b[31m:\x1b[39m 1\n' != '\x1b[0;31mSystemExit\x1b[0m\x1b[0;31m:\x1b[0m 1\n'
-    "--deselect=papermill/tests/test_execute.py::TestOutputFormatting::test_output_formatting"
-  ];
-
   disabledTests =
     [
       # pytest 8 compat
@@ -114,6 +105,12 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # ImportError: cannot import name 'mock_s3' from 'moto'
     "papermill/tests/test_s3.py"
+
+    # AssertionError: 'error' != 'display_data'
+    "papermill/tests/test_execute.py::TestBrokenNotebook2::test"
+
+    # AssertionError: '\x1b[31mSystemExit\x1b[39m\x1b[31m:\x1b[39m 1\n' != '\x1b[0;31mSystemExit\x1b[0m\x1b[0;31m:\x1b[0m 1\n'
+    "papermill/tests/test_execute.py::TestOutputFormatting::test_output_formatting"
   ];
 
   __darwinAllowLocalNetworking = true;
diff --git a/pkgs/development/python-modules/pdf2docx/default.nix b/pkgs/development/python-modules/pdf2docx/default.nix
index 8a14613443b9..64f69ecb3416 100644
--- a/pkgs/development/python-modules/pdf2docx/default.nix
+++ b/pkgs/development/python-modules/pdf2docx/default.nix
@@ -47,11 +47,13 @@ buildPythonPackage {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "-v"
-    "./test/test.py::TestConversion"
   ];
 
+  enabledTestPaths = [
+    "./test/test.py::TestConversion"
+  ];
   # Test fails due to "RuntimeError: cannot find builtin font with name 'Arial'":
   disabledTests = [ "test_unnamed_fonts" ];
 
diff --git a/pkgs/development/python-modules/pdoc/default.nix b/pkgs/development/python-modules/pdoc/default.nix
index da972ad56421..b87d85c42797 100644
--- a/pkgs/development/python-modules/pdoc/default.nix
+++ b/pkgs/development/python-modules/pdoc/default.nix
@@ -46,8 +46,8 @@ buildPythonPackage rec {
     "test/test_snapshot.py"
   ];
 
-  pytestFlagsArray = [
-    ''-m "not slow"'' # skip slow tests
+  disabledTestMarks = [
+    "slow" # skip slow tests
   ];
 
   __darwinAllowLocalNetworking = true;
diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 3f6ebf4e72fd..095172fbe643 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -106,11 +106,6 @@ buildPythonPackage rec {
     numpy
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  pytestFlagsArray = [
-    # Checks for very precise color values on what's basically white
-    "--deselect=Tests/test_file_avif.py::TestFileAvif::test_background_from_gif"
-  ];
-
   disabledTests =
     [
       # Code quality mismathch 9 vs 10
@@ -126,6 +121,9 @@ buildPythonPackage rec {
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
     # Crashes the interpreter
     "Tests/test_imagetk.py"
+
+    # Checks for very precise color values on what's basically white
+    "Tests/test_file_avif.py::TestFileAvif::test_background_from_gif"
   ];
 
   passthru.tests = {
diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index 1188b6a2ce3c..68c18a63ce0d 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -55,12 +55,15 @@ buildPythonPackage rec {
     export HOME=$(mktemp -d)
   '';
 
-  pytestFlagsArray = [
-    "--ignore=tests/test_install_all_packages.py"
+  pytestFlags = [
     # start local pypi server and use in tests
     "--net-pypiserver"
   ];
 
+  disabledTestPaths = [
+    "tests/test_install_all_packages.py"
+  ];
+
   disabledTests = [
     # disable tests which are difficult to emulate due to shell manipulations
     "path_warning"
diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index 6b2bf5d213ba..0fc073681434 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -239,11 +239,10 @@ buildPythonPackage rec {
       pytest-benchmark
     ];
 
-    pytestFlagsArray = [
+    pytestFlags = [
       "--benchmark-disable"
-      "-n auto"
-      "--dist loadgroup"
-      ''-m "slow or not slow"''
+      "-nauto"
+      "--dist=loadgroup"
     ];
     disabledTests = [
       "test_read_kuzu_graph_database" # kuzu
diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
index cd1dc05dec77..f674461d928c 100644
--- a/pkgs/development/python-modules/pomegranate/default.nix
+++ b/pkgs/development/python-modules/pomegranate/default.nix
@@ -72,11 +72,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
     # AssertionError: Arrays are not almost equal to 6 decimals
-    "--deselect=tests/distributions/test_normal_full.py::test_fit"
-    "--deselect=tests/distributions/test_normal_full.py::test_from_summaries"
-    "--deselect=tests/distributions/test_normal_full.py::test_serialization"
+    "=tests/distributions/test_normal_full.py::test_fit"
+    "=tests/distributions/test_normal_full.py::test_from_summaries"
+    "=tests/distributions/test_normal_full.py::test_serialization"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 011e65079083..1491768f3351 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -218,10 +218,14 @@ buildPythonPackage rec {
     "tests/test_notify_async.py"
   ];
 
-  pytestFlagsArray = [
-    "-o cache_dir=.cache"
-    "-m"
-    "'not refcount and not timing and not flakey'"
+  pytestFlags = [
+    "-ocache_dir=.cache"
+  ];
+
+  disabledTestMarks = [
+    "refcount"
+    "timing"
+    "flakey"
   ];
 
   postCheck = ''
diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
index e8fbd5dbafb3..9e986b4cae52 100644
--- a/pkgs/development/python-modules/py7zr/default.nix
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -65,7 +65,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   pythonImportsCheck = [
     "py7zr"
diff --git a/pkgs/development/python-modules/pyadjoint-ad/default.nix b/pkgs/development/python-modules/pyadjoint-ad/default.nix
index e7ac53ec386a..4a03962717ca 100644
--- a/pkgs/development/python-modules/pyadjoint-ad/default.nix
+++ b/pkgs/development/python-modules/pyadjoint-ad/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pytestFlagsArray = [
+  enabledTestPaths = [
     "tests/pyadjoint"
   ];
 
diff --git a/pkgs/development/python-modules/pydal/default.nix b/pkgs/development/python-modules/pydal/default.nix
index ff537e9733f3..ab696abe6d18 100644
--- a/pkgs/development/python-modules/pydal/default.nix
+++ b/pkgs/development/python-modules/pydal/default.nix
@@ -28,19 +28,22 @@ buildPythonPackage rec {
 
   checkInputs = lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ];
 
-  pytestFlagsArray = [
+  enabledTestPaths = [
     "tests/*.py"
+  ];
+
+  disabledTestPaths = [
     # these tests already seem to be broken on the upstream
-    "--deselect=tests/nosql.py::TestFields::testRun"
-    "--deselect=tests/nosql.py::TestSelect::testGroupByAndDistinct"
-    "--deselect=tests/nosql.py::TestExpressions::testOps"
-    "--deselect=tests/nosql.py::TestExpressions::testRun"
-    "--deselect=tests/nosql.py::TestImportExportUuidFields::testRun"
-    "--deselect=tests/nosql.py::TestConnection::testRun"
-    "--deselect=tests/restapi.py::TestRestAPI::test_search"
-    "--deselect=tests/validation.py::TestValidateAndInsert::testRun"
-    "--deselect=tests/validation.py::TestValidateUpdateInsert::testRun"
-    "--deselect=tests/validators.py::TestValidators::test_IS_IN_DB"
+    "tests/nosql.py::TestFields::testRun"
+    "tests/nosql.py::TestSelect::testGroupByAndDistinct"
+    "tests/nosql.py::TestExpressions::testOps"
+    "tests/nosql.py::TestExpressions::testRun"
+    "tests/nosql.py::TestImportExportUuidFields::testRun"
+    "tests/nosql.py::TestConnection::testRun"
+    "tests/restapi.py::TestRestAPI::test_search"
+    "tests/validation.py::TestValidateAndInsert::testRun"
+    "tests/validation.py::TestValidateUpdateInsert::testRun"
+    "tests/validators.py::TestValidators::test_IS_IN_DB"
   ];
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/development/python-modules/pygerber/default.nix b/pkgs/development/python-modules/pygerber/default.nix
index cd5c62f8dc9f..41484bbede36 100644
--- a/pkgs/development/python-modules/pygerber/default.nix
+++ b/pkgs/development/python-modules/pygerber/default.nix
@@ -92,7 +92,7 @@ buildPythonPackage rec {
     "test/gerberx3/test_language_server/tests.py"
   ];
 
-  pytestFlagsArray = [ "--override-ini required_plugins=''" ];
+  pytestFlags = [ "--override-ini=required_plugins=" ];
 
   pythonImportsCheck = [ "pygerber" ];
 
diff --git a/pkgs/development/python-modules/pyiceberg/default.nix b/pkgs/development/python-modules/pyiceberg/default.nix
index 01b4af3523ba..a3eb6161d332 100644
--- a/pkgs/development/python-modules/pyiceberg/default.nix
+++ b/pkgs/development/python-modules/pyiceberg/default.nix
@@ -184,10 +184,9 @@ buildPythonPackage rec {
     thrift
   ] ++ moto.optional-dependencies.server;
 
-  pytestFlagsArray = [
-    "-W"
+  pytestFlags = [
     # ResourceWarning: unclosed database in <sqlite3.Connection object at 0x7ffe7c6f4220>
-    "ignore::pytest.PytestUnraisableExceptionWarning"
+    "-Wignore::pytest.PytestUnraisableExceptionWarning"
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/pyicu/default.nix b/pkgs/development/python-modules/pyicu/default.nix
index ad34dce4dfe2..e419f43c7a00 100644
--- a/pkgs/development/python-modules/pyicu/default.nix
+++ b/pkgs/development/python-modules/pyicu/default.nix
@@ -38,11 +38,11 @@ buildPythonPackage rec {
     six
   ];
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # AssertionError: '$' != 'US Dollar'
-    "--deselect=test/test_NumberFormatter.py::TestCurrencyUnit::testGetName"
+    "test/test_NumberFormatter.py::TestCurrencyUnit::testGetName"
     # AssertionError: Lists differ: ['a', 'b', 'c', 'd'] != ['a', 'b', 'c', 'd', ...
-    "--deselect=test/test_UnicodeSet.py::TestUnicodeSet::testIterators"
+    "test/test_UnicodeSet.py::TestUnicodeSet::testIterators"
   ];
 
   pythonImportsCheck = [ "icu" ];
diff --git a/pkgs/development/python-modules/pylit/default.nix b/pkgs/development/python-modules/pylit/default.nix
index d4ad1872eb66..0e3a76b0d6c3 100644
--- a/pkgs/development/python-modules/pylit/default.nix
+++ b/pkgs/development/python-modules/pylit/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "test" ];
+  enabledTestPaths = [ "test" ];
 
   meta = {
     homepage = "https://codeberg.org/milde/pylit";
diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
index 453190901195..856d7b768efd 100644
--- a/pkgs/development/python-modules/pymanopt/default.nix
+++ b/pkgs/development/python-modules/pymanopt/default.nix
@@ -57,10 +57,10 @@ buildPythonPackage rec {
     torch
   ];
 
-  pytestFlagsArray = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
     # FloatingPointError: divide by zero encountered in det
-    "--deselect=tests/manifolds/test_positive_definite.py::TestMultiSpecialHermitianPositiveDefiniteManifold::test_retraction"
-    "--deselect=tests/manifolds/test_positive_definite.py::TestSingleSpecialHermitianPositiveDefiniteManifold::test_retraction"
+    "tests/manifolds/test_positive_definite.py::TestMultiSpecialHermitianPositiveDefiniteManifold::test_retraction"
+    "tests/manifolds/test_positive_definite.py::TestSingleSpecialHermitianPositiveDefiniteManifold::test_retraction"
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index a228353d9a1a..96d1e0ae6e65 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -120,11 +120,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pymatgen" ];
 
-  pytestFlagsArray = [
-    # We have not packaged moyopy yet.
-    "--deselect=tests/analysis/test_prototypes.py::test_get_protostructure_label_from_moyopy"
-  ];
-
   nativeCheckInputs = [
     addBinToPathHook
     pytestCheckHook
@@ -175,6 +170,9 @@ buildPythonPackage rec {
     ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # We have not packaged moyopy yet.
+    "tests/analysis/test_prototypes.py::test_get_protostructure_label_from_moyopy"
+
     # Crash when running the pmg command
     # Critical error: required built-in appearance SystemAppearance not found
     "tests/cli/test_pmg_plot.py"
diff --git a/pkgs/development/python-modules/pymoo/default.nix b/pkgs/development/python-modules/pymoo/default.nix
index 6f4d59689c50..c53f2a5c0b12 100644
--- a/pkgs/development/python-modules/pymoo/default.nix
+++ b/pkgs/development/python-modules/pymoo/default.nix
@@ -93,7 +93,7 @@ buildPythonPackage rec {
     numba
   ];
   # Select some lightweight tests
-  pytestFlagsArray = [ "-m 'not long'" ];
+  disabledTestMarks = [ "long" ];
   disabledTests =
     [
       # ModuleNotFoundError: No module named 'pymoo.cython.non_dominated_sorting'
diff --git a/pkgs/development/python-modules/pyogrio/default.nix b/pkgs/development/python-modules/pyogrio/default.nix
index 3ada3c1488eb..63ebc2584e05 100644
--- a/pkgs/development/python-modules/pyogrio/default.nix
+++ b/pkgs/development/python-modules/pyogrio/default.nix
@@ -55,9 +55,9 @@ buildPythonPackage rec {
     python setup.py build_ext --inplace
   '';
 
-  pytestFlagsArray = [
+  disabledTestMarks = [
     # disable tests which require network access
-    "-m 'not network'"
+    "network"
   ];
 
   pythonImportsCheck = [ "pyogrio" ];
diff --git a/pkgs/development/python-modules/pyopenweathermap/default.nix b/pkgs/development/python-modules/pyopenweathermap/default.nix
index d1ddbddf51ff..0671a9c1668d 100644
--- a/pkgs/development/python-modules/pyopenweathermap/default.nix
+++ b/pkgs/development/python-modules/pyopenweathermap/default.nix
@@ -36,9 +36,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [
-    "-m"
-    "'not network'"
+  disabledTestMarks = [
+    "network"
   ];
 
   pythonImportsCheck = [ "pyopenweathermap" ];
diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 84fc92953b59..ab9455342b99 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -75,10 +75,9 @@ buildPythonPackage rec {
     pytest-timeout
   ] ++ optional-dependencies.full;
 
-  pytestFlagsArray = [
+  disabledTestMarks = [
     # don't access the network
-    "-m"
-    "'not enable_socket'"
+    "enable_socket"
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/pypinyin/default.nix b/pkgs/development/python-modules/pypinyin/default.nix
index 8e6f60b1a680..c55584283947 100644
--- a/pkgs/development/python-modules/pypinyin/default.nix
+++ b/pkgs/development/python-modules/pypinyin/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     pytest-cov-stub
   ];
 
-  pytestFlagsArray = [ "tests" ];
+  enabledTestPaths = [ "tests" ];
 
   meta = with lib; {
     description = "Chinese Characters to Pinyin - 汉字转拼音";
diff --git a/pkgs/development/python-modules/pyppmd/default.nix b/pkgs/development/python-modules/pyppmd/default.nix
index 5cee2f5fde1c..ba57dd3faa0d 100644
--- a/pkgs/development/python-modules/pyppmd/default.nix
+++ b/pkgs/development/python-modules/pyppmd/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   pythonImportsCheck = [
     "pyppmd"
diff --git a/pkgs/development/python-modules/pyquery/default.nix b/pkgs/development/python-modules/pyquery/default.nix
index 23e9e5ea7c6b..cc905d0842b9 100644
--- a/pkgs/development/python-modules/pyquery/default.nix
+++ b/pkgs/development/python-modules/pyquery/default.nix
@@ -42,9 +42,9 @@ buildPythonPackage rec {
     }))
   ];
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # requires network
-    "--deselect=tests/test_pyquery.py::TestWebScrappingEncoding::test_get"
+    "tests/test_pyquery.py::TestWebScrappingEncoding::test_get"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/pyradiomics/default.nix b/pkgs/development/python-modules/pyradiomics/default.nix
index d52270f7d470..1126700a431d 100644
--- a/pkgs/development/python-modules/pyradiomics/default.nix
+++ b/pkgs/development/python-modules/pyradiomics/default.nix
@@ -55,11 +55,6 @@ buildPythonPackage rec {
     "lung1_shape2D-original_shape2D"
     "lung2_shape2D-original_shape2D"
   ];
-  # note the above elements of disabledTests are patterns, not exact tests,
-  # so simply setting `disabledTests` does not suffice:
-  pytestFlagsArray = [
-    "-k '${toString (lib.intersperse "and" (lib.forEach disabledTests (t: "not ${t}")))}'"
-  ];
 
   pythonImportsCheck = [ "radiomics" ];
 
diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 5818570a0030..d94587b6ac10 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -104,14 +104,14 @@ buildPythonPackage rec {
     "test_sacasscf_grad"
   ];
 
-  pytestFlagsArray = [
-    "--ignore=pyscf/pbc/tdscf"
-    "--ignore=pyscf/pbc/gw"
-    "--ignore-glob=*_slow.*py"
-    "--ignore-glob=*_kproxy_.*py"
-    "--ignore-glob=test_proxy.py"
-    "--ignore-glob=pyscf/nac/test/test_sacasscf.py"
-    "--ignore-glob=pyscf/grad/test/test_casscf.py"
+  disabledTestPaths = [
+    "pyscf/pbc/tdscf"
+    "pyscf/pbc/gw"
+    "*_slow.*py"
+    "*_kproxy_.*py"
+    "test_proxy.py"
+    "pyscf/nac/test/test_sacasscf.py"
+    "pyscf/grad/test/test_casscf.py"
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/pyshark/default.nix b/pkgs/development/python-modules/pyshark/default.nix
index 86f102627ad5..162f2a825eaf 100644
--- a/pkgs/development/python-modules/pyshark/default.nix
+++ b/pkgs/development/python-modules/pyshark/default.nix
@@ -75,7 +75,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyshark" ];
 
-  pytestFlagsArray = [ "../tests/" ];
+  enabledTestPaths = [ "../tests/" ];
 
   meta = with lib; {
     description = "Python wrapper for tshark, allowing Python packet parsing using Wireshark dissectors";
diff --git a/pkgs/development/python-modules/pystac-client/default.nix b/pkgs/development/python-modules/pystac-client/default.nix
index fe8cfca42d5e..828021182f6f 100644
--- a/pkgs/development/python-modules/pystac-client/default.nix
+++ b/pkgs/development/python-modules/pystac-client/default.nix
@@ -46,10 +46,13 @@ buildPythonPackage rec {
     requests-mock
   ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--benchmark-disable"
+  ];
+
+  disabledTestMarks = [
     # Tests accessing Internet
-    "-m 'not vcr'"
+    "vcr"
   ];
 
   pythonImportsCheck = [ "pystac_client" ];
diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index cab104073fd4..41a075b0229a 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -73,7 +73,7 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   pythonImportsCheck = [ "pytensor" ];
 
diff --git a/pkgs/development/python-modules/pytest-factoryboy/default.nix b/pkgs/development/python-modules/pytest-factoryboy/default.nix
index 5b10967a0b00..b7e394233346 100644
--- a/pkgs/development/python-modules/pytest-factoryboy/default.nix
+++ b/pkgs/development/python-modules/pytest-factoryboy/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pytestFlagsArray = [ "--ignore=docs" ];
+  disabledTestPaths = [ "docs" ];
 
   meta = with lib; {
     description = "Integration of factory_boy into the pytest runner";
diff --git a/pkgs/development/python-modules/pytest-flask/default.nix b/pkgs/development/python-modules/pytest-flask/default.nix
index cc0096db1fd7..19db1697a421 100644
--- a/pkgs/development/python-modules/pytest-flask/default.nix
+++ b/pkgs/development/python-modules/pytest-flask/default.nix
@@ -36,8 +36,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pytest_flask" ];
 
-  pytestFlagsArray = lib.optionals stdenv.hostPlatform.isDarwin [
-    "--ignore=tests/test_live_server.py"
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    "tests/test_live_server.py"
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/python-creole/default.nix b/pkgs/development/python-modules/python-creole/default.nix
index afc735192b4c..e800bb213597 100644
--- a/pkgs/development/python-modules/python-creole/default.nix
+++ b/pkgs/development/python-modules/python-creole/default.nix
@@ -79,15 +79,12 @@ buildPythonPackage rec {
     # rendering differencenes, likely docutils version mismatch
     "creole/tests/test_cross_compare_rest.py"
     "creole/tests/test_rest2html.py"
-  ];
-
-  pytestFlagsArray = [
     # fixture mismatch after docutils update
-    "--deselect=creole/rest_tools/clean_writer.py::creole.rest_tools.clean_writer.rest2html"
-    "--deselect=creole/tests/test_cross_compare_all.py::CrossCompareTests::test_link"
-    "--deselect=creole/tests/test_cross_compare_all.py::CrossCompareTests::test_link_with_at_sign"
-    "--deselect=creole/tests/test_cross_compare_all.py::CrossCompareTests::test_link_with_unknown_protocol"
-    "--deselect=creole/tests/test_cross_compare_all.py::CrossCompareTests::test_link_without_title"
+    "creole/rest_tools/clean_writer.py::creole.rest_tools.clean_writer.rest2html"
+    "creole/tests/test_cross_compare_all.py::CrossCompareTests::test_link"
+    "creole/tests/test_cross_compare_all.py::CrossCompareTests::test_link_with_at_sign"
+    "creole/tests/test_cross_compare_all.py::CrossCompareTests::test_link_with_unknown_protocol"
+    "creole/tests/test_cross_compare_all.py::CrossCompareTests::test_link_without_title"
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/python-efl/default.nix b/pkgs/development/python-modules/python-efl/default.nix
index d227d8ac5f8a..587e92193b9a 100644
--- a/pkgs/development/python-modules/python-efl/default.nix
+++ b/pkgs/development/python-modules/python-efl/default.nix
@@ -66,7 +66,7 @@ buildPythonPackage rec {
       --replace-fail ".assert_(" ".assertTrue("
   '';
 
-  pytestFlagsArray = [ "tests/" ];
+  enabledTestPaths = [ "tests/" ];
 
   disabledTestPaths = [
     "tests/dbus/test_01_basics.py" # needs dbus daemon
diff --git a/pkgs/development/python-modules/python-olm/default.nix b/pkgs/development/python-modules/python-olm/default.nix
index c97468f35778..5bd175b945bb 100644
--- a/pkgs/development/python-modules/python-olm/default.nix
+++ b/pkgs/development/python-modules/python-olm/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   meta = {
     inherit (olm.meta) license maintainers;
diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
index b870d3bf6fb2..419721084de1 100644
--- a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
+++ b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
@@ -47,14 +47,18 @@ buildPythonPackage rec {
     torchvision
   ];
 
-  pytestFlagsArray = [
-    # Requires CUDA access which is not possible in the nix environment.
-    "-m 'not gpu and not mpi'"
+  pytestFlags = [
     "-Wignore::DeprecationWarning"
   ];
 
   pythonImportsCheck = [ "pytorch_pfn_extras" ];
 
+  disabledTestMarks = [
+    # Requires CUDA access which is not possible in the nix environment.
+    "gpu"
+    "mpi"
+  ];
+
   disabledTests =
     [
       # AssertionError: assert 4 == 0
diff --git a/pkgs/development/python-modules/pyzmq/default.nix b/pkgs/development/python-modules/pyzmq/default.nix
index 591b0df0ca2e..3ad90d0ff67e 100644
--- a/pkgs/development/python-modules/pyzmq/default.nix
+++ b/pkgs/development/python-modules/pyzmq/default.nix
@@ -63,9 +63,8 @@ buildPythonPackage rec {
     rm -r zmq
   '';
 
-  pytestFlagsArray = [
-    "-m"
-    "'not flaky'"
+  disabledTestMarks = [
+    "flaky"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/qcodes/default.nix b/pkgs/development/python-modules/qcodes/default.nix
index 5745474b037e..451a7f43bb45 100644
--- a/pkgs/development/python-modules/qcodes/default.nix
+++ b/pkgs/development/python-modules/qcodes/default.nix
@@ -155,11 +155,10 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "-v"
-    # Follow upstream with settings
-    "-m 'not serial'"
     "--hypothesis-profile ci"
+    # Follow upstream with settings
     "--durations=20"
   ];
 
@@ -170,6 +169,10 @@ buildPythonPackage rec {
     "tests/dataset/test_dataset_basic.py"
   ];
 
+  disabledTestMarks = [
+    "serial"
+  ];
+
   disabledTests = [
     # Tests are time-sensitive and power-consuming
     # Those tests fails repeatably and are flaky
diff --git a/pkgs/development/python-modules/qiskit-machine-learning/default.nix b/pkgs/development/python-modules/qiskit-machine-learning/default.nix
index 7729729999c8..4a872f34f554 100644
--- a/pkgs/development/python-modules/qiskit-machine-learning/default.nix
+++ b/pkgs/development/python-modules/qiskit-machine-learning/default.nix
@@ -58,11 +58,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "qiskit_machine_learning" ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--durations=10"
     "--showlocals"
     "-vv"
-    "--ignore=test/connectors/test_torch_connector.py" # TODO: fix, get multithreading errors with python3.9, segfaults
+  ];
+  disabledTestPaths = [
+    "test/connectors/test_torch_connector.py" # TODO: fix, get multithreading errors with python3.9, segfaults
   ];
   disabledTests = [
     # Slow tests >10 s
diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
index 9ed522c5a898..95345382c06f 100644
--- a/pkgs/development/python-modules/rasterio/default.nix
+++ b/pkgs/development/python-modules/rasterio/default.nix
@@ -84,7 +84,7 @@ buildPythonPackage rec {
     rm -r rasterio # prevent importing local rasterio
   '';
 
-  pytestFlagsArray = [ "-m 'not network'" ];
+  disabledTestMarks = [ "network" ];
 
   disabledTests = [
     # flaky
diff --git a/pkgs/development/python-modules/ratelimit/default.nix b/pkgs/development/python-modules/ratelimit/default.nix
index d754357081c9..86721efb55d2 100644
--- a/pkgs/development/python-modules/ratelimit/default.nix
+++ b/pkgs/development/python-modules/ratelimit/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     pytest-cov-stub
   ];
 
-  pytestFlagsArray = [ "tests" ];
+  enabledTestPaths = [ "tests" ];
 
   pythonImportsCheck = [ "ratelimit" ];
 
diff --git a/pkgs/development/python-modules/rdflib/default.nix b/pkgs/development/python-modules/rdflib/default.nix
index abbd2eb4f5b4..677ccbf01aa3 100644
--- a/pkgs/development/python-modules/rdflib/default.nix
+++ b/pkgs/development/python-modules/rdflib/default.nix
@@ -62,10 +62,10 @@ buildPythonPackage rec {
     ++ optional-dependencies.networkx
     ++ optional-dependencies.html;
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # requires network access
-    "--deselect=rdflib/__init__.py::rdflib"
-    "--deselect=test/jsonld/test_onedotone.py::test_suite"
+    "rdflib/__init__.py::rdflib"
+    "test/jsonld/test_onedotone.py::test_suite"
   ];
 
   disabledTests =
diff --git a/pkgs/development/python-modules/reproject/default.nix b/pkgs/development/python-modules/reproject/default.nix
index fb547247ba8a..f23345aec78c 100644
--- a/pkgs/development/python-modules/reproject/default.nix
+++ b/pkgs/development/python-modules/reproject/default.nix
@@ -58,14 +58,20 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [
-    "build/lib*"
+  pytestFlags = [
     # Avoid failure due to user warning: Distutils was imported before Setuptools
-    "-p no:warnings"
-    # Uses network
-    "--ignore build/lib*/reproject/interpolation/"
+    "-pno:warnings"
     # prevent "'filterwarnings' not found in `markers` configuration option" error
-    "-o 'markers=filterwarnings'"
+    "-omarkers=filterwarnings"
+  ];
+
+  enabledTestPaths = [
+    "build/lib*"
+  ];
+
+  disabledTestPaths = [
+    # Uses network
+    "build/lib*/reproject/interpolation/"
   ];
 
   pythonImportsCheck = [ "reproject" ];
diff --git a/pkgs/development/python-modules/returns/default.nix b/pkgs/development/python-modules/returns/default.nix
index 5745751eacde..72002044cf0b 100644
--- a/pkgs/development/python-modules/returns/default.nix
+++ b/pkgs/development/python-modules/returns/default.nix
@@ -58,7 +58,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "returns" ];
 
-  pytestFlagsArray = [ "--ignore=typesafety" ];
+  disabledTestPaths = [ "typesafety" ];
 
   meta = with lib; {
     description = "Make your functions return something meaningful, typed, and safe!";
diff --git a/pkgs/development/python-modules/schemainspect/default.nix b/pkgs/development/python-modules/schemainspect/default.nix
index 36095d9bf981..7a3c322168f0 100644
--- a/pkgs/development/python-modules/schemainspect/default.nix
+++ b/pkgs/development/python-modules/schemainspect/default.nix
@@ -92,11 +92,15 @@ buildPythonPackage {
     "test_weird_names"
   ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "-x"
     "-svv"
+  ];
+
+  enabledTestPaths = [
     "tests"
   ];
+
   pythonImportsCheck = [ "schemainspect" ];
 
   postUnpack = ''
diff --git a/pkgs/development/python-modules/scikit-build-core/default.nix b/pkgs/development/python-modules/scikit-build-core/default.nix
index 77ac79ec10dc..ae5ea766f49e 100644
--- a/pkgs/development/python-modules/scikit-build-core/default.nix
+++ b/pkgs/development/python-modules/scikit-build-core/default.nix
@@ -77,7 +77,10 @@ buildPythonPackage rec {
   # cmake is only used for tests
   dontUseCmakeConfigure = true;
 
-  pytestFlagsArray = [ "-m 'not isolated and not network'" ];
+  disabledTestMarks = [
+    "isolated"
+    "network"
+  ];
 
   disabledTestPaths = [
     # store permissions issue in Nix:
diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
index d5439693c4fc..a9e13e52cbfe 100644
--- a/pkgs/development/python-modules/scikit-image/default.nix
+++ b/pkgs/development/python-modules/scikit-image/default.nix
@@ -104,37 +104,35 @@ let
       rm -r skimage
     '';
 
-    disabledTestPaths = [
-      # Requires network access (actually some data is loaded via `skimage._shared.testing.fetch` in the global scope, which calls `pytest.skip` when a network is unaccessible, leading to a pytest collection error).
-      "${installedPackageRoot}/skimage/filters/rank/tests/test_rank.py"
+    pytestFlagsArray = [
+      "${installedPackageRoot}"
+      "--pyargs"
+      "skimage"
     ];
-    pytestFlagsArray =
+
+    disabledTestPaths =
       [
-        "${installedPackageRoot}"
-        "--pyargs"
-        "skimage"
+        # Requires network access (actually some data is loaded via `skimage._shared.testing.fetch` in the global scope, which calls `pytest.skip` when a network is unaccessible, leading to a pytest collection error).
+        "${installedPackageRoot}/skimage/filters/rank/tests/test_rank.py"
+
+        # These tests require network access
+        "skimage/data/test_data.py::test_skin"
+        "skimage/data/tests/test_data.py::test_skin"
+        "skimage/io/tests/test_io.py::test_imread_http_url"
+        "skimage/restoration/tests/test_rolling_ball.py::test_ndim"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # Matplotlib tests are broken inside darwin sandbox
+        "skimage/feature/tests/test_util.py::test_plot_matches"
+        "skimage/filters/tests/test_thresholding.py::TestSimpleImage::test_try_all_threshold"
+        "skimage/io/tests/test_mpl_imshow.py::"
+        # See https://github.com/scikit-image/scikit-image/issues/7061 and https://github.com/scikit-image/scikit-image/issues/7104
+        "skimage/measure/tests/test_fit.py"
       ]
-      ++ builtins.map (testid: "--deselect=" + testid) (
-        [
-          # These tests require network access
-          "skimage/data/test_data.py::test_skin"
-          "skimage/data/tests/test_data.py::test_skin"
-          "skimage/io/tests/test_io.py::test_imread_http_url"
-          "skimage/restoration/tests/test_rolling_ball.py::test_ndim"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [
-          # Matplotlib tests are broken inside darwin sandbox
-          "skimage/feature/tests/test_util.py::test_plot_matches"
-          "skimage/filters/tests/test_thresholding.py::TestSimpleImage::test_try_all_threshold"
-          "skimage/io/tests/test_mpl_imshow.py::"
-          # See https://github.com/scikit-image/scikit-image/issues/7061 and https://github.com/scikit-image/scikit-image/issues/7104
-          "skimage/measure/tests/test_fit.py"
-        ]
-        ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-          # https://github.com/scikit-image/scikit-image/issues/7104
-          "skimage/measure/tests/test_moments.py"
-        ]
-      );
+      ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+        # https://github.com/scikit-image/scikit-image/issues/7104
+        "skimage/measure/tests/test_moments.py"
+      ];
 
     # Check cythonized modules
     pythonImportsCheck = [
diff --git a/pkgs/development/python-modules/scipp/default.nix b/pkgs/development/python-modules/scipp/default.nix
index 1a8d5c800759..3d188c8aa78a 100644
--- a/pkgs/development/python-modules/scipp/default.nix
+++ b/pkgs/development/python-modules/scipp/default.nix
@@ -90,7 +90,7 @@ buildPythonPackage rec {
     h5py
     hypothesis
   ];
-  pytestFlagsArray = [
+  pytestFlags = [
     # See https://github.com/scipp/scipp/issues/3721
     "--hypothesis-profile=ci"
   ];
diff --git a/pkgs/development/python-modules/setuptools-git-versioning/default.nix b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
index fb69ff6313f8..79f8f4debb1a 100644
--- a/pkgs/development/python-modules/setuptools-git-versioning/default.nix
+++ b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
@@ -52,8 +52,7 @@ buildPythonPackage rec {
   '';
 
   # limit tests because the full suite takes several minutes to run
-  pytestFlagsArray = [
-    "-m"
+  enabledTestMarks = [
     "important"
   ];
 
diff --git a/pkgs/development/python-modules/simple-parsing/default.nix b/pkgs/development/python-modules/simple-parsing/default.nix
index 8943716ef4b6..c82f5434b786 100644
--- a/pkgs/development/python-modules/simple-parsing/default.nix
+++ b/pkgs/development/python-modules/simple-parsing/default.nix
@@ -66,7 +66,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "--benchmark-disable" ];
+  pytestFlags = [ "--benchmark-disable" ];
 
   disabledTests = [
     # AssertionError
diff --git a/pkgs/development/python-modules/simpy/default.nix b/pkgs/development/python-modules/simpy/default.nix
index 949d6b43cbfe..c85eb0c4ad81 100644
--- a/pkgs/development/python-modules/simpy/default.nix
+++ b/pkgs/development/python-modules/simpy/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlags = [
+  enabledTestPaths = [
     "tests"
   ];
 
diff --git a/pkgs/development/python-modules/six/default.nix b/pkgs/development/python-modules/six/default.nix
index 93ff330ef7a7..340118a3216a 100644
--- a/pkgs/development/python-modules/six/default.nix
+++ b/pkgs/development/python-modules/six/default.nix
@@ -23,14 +23,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pytestFlagsArray =
-    if isPyPy then
-      [
-        # uses ctypes to find native library
-        "--deselect=test_six.py::test_move_items"
-      ]
-    else
-      null;
+  disabledTestPaths = lib.optionals isPyPy [
+    # uses ctypes to find native library
+    "test_six.py::test_move_items"
+  ];
 
   pythonImportsCheck = [ "six" ];
 
diff --git a/pkgs/development/python-modules/slicedimage/default.nix b/pkgs/development/python-modules/slicedimage/default.nix
index 21613b56bde0..6d0901f0f875 100644
--- a/pkgs/development/python-modules/slicedimage/default.nix
+++ b/pkgs/development/python-modules/slicedimage/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   # Ignore tests which require setup, check again if disabledTestFiles can be used
-  pytestFlagsArray = [ "--ignore tests/io_" ];
+  disabledTestPaths = [ "tests/io_" ];
 
   pythonImportsCheck = [ "slicedimage" ];
 
diff --git a/pkgs/development/python-modules/smbus-cffi/default.nix b/pkgs/development/python-modules/smbus-cffi/default.nix
index 7d76327862c9..9b1b97158a49 100644
--- a/pkgs/development/python-modules/smbus-cffi/default.nix
+++ b/pkgs/development/python-modules/smbus-cffi/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
   '';
 
   # requires hardware access
-  pytestFlagsArray = [ "--ignore=test/test_smbus_integration.py" ];
+  disabledTestPaths = [ "test/test_smbus_integration.py" ];
 
   nativeCheckInputs = [
     py
diff --git a/pkgs/development/python-modules/softlayer/default.nix b/pkgs/development/python-modules/softlayer/default.nix
index 1d188cd39cde..a05d3f4b73af 100644
--- a/pkgs/development/python-modules/softlayer/default.nix
+++ b/pkgs/development/python-modules/softlayer/default.nix
@@ -72,12 +72,10 @@ buildPythonPackage rec {
     export HOME=$(mktemp -d)
   '';
 
-  pytestFlagsArray = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTestPaths = [
     # SoftLayer.exceptions.TransportError: TransportError(0): ('Connection aborted.', ConnectionResetError(54, 'Connection reset by peer'))
-    "--deselect=tests/CLI/modules/hardware/hardware_basic_tests.py::HardwareCLITests"
-  ];
+    "tests/CLI/modules/hardware/hardware_basic_tests.py::HardwareCLITests"
 
-  disabledTestPaths = [
     # Test fails with ConnectionError trying to connect to api.softlayer.com
     "tests/transports/soap_tests.py.unstable"
   ];
diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 47ca112287ca..8c76a932c8bd 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -106,7 +106,7 @@ buildPythonPackage rec {
     cd $out
   '';
 
-  pytestFlagsArray = [ "-m 'slow'" ];
+  disabledTestMarks = [ "slow" ];
 
   disabledTests = [
     # touches network
diff --git a/pkgs/development/python-modules/sqlbag/default.nix b/pkgs/development/python-modules/sqlbag/default.nix
index 4667a7957df1..f3cf77bbb993 100644
--- a/pkgs/development/python-modules/sqlbag/default.nix
+++ b/pkgs/development/python-modules/sqlbag/default.nix
@@ -58,6 +58,11 @@ buildPythonPackage {
   preCheck = ''
     export PGUSER="nixbld";
   '';
+
+  enabledTestPaths = [
+    "tests"
+  ];
+
   disabledTests = [
     # These all fail with "List argument must consist only of tuples or dictionaries":
     # Related issue: https://github.com/djrobstep/sqlbag/issues/14
@@ -70,10 +75,9 @@ buildPythonPackage {
     "test_transaction_separation"
   ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "-x"
     "-svv"
-    "tests"
   ];
 
   pythonImportsCheck = [ "sqlbag" ];
diff --git a/pkgs/development/python-modules/starkbank-ecdsa/default.nix b/pkgs/development/python-modules/starkbank-ecdsa/default.nix
index cb8d939006e2..fc8e079b1674 100644
--- a/pkgs/development/python-modules/starkbank-ecdsa/default.nix
+++ b/pkgs/development/python-modules/starkbank-ecdsa/default.nix
@@ -26,11 +26,14 @@ buildPythonPackage rec {
     cd tests
   '';
 
-  pytestFlagsArray = [
-    "-v"
+  enabledTestPaths = [
     "*.py"
   ];
 
+  pytestFlags = [
+    "-v"
+  ];
+
   pythonImportsCheck = [ "ellipticcurve" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/swh-model/default.nix b/pkgs/development/python-modules/swh-model/default.nix
index 31e0cba03ac2..ffbeb1a0f98b 100644
--- a/pkgs/development/python-modules/swh-model/default.nix
+++ b/pkgs/development/python-modules/swh-model/default.nix
@@ -68,11 +68,11 @@ buildPythonPackage rec {
     types-deprecated
   ];
 
-  pytestFlagsArray = lib.optionals (stdenv.hostPlatform.isDarwin) [
+  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin) [
     # OSError: [Errno 92] Illegal byte sequence
-    "--deselect swh/model/tests/test_cli.py::TestIdentify::test_exclude"
-    "--deselect swh/model/tests/test_from_disk.py::DirectoryToObjects::test_exclude"
-    "--deselect swh/model/tests/test_from_disk.py::DirectoryToObjects::test_exclude_trailing"
+    "swh/model/tests/test_cli.py::TestIdentify::test_exclude"
+    "swh/model/tests/test_from_disk.py::DirectoryToObjects::test_exclude"
+    "swh/model/tests/test_from_disk.py::DirectoryToObjects::test_exclude_trailing"
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/tbats/default.nix b/pkgs/development/python-modules/tbats/default.nix
index 1f0545b49caf..c2b2efff6261 100644
--- a/pkgs/development/python-modules/tbats/default.nix
+++ b/pkgs/development/python-modules/tbats/default.nix
@@ -32,15 +32,17 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
-  pytestFlagsArray = [
+
+  enabledTestPaths = [
     # test_R folder is just for comparison of results with R lib
     # we need only test folder
     "test/"
+  ];
 
-    # several tests has same name, so we use --deselect instead of disableTests
-
+  # several tests has same name, so we use --deselect instead of disableTests
+  dilsabledTestPaths = [
     # Test execution is too long > 15 min
-    "--deselect=test/tbats/TBATS_test.py::TestTBATS::test_fit_predict_trigonometric_seasonal"
+    "test/tbats/TBATS_test.py::TestTBATS::test_fit_predict_trigonometric_seasonal"
   ];
 
   pythonImportsCheck = [ "tbats" ];
diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
index f150bbd74e32..b20c1c0c74f6 100644
--- a/pkgs/development/python-modules/tensorflow-datasets/default.nix
+++ b/pkgs/development/python-modules/tensorflow-datasets/default.nix
@@ -139,12 +139,6 @@ buildPythonPackage rec {
     zarr
   ];
 
-  pytestFlagsArray = [
-    # AttributeError: 'NoneType' object has no attribute 'Table'
-    "--deselect=tensorflow_datasets/core/file_adapters_test.py::test_read_write"
-    "--deselect=tensorflow_datasets/text/c4_wsrs/c4_wsrs_test.py::C4WSRSTest"
-  ];
-
   disabledTests = [
     # Since updating apache-beam to 2.65.0
     # RuntimeError: Unable to pickle fn CallableWrapperDoFn...: maximum recursion depth exceeded
@@ -209,6 +203,10 @@ buildPythonPackage rec {
     # Require `gcld3` and `nltk.punkt` which are not packaged in `nixpkgs`.
     "tensorflow_datasets/text/c4_test.py"
     "tensorflow_datasets/text/c4_utils_test.py"
+
+    # AttributeError: 'NoneType' object has no attribute 'Table'
+    "tensorflow_datasets/core/file_adapters_test.py::test_read_write"
+    "tensorflow_datasets/text/c4_wsrs/c4_wsrs_test.py::C4WSRSTest"
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/torcheval/default.nix b/pkgs/development/python-modules/torcheval/default.nix
index 771d58b498f9..ad5746bdbf35 100644
--- a/pkgs/development/python-modules/torcheval/default.nix
+++ b/pkgs/development/python-modules/torcheval/default.nix
@@ -72,45 +72,50 @@ buildPythonPackage {
     torchvision
   ];
 
-  pytestFlagsArray =
-    [
-      "-v"
-      "tests/"
+  pytestFlags = [
+    "-v"
+  ];
 
+  enabledTestPaths = [
+    "tests/"
+  ];
+
+  disabledTestPaths =
+    [
       # -- tests/metrics/audio/test_fad.py --
       # Touch filesystem and require network access.
       # torchaudio.utils.download_asset("models/vggish.pt") -> PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
-      "--deselect=tests/metrics/audio/test_fad.py::TestFAD::test_vggish_fad"
-      "--deselect=tests/metrics/audio/test_fad.py::TestFAD::test_vggish_fad_merge"
+      "tests/metrics/audio/test_fad.py::TestFAD::test_vggish_fad"
+      "tests/metrics/audio/test_fad.py::TestFAD::test_vggish_fad_merge"
 
       # -- tests/metrics/image/test_fid.py --
       # Touch filesystem and require network access.
       # models.inception_v3(weights=weights) -> PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
-      "--deselect=tests/metrics/image/test_fid.py::TestFrechetInceptionDistance::test_fid_invalid_input"
-      "--deselect=tests/metrics/image/test_fid.py::TestFrechetInceptionDistance::test_fid_random_data_custom_model"
-      "--deselect=tests/metrics/image/test_fid.py::TestFrechetInceptionDistance::test_fid_random_data_default_model"
-      "--deselect=tests/metrics/image/test_fid.py::TestFrechetInceptionDistance::test_fid_with_dissimilar_inputs"
-      "--deselect=tests/metrics/image/test_fid.py::TestFrechetInceptionDistance::test_fid_with_similar_inputs"
+      "tests/metrics/image/test_fid.py::TestFrechetInceptionDistance::test_fid_invalid_input"
+      "tests/metrics/image/test_fid.py::TestFrechetInceptionDistance::test_fid_random_data_custom_model"
+      "tests/metrics/image/test_fid.py::TestFrechetInceptionDistance::test_fid_random_data_default_model"
+      "tests/metrics/image/test_fid.py::TestFrechetInceptionDistance::test_fid_with_dissimilar_inputs"
+      "tests/metrics/image/test_fid.py::TestFrechetInceptionDistance::test_fid_with_similar_inputs"
 
       # -- tests/metrics/functional/text/test_perplexity.py --
       # AssertionError: Scalars are not close!
       # Expected 3.537154912949 but got 3.53715443611145
-      "--deselect=tests/metrics/functional/text/test_perplexity.py::Perplexity::test_perplexity_with_ignore_index"
+      "tests/metrics/functional/text/test_perplexity.py::Perplexity::test_perplexity_with_ignore_index"
 
       # -- tests/metrics/image/test_psnr.py --
       # AssertionError: Scalars are not close!
       # Expected 7.781850814819336 but got 7.781772613525391
-      "--deselect=tests/metrics/image/test_psnr.py::TestPeakSignalNoiseRatio::test_psnr_with_random_data"
+      "tests/metrics/image/test_psnr.py::TestPeakSignalNoiseRatio::test_psnr_with_random_data"
 
       # -- tests/metrics/regression/test_mean_squared_error.py --
       # AssertionError: Scalars are not close!
       # Expected -640.4547729492188 but got -640.4707641601562
-      "--deselect=tests/metrics/regression/test_mean_squared_error.py::TestMeanSquaredError::test_mean_squared_error_class_update_input_shape_different"
+      "tests/metrics/regression/test_mean_squared_error.py::TestMeanSquaredError::test_mean_squared_error_class_update_input_shape_different"
 
       # -- tests/metrics/window/test_mean_squared_error.py --
       # AssertionError: Scalars are not close!
       # Expected 0.0009198983898386359 but got 0.0009198188781738281
-      "--deselect=tests/metrics/window/test_mean_squared_error.py::TestMeanSquaredError::test_mean_squared_error_class_update_input_shape_different"
+      "tests/metrics/window/test_mean_squared_error.py::TestMeanSquaredError::test_mean_squared_error_class_update_input_shape_different"
     ]
 
     # These tests error on darwin platforms.
@@ -122,16 +127,16 @@ buildPythonPackage {
     # Expected TensorOptions(dtype=float, device=cpu, ...), got TensorOptions(dtype=float, device=mps:0, ...)
     ++ lib.optional stdenv.hostPlatform.isDarwin [
       # -- tests/metrics/test_synclib.py --
-      "--deselect=tests/metrics/test_synclib.py::SynclibTest::test_complex_mixed_state_sync"
-      "--deselect=tests/metrics/test_synclib.py::SynclibTest::test_complex_mixed_state_sync"
-      "--deselect=tests/metrics/test_synclib.py::SynclibTest::test_empty_tensor_list_sync_state"
-      "--deselect=tests/metrics/test_synclib.py::SynclibTest::test_sync_dtype_and_shape"
-      "--deselect=tests/metrics/test_synclib.py::SynclibTest::test_tensor_list_sync_states"
-      "--deselect=tests/metrics/test_synclib.py::SynclibTest::test_tensor_dict_sync_states"
-      "--deselect=tests/metrics/test_synclib.py::SynclibTest::test_tensor_sync_states"
+      "tests/metrics/test_synclib.py::SynclibTest::test_complex_mixed_state_sync"
+      "tests/metrics/test_synclib.py::SynclibTest::test_complex_mixed_state_sync"
+      "tests/metrics/test_synclib.py::SynclibTest::test_empty_tensor_list_sync_state"
+      "tests/metrics/test_synclib.py::SynclibTest::test_sync_dtype_and_shape"
+      "tests/metrics/test_synclib.py::SynclibTest::test_tensor_list_sync_states"
+      "tests/metrics/test_synclib.py::SynclibTest::test_tensor_dict_sync_states"
+      "tests/metrics/test_synclib.py::SynclibTest::test_tensor_sync_states"
       # -- tests/metrics/test_toolkit.py --
-      "--deselect=tests/metrics/test_toolkit.py::MetricToolkitTest::test_metric_sync"
-      "--deselect=tests/metrics/test_toolkit.py::MetricCollectionToolkitTest::test_metric_collection_sync"
+      "tests/metrics/test_toolkit.py::MetricToolkitTest::test_metric_sync"
+      "tests/metrics/test_toolkit.py::MetricCollectionToolkitTest::test_metric_collection_sync"
     ];
 
   meta = {
diff --git a/pkgs/development/python-modules/trino-python-client/default.nix b/pkgs/development/python-modules/trino-python-client/default.nix
index af118a7a7dc4..47ce54ff9406 100644
--- a/pkgs/development/python-modules/trino-python-client/default.nix
+++ b/pkgs/development/python-modules/trino-python-client/default.nix
@@ -58,7 +58,7 @@ buildPythonPackage rec {
     "tests/integration/test_sqlalchemy_integration.py"
   ];
 
-  pytestFlagsArray = [ "-k 'not auth'" ];
+  disabledTestMarks = [ "auth" ];
 
   meta = with lib; {
     changelog = "https://github.com/trinodb/trino-python-client/blob/${version}/CHANGES.md";
diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
index 888124f28ecb..d46a4956ad12 100644
--- a/pkgs/development/python-modules/txtai/default.nix
+++ b/pkgs/development/python-modules/txtai/default.nix
@@ -290,23 +290,26 @@ buildPythonPackage {
     ++ optional-dependencies.api
     ++ optional-dependencies.similarity;
 
+  enabledTestPaths = [
+    "test/python/test*.py"
+  ];
+
   # The deselected paths depend on the huggingface hub and should be run as a passthru test
   # disabledTestPaths won't work as the problem is with the classes containing the tests
   # (in other words, it fails on __init__)
-  pytestFlagsArray = [
-    "test/python/test*.py"
-    "--deselect=test/python/testagent.py"
-    "--deselect=test/python/testcloud.py"
-    "--deselect=test/python/testconsole.py"
-    "--deselect=test/python/testembeddings.py"
-    "--deselect=test/python/testgraph.py"
-    "--deselect=test/python/testapi/testapiembeddings.py"
-    "--deselect=test/python/testapi/testapipipelines.py"
-    "--deselect=test/python/testapi/testapiworkflow.py"
-    "--deselect=test/python/testdatabase/testclient.py"
-    "--deselect=test/python/testdatabase/testduckdb.py"
-    "--deselect=test/python/testdatabase/testencoder.py"
-    "--deselect=test/python/testworkflow.py"
+  disabledTestPaths = [
+    "test/python/testagent.py"
+    "test/python/testcloud.py"
+    "test/python/testconsole.py"
+    "test/python/testembeddings.py"
+    "test/python/testgraph.py"
+    "test/python/testapi/testapiembeddings.py"
+    "test/python/testapi/testapipipelines.py"
+    "test/python/testapi/testapiworkflow.py"
+    "test/python/testdatabase/testclient.py"
+    "test/python/testdatabase/testduckdb.py"
+    "test/python/testdatabase/testencoder.py"
+    "test/python/testworkflow.py"
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/typogrify/default.nix b/pkgs/development/python-modules/typogrify/default.nix
index 333814717e69..3a73f82e2059 100644
--- a/pkgs/development/python-modules/typogrify/default.nix
+++ b/pkgs/development/python-modules/typogrify/default.nix
@@ -26,8 +26,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "typogrify.filters" ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--doctest-modules"
+  ];
+
+  enabledTestPaths = [
     "typogrify/filters.py"
     "typogrify/packages/titlecase/tests.py"
   ];
diff --git a/pkgs/development/python-modules/unstructured-client/default.nix b/pkgs/development/python-modules/unstructured-client/default.nix
index 666e1b0a55ac..b3c58f576e57 100644
--- a/pkgs/development/python-modules/unstructured-client/default.nix
+++ b/pkgs/development/python-modules/unstructured-client/default.nix
@@ -62,10 +62,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [
-    # see test-unit in Makefile
+  # see test-unit in Makefile
+  enabledTestPaths = [
     "_test_unstructured_client"
-    "-k"
+  ];
+  enabledTests = [
     "unit"
   ];
 
diff --git a/pkgs/development/python-modules/urwid/default.nix b/pkgs/development/python-modules/urwid/default.nix
index bde14cb87407..de9284e6134f 100644
--- a/pkgs/development/python-modules/urwid/default.nix
+++ b/pkgs/development/python-modules/urwid/default.nix
@@ -66,7 +66,7 @@ buildPythonPackage rec {
 
   env.LC_ALL = "en_US.UTF8";
 
-  pytestFlagsArray = [ "tests" ];
+  enabledTestPaths = [ "tests" ];
 
   disabledTests = [
     # Flaky tests
diff --git a/pkgs/development/python-modules/uuid6/default.nix b/pkgs/development/python-modules/uuid6/default.nix
index 709f7156e645..256816442b56 100644
--- a/pkgs/development/python-modules/uuid6/default.nix
+++ b/pkgs/development/python-modules/uuid6/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [
+  enabledTestPaths = [
     "test/"
   ];
 
diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index 4814c6bbcd34..7a4d37b34227 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -67,34 +67,31 @@ buildPythonPackage rec {
     psutil
   ];
 
-  pytestFlagsArray =
+  disabledTestPaths =
     [
+      # ignore code linting tests
+      "tests/test_sourcecode.py"
       # Tries to run "env", but fails to find it, even with coreutils provided
-      "--deselect=tests/test_process.py::Test_UV_Process::test_process_env_2"
-      "--deselect=tests/test_process.py::Test_AIO_Process::test_process_env_2"
+      "tests/test_process.py::Test_UV_Process::test_process_env_2"
+      "tests/test_process.py::Test_AIO_Process::test_process_env_2"
       # AssertionError: b'' != b'out\n'
-      "--deselect=tests/test_process.py::Test_UV_Process::test_process_streams_redirect"
-      "--deselect=tests/test_process.py::Test_AIO_Process::test_process_streams_redirect"
+      "tests/test_process.py::Test_UV_Process::test_process_streams_redirect"
+      "tests/test_process.py::Test_AIO_Process::test_process_streams_redirect"
       # Depends on performance of builder
-      "--deselect=tests/test_base.py::TestBaseUV.test_call_at"
+      "tests/test_base.py::TestBaseUV.test_call_at"
       # Pointless and flaky (at least on darwin, depending on the sandbox perhaps)
-      "--deselect=tests/test_dns.py"
+      "tests/test_dns.py"
     ]
     ++ lib.optionals (pythonOlder "3.11") [
-      "--deselect=tests/test_tcp.py::Test_UV_TCPSSL::test_create_connection_ssl_failed_certificat"
+      "tests/test_tcp.py::Test_UV_TCPSSL::test_create_connection_ssl_failed_certificat"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
       # Segmentation fault
-      "--deselect=tests/test_fs_event.py::Test_UV_FS_EVENT_RENAME::test_fs_event_rename"
+      "tests/test_fs_event.py::Test_UV_FS_EVENT_RENAME::test_fs_event_rename"
       # Broken: https://github.com/NixOS/nixpkgs/issues/160904
-      "--deselect=tests/test_context.py::Test_UV_Context::test_create_ssl_server_manual_connection_lost"
+      "tests/test_context.py::Test_UV_Context::test_create_ssl_server_manual_connection_lost"
     ];
 
-  disabledTestPaths = [
-    # ignore code linting tests
-    "tests/test_sourcecode.py"
-  ];
-
   preCheck =
     ''
       # force using installed/compiled uvloop
diff --git a/pkgs/development/python-modules/valkey/default.nix b/pkgs/development/python-modules/valkey/default.nix
index 25cac9c152b2..d6f49c52da08 100644
--- a/pkgs/development/python-modules/valkey/default.nix
+++ b/pkgs/development/python-modules/valkey/default.nix
@@ -75,7 +75,10 @@ buildPythonPackage rec {
     uvloop
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  pytestFlagsArray = [ "-m 'not onlycluster and not ssl'" ];
+  disabledTestMarks = [
+    "onlycluster"
+    "ssl"
+  ];
 
   disabledTests =
     [
diff --git a/pkgs/development/python-modules/warcio/default.nix b/pkgs/development/python-modules/warcio/default.nix
index cb9536e18d41..6ae2b535ea43 100644
--- a/pkgs/development/python-modules/warcio/default.nix
+++ b/pkgs/development/python-modules/warcio/default.nix
@@ -51,9 +51,12 @@ buildPythonPackage rec {
     pytest-cov-stub
   ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     "--offline"
-    "--ignore=test/test_capture_http_proxy.py"
+  ];
+
+  disabledTestPaths = [
+    "test/test_capture_http_proxy.py"
   ];
 
   pythonImportsCheck = [ "warcio" ];
diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
index aef1412124fd..6979e6afb728 100644
--- a/pkgs/development/python-modules/werkzeug/default.nix
+++ b/pkgs/development/python-modules/werkzeug/default.nix
@@ -69,10 +69,10 @@ buildPythonPackage rec {
     "tests/test_serving.py"
   ];
 
-  pytestFlagsArray = [
+  disabledTestMarks = [
     # don't run tests that are marked with filterwarnings, they fail with
     # warnings._OptionError: unknown warning category: 'pytest.PytestUnraisableExceptionWarning'
-    "-m 'not filterwarnings'"
+    "filterwarnings"
   ];
 
   passthru.tests = {
diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
index 0ad6e9e7f830..7a55829badf8 100644
--- a/pkgs/development/tools/devpi-server/default.nix
+++ b/pkgs/development/tools/devpi-server/default.nix
@@ -90,12 +90,16 @@ buildPythonApplication rec {
     export PATH=$PATH:$out/bin
     export HOME=$TMPDIR
   '';
-  pytestFlagsArray = [
-    "./test_devpi_server"
+  pytestFlags = [
     "-rfsxX"
-    "--ignore=test_devpi_server/test_nginx_replica.py"
-    "--ignore=test_devpi_server/test_streaming_nginx.py"
-    "--ignore=test_devpi_server/test_streaming_replica_nginx.py"
+  ];
+  enabledTestPaths = [
+    "./test_devpi_server"
+  ];
+  disabledTestPaths = [
+    "test_devpi_server/test_nginx_replica.py"
+    "test_devpi_server/test_streaming_nginx.py"
+    "test_devpi_server/test_streaming_replica_nginx.py"
   ];
   disabledTests = [
     "root_passwd_hash_option"
diff --git a/pkgs/development/tools/hotdoc/default.nix b/pkgs/development/tools/hotdoc/default.nix
index 07dcefbebc8a..da4627947147 100644
--- a/pkgs/development/tools/hotdoc/default.nix
+++ b/pkgs/development/tools/hotdoc/default.nix
@@ -89,17 +89,20 @@ buildPythonApplication rec {
     "hotdoc.extensions.gst.gst_extension"
   ];
 
-  pytestFlagsArray = [
-    # Executing hotdoc exits with code 1
-    "--deselect tests/test_hotdoc.py::TestHotdoc::test_basic"
-    "--deselect tests/test_hotdoc.py::TestHotdoc::test_explicit_conf_file"
-    "--deselect tests/test_hotdoc.py::TestHotdoc::test_implicit_conf_file"
-    "--deselect tests/test_hotdoc.py::TestHotdoc::test_private_folder"
+  pytestFlags = [
     # Run the tests by package instead of current dir
     "--pyargs"
     "hotdoc"
   ];
 
+  disabledTestPaths = [
+    # Executing hotdoc exits with code 1
+    "tests/test_hotdoc.py::TestHotdoc::test_basic"
+    "tests/test_hotdoc.py::TestHotdoc::test_explicit_conf_file"
+    "tests/test_hotdoc.py::TestHotdoc::test_implicit_conf_file"
+    "tests/test_hotdoc.py::TestHotdoc::test_private_folder"
+  ];
+
   disabledTests =
     [
       # Test does not correctly handle path normalization for test comparison
diff --git a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
index 231af74406f3..9df4dc1cbd09 100644
--- a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
@@ -23,9 +23,9 @@ buildHomeAssistantComponent rec {
     zeroconf
   ];
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # this test seems to be broken
-    "--deselect=tests/test_local.py::test_track"
+    "tests/test_local.py::test_track"
   ];
   nativeCheckInputs = [
     home-assistant
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 031ed6e6534a..193f52916991 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -517,21 +517,14 @@ python.pkgs.buildPythonApplication rec {
       "qwikswitch"
     ];
 
-  pytestFlagsArray = [
+  pytestFlags = [
     # assign tests grouped by file to workers
-    "--dist loadfile"
+    "--dist=loadfile"
     # enable full variable printing on error
     "--showlocals"
-    # AssertionError: assert 1 == 0
-    "--deselect tests/test_config.py::test_merge"
-    # checks whether pip is installed
-    "--deselect=tests/util/test_package.py::test_check_package_fragment"
-    # flaky
-    "--deselect=tests/test_bootstrap.py::test_setup_hass_takes_longer_than_log_slow_startup"
-    "--deselect=tests/test_test_fixtures.py::test_evict_faked_translations"
-    "--deselect=tests/helpers/test_backup.py::test_async_get_manager"
-    # (2025.7.0) Fails to find name of tracked time interval in scheduled jobs
-    "--deselect=tests/helpers/test_event.py::test_track_time_interval_name"
+  ];
+
+  enabledTestPaths = [
     # tests are located in tests/
     "tests"
   ];
@@ -545,6 +538,16 @@ python.pkgs.buildPythonApplication rec {
     "tests/test_circular_imports.py"
     # don't bulk test all components
     "tests/components"
+    # AssertionError: assert 1 == 0
+    "tests/test_config.py::test_merge"
+    # checks whether pip is installed
+    "tests/util/test_package.py::test_check_package_fragment"
+    # flaky
+    "tests/test_bootstrap.py::test_setup_hass_takes_longer_than_log_slow_startup"
+    "tests/test_test_fixtures.py::test_evict_faked_translations"
+    "tests/helpers/test_backup.py::test_async_get_manager"
+    # (2025.7.0) Fails to find name of tracked time interval in scheduled jobs
+    "tests/helpers/test_event.py::test_track_time_interval_name"
   ];
 
   preCheck = ''
diff --git a/pkgs/tools/audio/beets/plugins/filetote.nix b/pkgs/tools/audio/beets/plugins/filetote.nix
index 98aad485e7d9..eed1e0c88aee 100644
--- a/pkgs/tools/audio/beets/plugins/filetote.nix
+++ b/pkgs/tools/audio/beets/plugins/filetote.nix
@@ -59,7 +59,11 @@ python3Packages.buildPythonApplication rec {
     dev = optional-dependencies.lint ++ optional-dependencies.test ++ [ python3Packages.tox ];
   };
 
-  pytestFlagsArray = [ "-r fEs" ];
+  pytestFlags = [
+    # This is the same as:
+    #   -r fEs
+    "-rfEs"
+  ];
 
   disabledTestPaths = [
     "tests/test_cli_operation.py"
