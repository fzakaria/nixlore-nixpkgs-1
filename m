From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] python312Packages.dask: 2024.12.1 -> 2025.1.0
Date: Fri, 07 Feb 2025 10:58:55 +0000
Message-ID: <380052.patch.24c5862bbec7@nixpkgs.nixlore.dev>
In-Reply-To: <380052@nixpkgs.nixlore.dev>
References: <380052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380052/commits/24c5862bbec741e99e5b288c7de2177e4f5ae74b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask/dask/compare/refs/tags/2024.12.1...2025.1.0

Changelog: https://docs.dask.org/en/latest/changelog.html
---
 .../python-modules/dask/default.nix           | 264 ++++++++----------
 1 file changed, 111 insertions(+), 153 deletions(-)

diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index 93b38b11b1f7..b37ddce56526 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -27,168 +26,127 @@
   jinja2,
 
   # tests
-  arrow-cpp,
-  dask-expr,
   hypothesis,
   pytest-asyncio,
+  pytest-mock,
   pytest-rerunfailures,
   pytest-xdist,
   pytestCheckHook,
+  versionCheckHook,
 }:
 
-let
-  self = buildPythonPackage rec {
-    pname = "dask";
-    version = "2024.12.1";
-    pyproject = true;
-
-    src = fetchFromGitHub {
-      owner = "dask";
-      repo = "dask";
-      tag = version;
-      hash = "sha256-QqvdldAHW2UYt1NXfk3Aa+oe97e+OpRbF8d6eKV3OJ4=";
-    };
-
-    build-system = [ setuptools ];
-
-    dependencies = [
-      click
-      cloudpickle
-      fsspec
-      packaging
-      partd
-      pyyaml
-      importlib-metadata
-      toolz
-    ];
+buildPythonPackage rec {
+  pname = "dask";
+  version = "2025.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dask";
+    repo = "dask";
+    tag = version;
+    hash = "sha256-KBqOyf471mNg3L9dYmR7IRSltEtC+VgC+6ptsoKgVmM=";
+  };
 
-    optional-dependencies = lib.fix (self: {
-      array = [ numpy ];
-      complete =
-        [
-          pyarrow
-          lz4
-        ]
-        ++ self.array
-        ++ self.dataframe
-        ++ self.distributed
-        ++ self.diagnostics;
-      dataframe = [
-        # dask-expr -> circular dependency with dask-expr
-        numpy
-        pandas
-      ];
-      distributed = [ distributed ];
-      diagnostics = [
-        bokeh
-        jinja2
-      ];
-    });
-
-    nativeCheckInputs =
+  postPatch = ''
+    # versioneer hack to set version of GitHub package
+    echo "def get_versions(): return {'dirty': False, 'error': None, 'full-revisionid': None, 'version': '${version}'}" > dask/_version.py
+
+    substituteInPlace setup.py \
+      --replace-fail "import versioneer" "" \
+      --replace-fail "version=versioneer.get_version()," "version='${version}'," \
+      --replace-fail "cmdclass=versioneer.get_cmdclass()," ""
+
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "versioneer[toml]==0.29"' "" \
+      --replace-fail " --durations=10" "" \
+      --replace-fail " --cov-config=pyproject.toml" "" \
+      --replace-fail "\"-v" "\" "
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
+    cloudpickle
+    fsspec
+    packaging
+    partd
+    pyyaml
+    importlib-metadata
+    toolz
+  ];
+
+  optional-dependencies = lib.fix (self: {
+    array = [ numpy ];
+    complete =
       [
-        dask-expr
-        pytestCheckHook
-        pytest-rerunfailures
-        pytest-xdist
-        # from panda[test]
-        hypothesis
-        pytest-asyncio
-      ]
-      ++ self.optional-dependencies.array
-      ++ self.optional-dependencies.dataframe
-      ++ lib.optionals (!arrow-cpp.meta.broken) [
-        # support is sparse on aarch64
         pyarrow
-      ];
-
-    dontUseSetuptoolsCheck = true;
-
-    postPatch = ''
-      # versioneer hack to set version of GitHub package
-      echo "def get_versions(): return {'dirty': False, 'error': None, 'full-revisionid': None, 'version': '${version}'}" > dask/_version.py
-
-      substituteInPlace setup.py \
-        --replace-fail "import versioneer" "" \
-        --replace-fail "version=versioneer.get_version()," "version='${version}'," \
-        --replace-fail "cmdclass=versioneer.get_cmdclass()," ""
-
-      substituteInPlace pyproject.toml \
-        --replace-fail ', "versioneer[toml]==0.29"' "" \
-        --replace-fail " --durations=10" "" \
-        --replace-fail " --cov-config=pyproject.toml" "" \
-        --replace-fail "\"-v" "\" "
-    '';
-
-    pytestFlagsArray = [
-      # Rerun failed tests up to three times
-      "--reruns 3"
-      # Don't run tests that require network access
-      "-m 'not network'"
-    ];
-
-    disabledTests =
-      lib.optionals stdenv.hostPlatform.isDarwin [
-        # Test requires features of python3Packages.psutil that are
-        # blocked in sandboxed-builds
-        "test_auto_blocksize_csv"
-        # AttributeError: 'str' object has no attribute 'decode'
-        "test_read_dir_nometa"
+        lz4
       ]
-      ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-        # concurrent.futures.process.BrokenProcessPool: A process in the process pool terminated abpruptly...
-        "test_foldby_tree_reduction"
-        "test_to_bag"
-      ]
-      ++ [
-        # https://github.com/dask/dask/issues/10347#issuecomment-1589683941
-        "test_concat_categorical"
-        # AttributeError: 'ArrowStringArray' object has no attribute 'tobytes'. Did you mean: 'nbytes'?
-        "test_dot"
-        "test_dot_nan"
-        "test_merge_column_with_nulls"
-        # FileNotFoundError: [Errno 2] No such file or directory: '/build/tmp301jryv_/createme/0.part'
-        "test_to_csv_nodir"
-        "test_to_json_results"
-        # FutureWarning: Those tests should be working fine when pandas will have been upgraded to 2.1.1
-        "test_apply"
-        "test_apply_infer_columns"
-      ];
-
-    __darwinAllowLocalNetworking = true;
-
-    pythonImportsCheck = [
-      "dask"
-      "dask.bag"
-      "dask.bytes"
-      "dask.diagnostics"
+      ++ self.array
+      ++ self.dataframe
+      ++ self.distributed
+      ++ self.diagnostics;
+    dataframe = [
+      pandas
+      pyarrow
+    ] ++ self.array;
+    distributed = [ distributed ];
+    diagnostics = [
+      bokeh
+      jinja2
     ];
-
-    doCheck = false;
-
-    # Enable tests via passthru to avoid cyclic dependency with dask-expr.
-    passthru.tests = {
-      check = self.overridePythonAttrs (old: {
-        doCheck = true;
-        pythonImportsCheck = [
-          # Requires the `dask.optional-dependencies.array` that are only in `nativeCheckInputs`
-          "dask.array"
-          # Requires the `dask.optional-dependencies.dataframe` that are only in `nativeCheckInputs`
-          "dask.dataframe"
-          "dask.dataframe.io"
-          "dask.dataframe.tseries"
-        ] ++ old.pythonImportsCheck;
-      });
-    };
-
-    meta = {
-      description = "Minimal task scheduling abstraction";
-      mainProgram = "dask";
-      homepage = "https://dask.org/";
-      changelog = "https://docs.dask.org/en/latest/changelog.html";
-      license = lib.licenses.bsd3;
-      maintainers = with lib.maintainers; [ GaetanLepage ];
-    };
+  });
+
+  nativeCheckInputs =
+    [
+      hypothesis
+      pytest-asyncio
+      pytest-mock
+      pytest-rerunfailures
+      pytest-xdist
+      pytestCheckHook
+      versionCheckHook
+      pyarrow
+    ]
+    ++ optional-dependencies.array
+    ++ optional-dependencies.dataframe;
+  versionCheckProgramArg = [ "--version" ];
+
+  pytestFlagsArray = [
+    # Rerun failed tests up to three times
+    "--reruns 3"
+    # Don't run tests that require network access
+    "-m 'not network'"
+  ];
+
+  disabledTests = [
+    # UserWarning: Insufficient elements for `head`. 10 elements requested, only 5 elements available. Try passing larger `npartitions` to `head`.
+    "test_set_index_head_nlargest_string"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [
+    "dask"
+    "dask.bag"
+    "dask.bytes"
+    "dask.diagnostics"
+
+    # Requires the `dask.optional-dependencies.array` that are only in `nativeCheckInputs`
+    "dask.array"
+    # Requires the `dask.optional-dependencies.dataframe` that are only in `nativeCheckInputs`
+    "dask.dataframe"
+    "dask.dataframe.io"
+    "dask.dataframe.tseries"
+  ];
+
+  meta = {
+    description = "Minimal task scheduling abstraction";
+    mainProgram = "dask";
+    homepage = "https://dask.org/";
+    changelog = "https://docs.dask.org/en/latest/changelog.html";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-in
-self
+}
