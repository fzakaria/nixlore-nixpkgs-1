From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/34] python3Packages.tyro: init at 0.8.14
Date: Sat, 09 Nov 2024 20:02:18 +0000
Message-ID: <354836.patch.92aa7ca01481@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/92aa7ca014817358c361f6a9ed536fe3c6351329
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tyro/default.nix           | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/tyro/default.nix

diff --git a/pkgs/development/python-modules/tyro/default.nix b/pkgs/development/python-modules/tyro/default.nix
new file mode 100644
index 000000000000..8a5ef0dc4ee0
--- /dev/null
+++ b/pkgs/development/python-modules/tyro/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  setuptools,
+  docstring-parser,
+  typing-extensions,
+  colorama,
+  rich,
+  shtab,
+  pytestCheckHook,
+  pyyaml,
+  frozendict,
+  omegaconf,
+  attrs,
+  torch,
+  numpy,
+  pydantic,
+  jax,
+  flax,
+}:
+
+buildPythonPackage rec {
+  pname = "tyro";
+  version = "0.8.14";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "brentyi";
+    repo = "tyro";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ipkAgeHvKDbprRPNIC8XQtEi7TNo0rXgjs9TyM7mjPg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [ "docstring-parser" ];
+
+  dependencies = [
+    docstring-parser
+    typing-extensions
+    colorama
+    rich
+    shtab
+  ];
+
+  # torch and such are currently only supported on 3.11 and below.
+  doCheck = pythonOlder "3.12";
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyyaml
+    frozendict
+    omegaconf
+    attrs
+    torch
+    numpy
+    pydantic
+    jax
+    flax
+  ];
+
+  pythonImportsCheck = [ "tyro" ];
+
+  meta = {
+    changelog = "https://github.com/brentyi/tyro/releases/tag/v${version}";
+    description = "CLI interfaces & config objects, from types";
+    homepage = "https://brentyi.github.io/tyro/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e51891aa3c6..c211de563e0a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17374,6 +17374,8 @@ self: super: with self; {
 
   typogrify = callPackage ../development/python-modules/typogrify { };
 
+  tyro = callPackage ../development/python-modules/tyro { };
+
   tzdata = callPackage ../development/python-modules/tzdata { };
 
   tzlocal = callPackage ../development/python-modules/tzlocal { };
