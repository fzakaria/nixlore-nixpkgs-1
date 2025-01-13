From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylette: init at 4.0.0
Date: Mon, 13 Jan 2025 20:13:33 +0000
Message-ID: <373544.patch.8afffefda814@nixpkgs.nixlore.dev>
In-Reply-To: <373544@nixpkgs.nixlore.dev>
References: <373544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373544/commits/8afffefda81459bb0ace792ac3efd84492eac7c7
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylette/default.nix        | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylette/default.nix

diff --git a/pkgs/development/python-modules/pylette/default.nix b/pkgs/development/python-modules/pylette/default.nix
new file mode 100644
index 000000000000..443295029ca0
--- /dev/null
+++ b/pkgs/development/python-modules/pylette/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  scikit-learn,
+  typer,
+  requests,
+  pillow,
+  numpy,
+  pytestCheckHook,
+  opencv-python,
+  requests-mock,
+}:
+buildPythonPackage rec {
+  pname = "pylette";
+  version = "4.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "qTipTip";
+    repo = "Pylette";
+    tag = version;
+    hash = "sha256-i8+QQpYoRfgoV9Nm/FvXSJV+TEvmaaPsPIeG+PU838Q=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    scikit-learn
+    pillow
+    requests
+    typer
+    numpy
+  ];
+
+  pythonImportsCheck = [
+    "Pylette"
+  ];
+
+  pythonRelaxDeps = [
+    "numpy"
+    "Pillow"
+    "typer"
+  ];
+
+  disabledTests = [
+    # hangs forever
+    "test_color_extraction_deterministic_kmeans"
+  ];
+
+  nativeCheckInputs = [
+    opencv-python
+    pytestCheckHook
+    requests-mock
+    typer
+  ];
+
+  meta = {
+    changelog = "https://github.com/qTipTip/Pylette/releases/tag/${version}";
+    description = "Python library for extracting color palettes from images";
+    homepage = "https://qtiptip.github.io/Pylette/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ DataHearth ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2a96787ebe0e..91c1643f8a60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12357,6 +12357,8 @@ self: super: with self; {
 
   pyleri = callPackage ../development/python-modules/pyleri { };
 
+  pylette = callPackage ../development/python-modules/pylette { };
+
   pylev = callPackage ../development/python-modules/pylev { };
 
   pylgnetcast = callPackage ../development/python-modules/pylgnetcast { };
