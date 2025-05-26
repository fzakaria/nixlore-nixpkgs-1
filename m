From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.itables: init at 2.4.0
Date: Mon, 26 May 2025 09:28:41 +0000
Message-ID: <411065.patch.47e0d78dc739@nixpkgs.nixlore.dev>
In-Reply-To: <411065@nixpkgs.nixlore.dev>
References: <411065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411065/commits/47e0d78dc7391cfc967c50d188e4dea570a9822d
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds ITables, which can render Pandas and Polar DataFrames as
interactive DataTables.

Fixes #347509.
---
 .../python-modules/itables/default.nix        | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/itables/default.nix

diff --git a/pkgs/development/python-modules/itables/default.nix b/pkgs/development/python-modules/itables/default.nix
new file mode 100644
index 000000000000..39e6c1292f15
--- /dev/null
+++ b/pkgs/development/python-modules/itables/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  python,
+
+  # build-system
+  dash,
+  hatchling,
+  hatch-jupyter-builder,
+  pyyaml,
+  setuptools,
+
+  # nativeBuildInputs
+  nodejs,
+
+  # dependencies
+  ipython,
+  numpy,
+  pandas,
+}:
+
+buildPythonPackage rec {
+  pname = "itables";
+  version = "2.4.0";
+
+  # itables has 4 different node packages, each with their own
+  # package-lock.json, and partially depending on each other.
+  # Our fetchNpmDeps tooling in nixpkgs doesn't support this yet, so we fetch
+  # the source tarball from pypi, wich includes the javascript bundle already.
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-S5HASUVfqTny+Vu15MYSSrEffCaJuL7UhDOc3eudVWI=";
+  };
+
+  pyproject = true;
+
+  build-system = [
+    dash
+    hatchling
+    hatch-jupyter-builder
+    pyyaml
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    nodejs
+  ];
+
+  dependencies = [
+    ipython
+    numpy
+    pandas
+  ];
+
+  # no tests in pypi tarball
+  doCheck = false;
+
+  # don't run the hooks, as they try to invoke npm on packages/,
+  env.HATCH_BUILD_NO_HOOKS = true;
+
+  # The pyproject.toml shipped with the sources doesn't install anything,
+  # as the paths in the pypi tarball are not the same as in the repo checkout.
+  # We exclude itables_for_dash here, as it's missing the .dist-info dir
+  # plumbing to be discoverable, and should be its own package anyways.
+  postInstall = ''
+    cp -R itables $out/${python.sitePackages}
+  '';
+
+  pythonImportsCheck = [ "itables" ];
+
+  meta = {
+    description = "Pandas and Polar DataFrames as interactive DataTables";
+    homepage = "https://github.com/mwouts/itables";
+    changelog = "https://github.com/mwouts/itables/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ flokli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dabc058c5f53..3e9e11f6e6a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6983,6 +6983,8 @@ self: super: with self; {
 
   israel-rail-api = callPackage ../development/python-modules/israel-rail-api { };
 
+  itables = callPackage ../development/python-modules/itables { };
+
   itanium-demangler = callPackage ../development/python-modules/itanium-demangler { };
 
   item-synchronizer = callPackage ../development/python-modules/item-synchronizer { };
