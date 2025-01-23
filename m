From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python312Packages.sklearn-compat: init at 0.1.3
Date: Thu, 23 Jan 2025 17:05:06 +0000
Message-ID: <376175.patch.52270a875498@nixpkgs.nixlore.dev>
In-Reply-To: <376175@nixpkgs.nixlore.dev>
References: <376175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376175/commits/52270a87549818b860e02148225cf2a08a7dd622
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sklearn-compat/default.nix | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/sklearn-compat/default.nix

diff --git a/pkgs/development/python-modules/sklearn-compat/default.nix b/pkgs/development/python-modules/sklearn-compat/default.nix
new file mode 100644
index 000000000000..d9ed891bcd1a
--- /dev/null
+++ b/pkgs/development/python-modules/sklearn-compat/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  scikit-learn,
+  pandas,
+  pytestCheckHook,
+  pytest-cov,
+  pytest-xdist,
+  pytz,
+}:
+
+buildPythonPackage rec {
+  pname = "sklearn-compat";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sklearn-compat";
+    repo = "sklearn-compat";
+    rev = "refs/tags/${version}";
+    hash = "sha256-9Py5VKDej7xDMdWVujkS/ooxOkEcjPJNlBHkbe/rycE=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    scikit-learn
+  ];
+
+  nativeCheckInputs = [
+    pandas
+    pytestCheckHook
+    pytest-cov
+    pytest-xdist
+    pytz
+  ];
+
+  pythonImportsCheck = [
+    "sklearn_compat"
+  ];
+
+  meta = {
+    description = "Ease multi-version support for scikit-learn compatible library";
+    homepage = "https://github.com/sklearn-compat/sklearn-compat";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54ea65a96643..d8a135329866 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14933,6 +14933,8 @@ self: super: with self; {
 
   sklearn-deap = callPackage ../development/python-modules/sklearn-deap { };
 
+  sklearn-compat = callPackage ../development/python-modules/sklearn-compat { };
+
   skodaconnect = callPackage ../development/python-modules/skodaconnect { };
 
   skops = callPackage ../development/python-modules/skops { };
