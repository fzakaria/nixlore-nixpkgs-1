From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312.pkgs.numbagg: init at 0.9.0
Date: Mon, 12 May 2025 22:17:02 +0000
Message-ID: <406597.patch.6b4039b39ad5@nixpkgs.nixlore.dev>
In-Reply-To: <406597@nixpkgs.nixlore.dev>
References: <406597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406597/commits/6b4039b39ad5d77eb2f379755cb6fcfdb4c86ddc
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numbagg/default.nix        | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/numbagg/default.nix

diff --git a/pkgs/development/python-modules/numbagg/default.nix b/pkgs/development/python-modules/numbagg/default.nix
new file mode 100644
index 000000000000..a84baf2107c2
--- /dev/null
+++ b/pkgs/development/python-modules/numbagg/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  numba,
+  numpy,
+
+  # tests
+  pytestCheckHook,
+  bottleneck,
+  hypothesis,
+  pandas,
+  pytest-benchmark,
+  tabulate,
+}:
+
+buildPythonPackage rec {
+  version = "0.9.0";
+  pname = "numbagg";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "numbagg";
+    repo = "numbagg";
+    tag = "v${version}";
+    hash = "sha256-BuD5hjAd++pW4pEQyl0UP9gd3J8SjJirtpxVE53BLpM=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    numpy
+    numba
+  ];
+
+  pythonImportsCheck = [ "numbagg" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+
+    pandas
+    bottleneck
+    hypothesis
+    tabulate
+    pytest-benchmark
+  ];
+
+  meta = {
+    description = "Fast N-dimensional aggregation functions with Numba";
+    homepage = "https://github.com/numbagg/numbagg";
+    changelog = "https://github.com/numbagg/numbagg/releases/tag/${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ flokli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ddfa14cb224..b57b65b78a53 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10111,6 +10111,8 @@ self: super: with self; {
 
   numbaWithCuda = self.numba.override { cudaSupport = true; };
 
+  numbagg = callPackage ../development/python-modules/numbagg { };
+
   numcodecs = callPackage ../development/python-modules/numcodecs { };
 
   numdifftools = callPackage ../development/python-modules/numdifftools { };
