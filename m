From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.punpy: init at 1.1.0
Date: Mon, 23 Jun 2025 14:21:51 +0000
Message-ID: <419282.patch.4af79367d775@nixpkgs.nixlore.dev>
In-Reply-To: <419282@nixpkgs.nixlore.dev>
References: <419282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419282/commits/4af79367d775f0cf64a6c101e11b41a287a03e84
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/punpy/default.nix          | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/punpy/default.nix

diff --git a/pkgs/development/python-modules/punpy/default.nix b/pkgs/development/python-modules/punpy/default.nix
new file mode 100644
index 000000000000..c22e3b87f5a2
--- /dev/null
+++ b/pkgs/development/python-modules/punpy/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  comet-maths,
+  obsarray,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "punpy";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "comet-toolkit";
+    repo = "punpy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-696Q34hwBhOP7hHQ5bDizmLSRBTHsVdqb65K7+6Y7PE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  # https://github.com/comet-toolkit/obsarray/issues/37#issuecomment-6465469822
+  preBuild = ''
+    substituteInPlace punpy/_version.py \
+      --replace-fail "1.0.8" "1.1.0"
+  '';
+
+  dependencies = [
+    comet-maths
+    obsarray
+  ];
+
+  pythonImportsCheck = [
+    "punpy"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Propagating UNcertainties in PYthon";
+    homepage = "https://punpy.readthedocs.io/";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cee725f8cf34..5b5bb9f97bff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14338,6 +14338,8 @@ self: super: with self; {
 
   pulumiverse-talos = pkgs.pulumiPackages.pulumiverse-talos.sdks.python;
 
+  punpy = callPackage ../development/python-modules/punpy { };
+
   pure-cdb = callPackage ../development/python-modules/pure-cdb { };
 
   pure-eval = callPackage ../development/python-modules/pure-eval { };
