From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] reno: move to python3Packages, fetch from source, misc cleanup
Date: Mon, 09 Dec 2024 18:33:11 +0000
Message-ID: <363679.patch.65d1a0291e0c@nixpkgs.nixlore.dev>
In-Reply-To: <363679@nixpkgs.nixlore.dev>
References: <363679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363679/commits/65d1a0291e0ccd76e9805f68e7e8358fdf928cdd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8836cf44a9fe485619f67b5cfe541c5ff2d6290)
---
 .../python-modules/reno/default.nix           | 90 +++++++++++++++++++
 pkgs/development/tools/reno/default.nix       | 84 -----------------
 pkgs/top-level/all-packages.nix               |  4 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 93 insertions(+), 87 deletions(-)
 create mode 100644 pkgs/development/python-modules/reno/default.nix
 delete mode 100644 pkgs/development/tools/reno/default.nix

diff --git a/pkgs/development/python-modules/reno/default.nix b/pkgs/development/python-modules/reno/default.nix
new file mode 100644
index 000000000000..556374be3251
--- /dev/null
+++ b/pkgs/development/python-modules/reno/default.nix
@@ -0,0 +1,90 @@
+{
+  buildPythonApplication,
+  dulwich,
+  docutils,
+  lib,
+  fetchFromGitHub,
+  git,
+  gnupg,
+  pbr,
+  pyyaml,
+  setuptools,
+  sphinx,
+  stestr,
+  testtools,
+  testscenarios,
+}:
+
+buildPythonApplication rec {
+  pname = "reno";
+  version = "4.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "reno";
+    rev = "refs/tags/${version}";
+    hash = "sha256-le9JtE0XODlYhTFsrjxFXG/Weshr+FyN4M4S3BMBLUE=";
+  };
+
+  env.PBR_VERSION = version;
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    dulwich
+    pbr
+    pyyaml
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    # Python packages
+    docutils
+    sphinx
+    stestr
+    testtools
+    testscenarios
+
+    # Required programs to run all tests
+    git
+    gnupg
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    export HOME=$(mktemp -d)
+    stestr run -e <(echo "
+      # Expects to be run from a git repository
+      reno.tests.test_cache.TestCache.test_build_cache_db
+      reno.tests.test_semver.TestSemVer.test_major_post_release
+      reno.tests.test_semver.TestSemVer.test_major_working_and_post_release
+      reno.tests.test_semver.TestSemVer.test_major_working_copy
+      reno.tests.test_semver.TestSemVer.test_minor_post_release
+      reno.tests.test_semver.TestSemVer.test_minor_working_and_post_release
+      reno.tests.test_semver.TestSemVer.test_minor_working_copy
+      reno.tests.test_semver.TestSemVer.test_patch_post_release
+      reno.tests.test_semver.TestSemVer.test_patch_working_and_post_release
+      reno.tests.test_semver.TestSemVer.test_patch_working_copy
+      reno.tests.test_semver.TestSemVer.test_same
+      reno.tests.test_semver.TestSemVer.test_same_with_note
+    ")
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "reno" ];
+
+  postInstallCheck = ''
+    $out/bin/reno -h
+  '';
+
+  meta = with lib; {
+    description = "Release Notes Manager";
+    mainProgram = "reno";
+    homepage = "https://docs.openstack.org/reno/latest";
+    license = licenses.asl20;
+    maintainers = teams.openstack.members;
+  };
+}
diff --git a/pkgs/development/tools/reno/default.nix b/pkgs/development/tools/reno/default.nix
deleted file mode 100644
index c5d79f3badf6..000000000000
--- a/pkgs/development/tools/reno/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  git,
-  gnupg1,
-  python3Packages,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "reno";
-  version = "4.1.0";
-  pyproject = true;
-
-  # Must be built from python sdist because of versioning quirks
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-+ZLx/b0WIV7J3kevCBMdU6KDDJ54Q561Y86Nan9iU3A=";
-  };
-
-  # remove b/c doesn't list all dependencies, and requires a few packages not in nixpkgs
-  postPatch = ''
-    rm test-requirements.txt
-  '';
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  dependencies = with python3Packages; [
-    dulwich
-    pbr
-    pyyaml
-    setuptools  # required for finding pkg_resources at runtime
-  ];
-
-  nativeCheckInputs = with python3Packages; [
-    # Python packages
-    docutils
-    fixtures
-    sphinx
-    stestr
-    testtools
-    testscenarios
-
-    # Required programs to run all tests
-    git
-    gnupg1
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-    export HOME=$TMPDIR
-    stestr run -e <(echo "
-      # Expects to be run from a git repository
-      reno.tests.test_cache.TestCache.test_build_cache_db
-      reno.tests.test_semver.TestSemVer.test_major_post_release
-      reno.tests.test_semver.TestSemVer.test_major_working_and_post_release
-      reno.tests.test_semver.TestSemVer.test_major_working_copy
-      reno.tests.test_semver.TestSemVer.test_minor_post_release
-      reno.tests.test_semver.TestSemVer.test_minor_working_and_post_release
-      reno.tests.test_semver.TestSemVer.test_minor_working_copy
-      reno.tests.test_semver.TestSemVer.test_patch_post_release
-      reno.tests.test_semver.TestSemVer.test_patch_working_and_post_release
-      reno.tests.test_semver.TestSemVer.test_patch_working_copy
-      reno.tests.test_semver.TestSemVer.test_same
-      reno.tests.test_semver.TestSemVer.test_same_with_note
-    ")
-    runHook postCheck
-  '';
-
-  pythonImportsCheck = [ "reno" ];
-
-  postInstallCheck = ''
-    $out/bin/reno -h
-  '';
-
-  meta = with lib; {
-    description = "Release Notes Manager";
-    mainProgram = "reno";
-    homepage = "https://docs.openstack.org/reno/latest";
-    license = licenses.asl20;
-    maintainers = teams.openstack.members ++ (with maintainers; [ drewrisinger guillaumekoenig ]);
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9ab4782024d..bf7c4a8991bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8571,9 +8571,7 @@ with pkgs;
 
   inherit (regclient) regbot regctl regsync;
 
-  reno = callPackage ../development/tools/reno {
-    python3Packages = python311Packages;
-  };
+  reno = with python311Packages; toPythonApplication reno;
 
   replace-secret = callPackage ../build-support/replace-secret/replace-secret.nix { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c173f7745f2..dc694326869b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13738,6 +13738,8 @@ self: super: with self; {
 
   rencode = callPackage ../development/python-modules/rencode { };
 
+  reno = callPackage ../development/python-modules/reno { };
+
   renson-endura-delta = callPackage ../development/python-modules/renson-endura-delta { };
 
   reorder-python-imports = callPackage ../development/python-modules/reorder-python-imports { };
