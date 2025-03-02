From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcovr: move to pkgs/by-name
Date: Sun, 02 Mar 2025 23:55:30 +0000
Message-ID: <386508.patch.17653aecdd3b@nixpkgs.nixlore.dev>
In-Reply-To: <386508@nixpkgs.nixlore.dev>
References: <386508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386508/commits/17653aecdd3b5c73e7f8762c55b4f524265a6a38
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcovr/package.nix             | 60 +++++++++++++++++
 .../python-modules/gcovr/default.nix          | 64 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 60 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/gc/gcovr/package.nix
 delete mode 100644 pkgs/development/python-modules/gcovr/default.nix

diff --git a/pkgs/by-name/gc/gcovr/package.nix b/pkgs/by-name/gc/gcovr/package.nix
new file mode 100644
index 000000000000..a03238dddedd
--- /dev/null
+++ b/pkgs/by-name/gc/gcovr/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "gcovr";
+  version = "8.3";
+  pyproject = true;
+
+  disabled = python3Packages.pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-+qNx+cSn94yYANplUQfU+Z8EtxjRwNn0jK/cvvAEkHk=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  # pythonRelaxDeps do not work on pyproject.toml
+  preBuild = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling==1.26.1" "hatchling"
+  '';
+
+  dependencies =
+    with python3Packages;
+    (
+      [
+        colorlog
+        jinja2
+        lxml
+        pygments
+        hatch-fancy-pypi-readme
+        hatch-vcs
+      ]
+      ++ lib.optionals (pythonOlder "3.11") [ tomli ]
+    );
+
+  # There are no unit tests in the pypi tarball. Most of the unit tests on the
+  # github repository currently only work with gcc5, so we just disable them.
+  # See also: https://github.com/gcovr/gcovr/issues/206
+  # Despite the CI passing many GCC version, ~300 tests are failing on nixos
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "gcovr"
+    "gcovr.configuration"
+  ];
+
+  meta = {
+    description = "Python script for summarizing gcov data";
+    homepage = "https://www.gcovr.com/";
+    changelog = "https://github.com/gcovr/gcovr/blob/${version}/CHANGELOG.rst";
+    license = lib.licenses.bsd0;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    mainProgram = "gcovr";
+  };
+}
diff --git a/pkgs/development/python-modules/gcovr/default.nix b/pkgs/development/python-modules/gcovr/default.nix
deleted file mode 100644
index 47e352314744..000000000000
--- a/pkgs/development/python-modules/gcovr/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  colorlog,
-  jinja2,
-  lxml,
-  pygments,
-  pythonOlder,
-  hatchling,
-  hatch-fancy-pypi-readme,
-  hatch-vcs,
-  tomli,
-}:
-
-buildPythonPackage rec {
-  pname = "gcovr";
-  version = "8.3";
-  pyproject = true;
-
-  disabled = pythonOlder "3.9";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-+qNx+cSn94yYANplUQfU+Z8EtxjRwNn0jK/cvvAEkHk=";
-  };
-
-  build-system = [ hatchling ];
-
-  # pythonRelaxDeps do not work on pyproject.toml
-  preBuild = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.26.1" "hatchling"
-  '';
-
-  dependencies = [
-    colorlog
-    jinja2
-    lxml
-    pygments
-    hatch-fancy-pypi-readme
-    hatch-vcs
-  ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
-
-  # There are no unit tests in the pypi tarball. Most of the unit tests on the
-  # github repository currently only work with gcc5, so we just disable them.
-  # See also: https://github.com/gcovr/gcovr/issues/206
-  # Despite the CI passing many GCC version, ~300 tests are failing on nixos
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "gcovr"
-    "gcovr.configuration"
-  ];
-
-  meta = {
-    description = "Python script for summarizing gcov data";
-    homepage = "https://www.gcovr.com/";
-    changelog = "https://github.com/gcovr/gcovr/blob/${version}/CHANGELOG.rst";
-    license = lib.licenses.bsd0;
-    maintainers = with lib.maintainers; [ sigmanificient ];
-    mainProgram = "gcovr";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd56371967ad..57c37c5bd75e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8797,8 +8797,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  gcovr = with python3Packages; toPythonApplication gcovr;
-
   gcr = callPackage ../development/libraries/gcr { };
 
   gcr_4 = callPackage ../development/libraries/gcr/4.nix { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd113d17b676..c034480a2a4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5152,8 +5152,6 @@ self: super: with self; {
 
   gcodepy = callPackage ../development/python-modules/gcodepy { };
 
-  gcovr = callPackage ../development/python-modules/gcovr { };
-
   gcp-storage-emulator = callPackage ../development/python-modules/gcp-storage-emulator { };
 
   gcsa = callPackage ../development/python-modules/gcsa { };
