From: "Radik Islamov" <vizid1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.skops: init at 0.10
Date: Sun, 28 Apr 2024 17:24:49 +0000
Message-ID: <307515.patch.d1d926adf9cd@nixpkgs.nixlore.dev>
In-Reply-To: <307515@nixpkgs.nixlore.dev>
References: <307515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307515/commits/d1d926adf9cd48c96afddd2a9ed5351e75c1d41f
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skops/default.nix          | 96 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/development/python-modules/skops/default.nix

diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
new file mode 100644
index 000000000000..73c5ab5fe1cc
--- /dev/null
+++ b/pkgs/development/python-modules/skops/default.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  pytestCheckHook,
+  setuptools,
+
+  # for tests
+  rich,
+  catboost,
+  xgboost,
+  lightgbm,
+  pandas,
+  matplotlib,
+  flaky,
+  quantile-forest,
+  util-linux,
+
+  packaging,
+  tabulate,
+  huggingface-hub,
+  scikit-learn,
+}:
+
+buildPythonPackage rec {
+  pname = "skops";
+  version = "0.10";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "skops-dev";
+    repo = "skops";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-2uX5sGVdTnZEbl0VXI8E7h1pQYQVbpQeUKUchCZpgg4=";
+  };
+
+  # no need coverage tests
+  postPatch = ''
+    sed -i "/^addopts/d" pyproject.toml
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    packaging
+    tabulate
+    huggingface-hub
+    scikit-learn
+  ];
+
+  optional-dependencies = {
+    rich = [ rich ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    catboost
+    xgboost
+    lightgbm
+    pandas
+    matplotlib
+    flaky
+    quantile-forest
+    util-linux
+  ] ++ optional-dependencies.rich;
+
+  pytestFlagsArray = [
+    ''-m "not network"''
+    "skops"
+  ];
+
+  disabledTestPaths = [
+    # TODO: need fairlearn python module
+    "skops/card/tests/test_card.py"
+  ];
+
+  pythonImportsCheck = [
+    "skops"
+    "skops.hub_utils"
+    "skops.card"
+    "skops.io"
+  ];
+
+  meta = with lib; {
+    description = "Python library helping you share your scikit-learn based models and put them in production";
+    homepage = "https://github.com/skops-dev/skops";
+    changelog = "https://github.com/skops-dev/skops/releases/tag/v${version}";
+    broken = stdenv.isDarwin && stdenv.isx86_64;
+    license = licenses.mit;
+    maintainers = with maintainers; [ vizid ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 632a66425b20..30fc48308eed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13914,6 +13914,8 @@ self: super: with self; {
 
   skodaconnect = callPackage ../development/python-modules/skodaconnect { };
 
+  skops = callPackage ../development/python-modules/skops { };
+
   skorch = callPackage ../development/python-modules/skorch { };
 
   skrl = callPackage ../development/python-modules/skrl { };
