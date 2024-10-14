From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.conda-inject: init at 1.3.2
Date: Mon, 14 Oct 2024 20:24:35 +0000
Message-ID: <348616.patch.381bfca378d7@nixpkgs.nixlore.dev>
In-Reply-To: <348616@nixpkgs.nixlore.dev>
References: <348616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348616/commits/381bfca378d7dba80598bb8427333a14b915b658
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/conda-inject/default.nix   | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/conda-inject/default.nix

diff --git a/pkgs/development/python-modules/conda-inject/default.nix b/pkgs/development/python-modules/conda-inject/default.nix
new file mode 100644
index 000000000000..78d57f748bb1
--- /dev/null
+++ b/pkgs/development/python-modules/conda-inject/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "conda-inject";
+  version = "1.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "koesterlab";
+    repo = "conda-inject";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-M4+bz7ZuHlcF8tF5kSCUjjkIHG75eCCW1IJxcwxNL6o=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    pyyaml
+  ];
+
+  pythonImportsCheck = [
+    "conda_inject"
+  ];
+
+  # no tests
+  doCheck = false;
+
+  meta = {
+    description = "Helper functions for injecting a conda environment into the current python environment";
+    homepage = "https://github.com/koesterlab/conda-inject";
+    changelog = "https://github.com/koesterlab/conda-inject/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1df20a0804e3..e6546b5815d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2514,6 +2514,8 @@ self: super: with self; {
 
   conda = callPackage ../development/python-modules/conda { };
 
+  conda-inject = callPackage ../development/python-modules/conda-inject { };
+
   conda-libmamba-solver = callPackage ../development/python-modules/conda-libmamba-solver { };
 
   conda-package-handling = callPackage ../development/python-modules/conda-package-handling { };
