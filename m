From: "Johan Larsson" <jolars@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3packages.benchopt: init at 1.6.0
Date: Fri, 25 Apr 2025 18:36:28 +0000
Message-ID: <401838.patch.5de616177140@nixpkgs.nixlore.dev>
In-Reply-To: <401838@nixpkgs.nixlore.dev>
References: <401838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401838/commits/5de6161771406355875e5899d827d4cfa0c108c3
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add benchopt, a python cli tool and library for benchmarking in machine
learning applications.
---
 .../python-modules/benchopt/default.nix       | 96 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/development/python-modules/benchopt/default.nix

diff --git a/pkgs/development/python-modules/benchopt/default.nix b/pkgs/development/python-modules/benchopt/default.nix
new file mode 100644
index 000000000000..ed86724b6eb7
--- /dev/null
+++ b/pkgs/development/python-modules/benchopt/default.nix
@@ -0,0 +1,96 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+
+  # build system
+  setuptools,
+  setuptools-scm,
+
+  # python package dependencies
+  click,
+  joblib,
+  line-profiler,
+  mako,
+  matplotlib,
+  numpy,
+  pandas,
+  plotly,
+  psutil,
+  pyarrow,
+  pygithub,
+  pytest,
+  pyyaml,
+  scipy,
+
+  # optional dependencies
+  submitit,
+  rich,
+
+  # hooks
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "benchopt";
+  version = "1.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "benchopt";
+    repo = "benchopt";
+    rev = "5d2a17399beac44775807c59ec8c16d9996997d2";
+    hash = "sha256-WfvVdgTFrbwdZy7f451GtnEHo0K7KFaxXrCkcahuDpw=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    click
+    joblib
+    line-profiler
+    mako
+    matplotlib
+    numpy
+    pandas
+    plotly
+    psutil
+    pyarrow
+    pygithub
+    pytest
+    pyyaml
+    scipy
+  ];
+
+  optional-dependencies = {
+    slurm = [
+      rich
+      submitit
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "benchopt" ];
+
+  disabledTests = [
+    # Skip tests requiring installations via conda or pip
+    "InstallCmd"
+    "RunCmd"
+    "invalid_install_cmd"
+    "solver_install"
+  ];
+
+  meta = {
+    description = "Making your ML and optimization benchmarks simple and open";
+    changelog = "https://benchopt.github.io/whats_new.html";
+    homepage = "https://benchopt.github.io/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ jolars ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fbd80431a5b1..b34e599f3909 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1758,6 +1758,8 @@ self: super: with self; {
 
   bellows = callPackage ../development/python-modules/bellows { };
 
+  benchopt = callPackage ../development/python-modules/benchopt { };
+
   bencode-py = callPackage ../development/python-modules/bencode-py { };
 
   bencoder = callPackage ../development/python-modules/bencoder { };
