From: "Stephen D" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cusfpredict: init at 0.2.1
Date: Sat, 19 Apr 2025 14:29:06 +0000
Message-ID: <400088.patch.1927f4bc63aa@nixpkgs.nixlore.dev>
In-Reply-To: <400088@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088/commits/1927f4bc63aa3d26128786bcf094bf2d172bf60b
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chasemapper/package.nix       | 27 +++++++++++++
 .../python-modules/cusfpredict/default.nix    | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ch/chasemapper/package.nix
 create mode 100644 pkgs/development/python-modules/cusfpredict/default.nix

diff --git a/pkgs/by-name/ch/chasemapper/package.nix b/pkgs/by-name/ch/chasemapper/package.nix
new file mode 100644
index 000000000000..7874097a1c9c
--- /dev/null
+++ b/pkgs/by-name/ch/chasemapper/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "chasemapper";
+  version = "1.5.3";
+
+  src = fetchFromGithub {
+    owner = "projecthorus";
+    repo = "chasemapper";
+    rev = "v${version}";
+    hash = "";
+  };
+
+  vendorHash = "";
+
+  meta = {
+    description = "Browser-based HAB chase map";
+    homepage = "https://github.com/projecthorus/chasemapper";
+    license = lib.licenses.gpl3;
+    mainProgram = "chasemapper";
+    maintainers = with lib.maintainers; [ scd31 ];
+  };
+}
diff --git a/pkgs/development/python-modules/cusfpredict/default.nix b/pkgs/development/python-modules/cusfpredict/default.nix
new file mode 100644
index 000000000000..202be4d7371c
--- /dev/null
+++ b/pkgs/development/python-modules/cusfpredict/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  deprecated,
+  hopcroftkarp,
+  joblib,
+  matplotlib,
+  numpy,
+  scikit-learn,
+  scipy,
+  pytestCheckHook,
+  pythonAtLeast,
+  pythonOlder,
+}:
+buildPythonPackage rec {
+  pname = "cusfpredict";
+  version = "0.2.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "darksidelemm";
+    repo = "cusf_predictor_wrapper";
+    rev = "f4352834a037e3e2bf01a3fd7d5a25aa482e27c6";
+    hash = "sha256-C8/5x8tim6s0hWgCC7LpN1hesdVME5kpQFqDTEyXHtg=";
+  };
+
+  doCheck = false; # No tests available
+
+  pythonImportsCheck = [ "cusfpredict" ];
+
+  meta = {
+    description = "CUSF standalone predictor - Python wrapper";
+    homepage = "https://github.com/darksidelemm/cusf_predictor_wrapper";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ scd31 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 725886628211..49a2efe02bd0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3038,6 +3038,8 @@ self: super: with self; {
 
   curvefitgui = callPackage ../development/python-modules/curvefitgui { };
 
+  cusfpredict = callPackage ../development/python-modules/cusfpredict { };
+
   customtkinter = callPackage ../development/python-modules/customtkinter { };
 
   cvelib = callPackage ../development/python-modules/cvelib { };
