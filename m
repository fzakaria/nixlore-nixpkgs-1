From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.nireports: init at 23.2.1
Date: Thu, 06 Jun 2024 02:30:02 +0000
Message-ID: <317618.patch.959c312ad07a@nixpkgs.nixlore.dev>
In-Reply-To: <317618@nixpkgs.nixlore.dev>
References: <317618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317618/commits/959c312ad07aa88c6fc321eff5a642c52fbf64cb
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nireports/default.nix      | 97 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/development/python-modules/nireports/default.nix

diff --git a/pkgs/development/python-modules/nireports/default.nix b/pkgs/development/python-modules/nireports/default.nix
new file mode 100644
index 000000000000..33a3a783b4e1
--- /dev/null
+++ b/pkgs/development/python-modules/nireports/default.nix
@@ -0,0 +1,97 @@
+{ lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  hatch-vcs,
+  hatchling,
+  nipreps-versions,
+  importlib-resources,
+  matplotlib,
+  nibabel,
+  nilearn,
+  nipype,
+  numpy,
+  pandas,
+  pybids,
+  pyyaml,
+  seaborn,
+  svgutils,
+  templateflow,
+  pytestCheckHook,
+  pytest-xdist,
+}:
+
+buildPythonPackage rec {
+  pname = "nireports";
+  version = "23.2.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "nipreps";
+    repo = "nireports";
+    rev = version;
+    hash = "sha256-kr6nWsCA4GcPLEYV/IPm0N3VRz+Mho209/iNVd+59Ik=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+    nipreps-versions
+  ];
+
+  dependencies = [
+    matplotlib
+    nibabel
+    nilearn
+    nipype
+    numpy
+    pandas
+    pybids
+    pyyaml
+    seaborn
+    svgutils
+    templateflow
+  ] ++ lib.optionals (pythonOlder "3.12") [
+    importlib-resources
+  ];
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeCheckInputs = [
+    matplotlib
+    pytestCheckHook
+    pytest-xdist
+  ];
+
+  pytestFlagsArray = [ "nireports" ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  disabledTests = [
+    # try to download data:
+    "test_cifti_surfaces_plot"
+    "test_mriqc_plot_mosaic"
+    # fails when run under pytest-xdist
+    "test_reportlets.py"
+  ];
+
+  pythonImportsCheck = [
+    "nireports"
+    "nireports.assembler"
+    "nireports.interfaces"
+    "nireports.reportlets"
+    "nireports.tools"
+  ];
+
+  meta = with lib; {
+    description = "The NiPreps Reporting and Visualization system - report templates and 'reportlets'";
+    homepage = "https://nireports.readthedocs.io";
+    changelog = "https://github.com/nipreps/nireports/blob/${src.rev}/CHANGES.rst";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 82f7c826c07c..213f5f17fb42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8834,6 +8834,8 @@ self: super: with self; {
     inherit (pkgs) which;
   };
 
+  nireports = callPackage ../development/python-modules/nireports { };
+
   nitime = callPackage ../development/python-modules/nitime { };
 
   nitpick = callPackage ../applications/version-management/nitpick { };
