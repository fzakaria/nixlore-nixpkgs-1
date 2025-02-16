From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.symfc: init at 1.0.1
Date: Sun, 16 Feb 2025 18:30:33 +0000
Message-ID: <382633.patch.f5615c1eb0c2@nixpkgs.nixlore.dev>
In-Reply-To: <382633@nixpkgs.nixlore.dev>
References: <382633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382633/commits/f5615c1eb0c292836c211eeed56f4952dd6f35d0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/symfc/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/symfc/default.nix

diff --git a/pkgs/development/python-modules/symfc/default.nix b/pkgs/development/python-modules/symfc/default.nix
new file mode 100644
index 000000000000..ce8f4cd947bb
--- /dev/null
+++ b/pkgs/development/python-modules/symfc/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  numpy,
+  scipy,
+  spglib,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "symfc";
+  version = "1.3.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "symfc";
+    repo = "symfc";
+    tag = "v${version}";
+    hash = "sha256-ec/HFs3txVtu46llTmcfDF8j0+mTkozdu7+RsZXaAGE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+    spglib
+  ];
+
+  pythonImportsCheck = [
+    "symfc"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Generate symmetrized force constants";
+    homepage = "https://github.com/symfc/symfc";
+    changelog = "https://github.com/symfc/symfc/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dddf89675f97..f95226f17c0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15943,6 +15943,8 @@ self: super: with self; {
     inherit (pkgs) symengine;
   };
 
+  symfc = callPackage ../development/python-modules/symfc { };
+
   sympy = callPackage ../development/python-modules/sympy { };
 
   symspellpy = callPackage ../development/python-modules/symspellpy { };
