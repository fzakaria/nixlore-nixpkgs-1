From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hankel: init at 1.2.2
Date: Mon, 08 Jul 2024 19:03:31 +0000
Message-ID: <325617.patch.d2391299f969@nixpkgs.nixlore.dev>
In-Reply-To: <325617@nixpkgs.nixlore.dev>
References: <325617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325617/commits/d2391299f969924d630478ab29de14bbbdec1f8e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hankel style fix
---
 .../python-modules/hankel/default.nix         | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/hankel/default.nix

diff --git a/pkgs/development/python-modules/hankel/default.nix b/pkgs/development/python-modules/hankel/default.nix
new file mode 100644
index 000000000000..ae04ed26f3c9
--- /dev/null
+++ b/pkgs/development/python-modules/hankel/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  mpmath,
+  numpy,
+  scipy,
+  pytestCheckHook,
+  pytest-xdist,
+}:
+
+buildPythonPackage rec {
+  pname = "hankel";
+  version = "1.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "steven-murray";
+    repo = "hankel";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/5PvbH8zz2siLS1YJYRSrl/Cpi0WToBu1TJhlek8VEE=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+  dependencies = [
+    mpmath
+    numpy
+    scipy
+  ];
+
+  pythonImportsCheck = [ "hankel" ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+  ];
+
+  meta = {
+    description = "Implementation of Ogata's (2005) method for Hankel transforms";
+    homepage = "https://github.com/steven-murray/hankel";
+    changelog = "https://github.com/steven-murray/hankel/${src.rev}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39b8b28be828..492a12b859bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5380,6 +5380,8 @@ self: super: with self; {
 
   handout = callPackage ../development/python-modules/handout { };
 
+  hankel = callPackage ../development/python-modules/hankel { };
+
   hap-python = callPackage ../development/python-modules/hap-python { };
 
   hass-nabucasa = callPackage ../development/python-modules/hass-nabucasa { };
