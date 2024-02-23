From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lastversion, python3Packages.lastversion: init at 3.5.0
Date: Fri, 23 Feb 2024 19:09:34 +0000
Message-ID: <290953.patch.766a9c688c75@nixpkgs.nixlore.dev>
In-Reply-To: <290953@nixpkgs.nixlore.dev>
References: <290953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290953/commits/766a9c688c7547bdc8bb6b53d815e7e59e8d1c38
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lastversion/default.nix    | 116 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 120 insertions(+)
 create mode 100644 pkgs/development/python-modules/lastversion/default.nix

diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
new file mode 100644
index 000000000000..cfefa0a32a20
--- /dev/null
+++ b/pkgs/development/python-modules/lastversion/default.nix
@@ -0,0 +1,116 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+  # nativeBuildInputs
+, pythonRelaxDepsHook
+, setuptools
+  # nativeCheckInputs
+, pytestCheckHook
+  # install_requires
+, appdirs
+, beautifulsoup4
+, cachecontrol
+, distro
+, feedparser
+, lockfile
+, packaging
+, python-dateutil
+, pyyaml
+, requests
+, tqdm
+, urllib3
+  # test_requires
+, pytest
+, flake8
+, flake8-bugbear
+, pytest-xdist
+, pytest-cov
+  # doc_requires
+, mkdocs
+, mkdocs-material
+, mkdocstrings
+, mkdocstrings-python
+}:
+let
+  self = buildPythonPackage rec {
+    pname = "lastversion";
+    version = "3.5.0";
+    pyproject = true;
+
+    disabled = pythonOlder "3.6";
+
+    src = fetchFromGitHub {
+      owner = "dvershinin";
+      repo = "lastversion";
+      rev = "v${version}";
+      hash = "sha256-SeDLpMP8cF6CC3qJ6V8dLErl6ihpnl4lHeBkp7jtQgI=";
+    };
+
+    nativeBuildInputs = [
+      pythonRelaxDepsHook
+      setuptools
+    ];
+
+    propagatedBuildInputs = [
+      appdirs
+      beautifulsoup4
+      cachecontrol
+      cachecontrol.optional-dependencies.filecache
+      distro
+      feedparser
+      packaging
+      python-dateutil
+      pyyaml
+      requests
+      tqdm
+      urllib3
+    ];
+
+    pythonImportsCheck = [ "lastversion" ];
+
+    pythonRelaxDeps = [
+      # install_requires
+      "cachecontrol" # Use newer cachecontrol that uses filelock instead of lockfile
+      "urllib3" # The cachecontrol and requests incompatibility issue is closed
+      # tests_requires
+      "pytest-xdist" # The upstream issue is closed
+      # docs_requires
+      "mkdocs"
+      "mkdors-material"
+    ];
+
+    pythonRemoveDeps = [
+      "lockfile" # "cachecontrol" now uses filelock instead
+    ];
+
+    passthru = {
+      optional-dependencies = {
+        docs = [
+          mkdocs
+          mkdocs-material
+          mkdocstrings
+          mkdocstrings-python
+        ];
+        # Not going to test here, as the tests require internet connection.
+        tests = [
+          pytest
+          flake8
+          flake8-bugbear
+          pytest-xdist
+          pytest-cov
+        ];
+      };
+    };
+
+    meta = with lib; {
+      description = "Find the latest release version of an arbitrary project";
+      homepage = "https://github.com/dvershinin/lastversion";
+      changelog = "https://github.com/dvershinin/lastversion/blob/master/CHANGELOG.md";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [ ShamrockLee ];
+      mainProgram = "lastversion";
+    };
+  };
+in
+self
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afdc8ec9e00d..de9970e95db7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1926,6 +1926,8 @@ with pkgs;
 
   kubevirt = callPackage ../tools/virtualization/kubevirt { };
 
+  lastversion = with python3Packages; toPythonApplication lastversion;
+
   lektor = callPackage ../tools/misc/lektor { };
 
   licenseclassifier = callPackage ../development/tools/misc/licenseclassifier { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 45683f15df3e..db2a7bcb9892 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6238,6 +6238,8 @@ self: super: with self; {
 
   laspy = callPackage ../development/python-modules/laspy { };
 
+  lastversion = callPackage ../development/python-modules/lastversion { };
+
   laszip = callPackage ../development/python-modules/laszip {
     inherit (pkgs) cmake ninja;
   };
