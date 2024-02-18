From: "Iztok Fister Jr." <iztok@iztok.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.arm-preprocessing: init at 0.2.0
Date: Sun, 18 Feb 2024 19:38:37 +0000
Message-ID: <289823.patch.9a51fe0516ea@nixpkgs.nixlore.dev>
In-Reply-To: <289823@nixpkgs.nixlore.dev>
References: <289823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289823/commits/9a51fe0516ea45131b31b3d001fd4ae1c887e654
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../arm-preprocessing/default.nix             | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/arm-preprocessing/default.nix

diff --git a/pkgs/development/python-modules/arm-preprocessing/default.nix b/pkgs/development/python-modules/arm-preprocessing/default.nix
new file mode 100644
index 000000000000..bfc47c1bfad0
--- /dev/null
+++ b/pkgs/development/python-modules/arm-preprocessing/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, niaarm
+, pandas
+, poetry-core
+, pytestCheckHook
+, pythonRelaxDepsHook
+, pythonOlder
+, scikit-learn
+}:
+
+buildPythonPackage rec {
+  pname = "arm-preprocessing";
+  version = "0.2.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "firefly-cpp";
+    repo = "arm-preprocessing";
+    rev = "refs/tags/${version}";
+    hash = "sha256-svB/gdc5tj3Qkk8NR9nnkmnBjzF6REBvjoYHfrWBYoQ=";
+  };
+
+  pythonRelaxDeps = [
+    "niaarm"
+    "pandas"
+    "scikit-learn"
+  ];
+
+  nativeBuildInputs = [
+    poetry-core
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = [
+    niaarm
+    pandas
+    scikit-learn
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "arm_preprocessing"
+  ];
+
+  meta = with lib; {
+    description = "Implementation of several preprocessing techniques for association rule mining";
+    homepage = "https://github.com/firefly-cpp/arm-preprocessing";
+    changelog = "https://github.com/firefly-cpp/arm-preprocessing/blob/${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ firefly-cpp ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02863d065192..51b1264fa4da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -727,6 +727,8 @@ self: super: with self; {
 
   ariadne = callPackage ../development/python-modules/ariadne { };
 
+  arm-preprocessing = callPackage ../development/python-modules/arm-preprocessing { };
+
   arpy = callPackage ../development/python-modules/arpy { };
 
   arnparse = callPackage ../development/python-modules/arnparse { };
