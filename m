From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sciform: init at 0.39.0
Date: Sat, 22 Mar 2025 17:11:58 +0000
Message-ID: <392157.patch.4d4a78b9960c@nixpkgs.nixlore.dev>
In-Reply-To: <392157@nixpkgs.nixlore.dev>
References: <392157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392157/commits/4d4a78b9960c964417928cce0fdff0fabba7220c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sciform/default.nix        | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/sciform/default.nix

diff --git a/pkgs/development/python-modules/sciform/default.nix b/pkgs/development/python-modules/sciform/default.nix
new file mode 100644
index 000000000000..1c46270df1a1
--- /dev/null
+++ b/pkgs/development/python-modules/sciform/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "sciform";
+  version = "0.39.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jagerber48";
+    repo = "sciform";
+    tag = version;
+    hash = "sha256-5rgTnvckR9bGDgcVZEie+swpc5MEwKQuFHa7zvHiqr8=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "sciform"
+  ];
+
+  meta = {
+    description = "A package for formatting numbers into scientific formatted strings";
+    homepage = "https://sciform.readthedocs.io/en/stable/";
+    downloadPage = "https://github.com/jagerber48/sciform";
+    changelog = "https://github.com/jagerber48/sciform/blob/${src.tag}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 04261021c475..99598d1ebf95 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14865,6 +14865,8 @@ self: super: with self; {
 
   scienceplots = callPackage ../development/python-modules/scienceplots { };
 
+  sciform = callPackage ../development/python-modules/sciform { };
+
   scim2-client = callPackage ../development/python-modules/scim2-client { };
 
   scim2-filter-parser = callPackage ../development/python-modules/scim2-filter-parser { };
