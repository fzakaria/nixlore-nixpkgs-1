From: "Benjamin Hajdukiewicz" <70604257+katanallama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ydata-profiling added at 4.7.0
Date: Thu, 11 Apr 2024 13:00:47 +0000
Message-ID: <303350.patch.27e0b8716e8e@nixpkgs.nixlore.dev>
In-Reply-To: <303350@nixpkgs.nixlore.dev>
References: <303350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303350/commits/27e0b8716e8ea25f3da56018a065bd86dc47c787
X-GitHub-Login: katanallama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ydata-profiling/default.nix               | 104 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/development/python-modules/ydata-profiling/default.nix

diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
new file mode 100644
index 000000000000..244799bbc05e
--- /dev/null
+++ b/pkgs/development/python-modules/ydata-profiling/default.nix
@@ -0,0 +1,104 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, htmlmin
+, imagehash
+, jinja2
+, matplotlib
+, multimethod
+, numpy
+, pandas
+, phik
+, pyarrow
+, pydantic
+, pyyaml
+, requests
+, scipy
+, seaborn
+, statsmodels
+, tqdm
+, typeguard
+, visions
+, numba
+, dacite
+, wordcloud
+,
+}:
+buildPythonPackage rec {
+  pname = "ydata-profiling";
+  version = "4.7.0";
+  disabled = pythonOlder "3.7";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "ydataai";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-7r9L1a2Cso7e0EeEX3n+QIrjuikHxJwYaTNjxm7AQac=";
+  };
+
+  propagatedBuildInputs = [
+    htmlmin
+    imagehash
+    jinja2
+    matplotlib
+    multimethod
+    numpy
+    pandas
+    phik
+    pydantic
+    pyyaml
+    requests
+    scipy
+    seaborn
+    statsmodels
+    tqdm
+    typeguard
+    visions
+    numba
+    dacite
+    wordcloud
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyarrow
+  ];
+
+  postPatch = ''
+    substituteInPlace src/ydata_profiling/utils/paths.py \
+      --replace "    return get_project_root()" "    return Path.home() / '.cache/ydata-profiling'"
+  '';
+
+  disabledTestPaths = [
+    # needs spark_session
+    "tests/backends/spark_backend"
+    # try to download data
+    "tests/issues"
+    "tests/unit/test_console.py"
+    "tests/unit/test_dataset_schema.py"
+    "tests/unit/test_modular.py"
+  ];
+
+  disabledTests = [
+    "test_url"
+    "test_example"
+    "test_decorator"
+    "test_serialize"
+    "test_url"
+  ];
+
+  pythonImportsCheck = [
+    "ydata_profiling"
+  ];
+
+  meta = with lib; {
+    description = "1 Line of code data quality profiling & exploratory data analysis for Pandas and Spark DataFrames.";
+    homepage = "https://github.com/ydataai/ydata-profiling";
+    license = licenses.mit;
+    mainProgram = "ydata_profiling";
+    maintainers = with maintainers; [ katanallama ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99d39b877e63..db4b52c169ae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17013,6 +17013,8 @@ self: super: with self; {
 
   yacs = callPackage ../development/python-modules/yacs { };
 
+  ydata-profiling = callPackage ../development/python-modules/ydata-profiling { };
+
   ydiff = callPackage ../development/python-modules/ydiff { };
 
   yeelight = callPackage ../development/python-modules/yeelight { };
