From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.vbuild: init at 0.8.2
Date: Tue, 29 Oct 2024 20:52:54 +0000
Message-ID: <352189.patch.0b09ff1954bb@nixpkgs.nixlore.dev>
In-Reply-To: <352189@nixpkgs.nixlore.dev>
References: <352189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352189/commits/0b09ff1954bbe9bcb899ec796c1550e927902c51
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to compile your VueJS components to standalone HTML/JS/CSS

https://github.com/manatlan/vbuild
---
 .../python-modules/vbuild/default.nix         | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/vbuild/default.nix

diff --git a/pkgs/development/python-modules/vbuild/default.nix b/pkgs/development/python-modules/vbuild/default.nix
new file mode 100644
index 000000000000..12358ac9c3d6
--- /dev/null
+++ b/pkgs/development/python-modules/vbuild/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pscript,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "vbuild";
+  version = "0.8.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "manatlan";
+    repo = "vbuild";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-p9v1FiYn0cI+f/25hvjwm7eb1GqxXvNnmXBGwZe9fk0=";
+  };
+
+  postPatch = ''
+    # Switch to poetry-core, patch can't be applied, https://github.com/manatlan/vbuild/pull/12
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${version}"' \
+      --replace-fail 'requires = ["poetry>=0.12"]' 'requires = ["poetry-core>=1.0.0"]' \
+      --replace-fail 'build-backend = "poetry.masonry.api"' 'build-backend = "poetry.core.masonry.api"'
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ pscript ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "vbuild" ];
+
+  disabledTests = [
+    # Tests require network access
+    "test_min"
+    "test_pycomp_onlineClosurable"
+  ];
+
+  meta = {
+    description = "Module to compile your VueJS components to standalone HTML/JS/CSS";
+    homepage = "https://github.com/manatlan/vbuild";
+    changelog = "https://github.com/manatlan/vbuild/blob/${src.rev}/changelog.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 051fead9ec4d..1593aecb821f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17214,6 +17214,8 @@ self: super: with self; {
 
   vat-moss = callPackage ../development/python-modules/vat-moss { };
 
+  vbuild = callPackage ../development/python-modules/vbuild { };
+
   vcard = callPackage ../development/python-modules/vcard { };
 
   vcrpy = callPackage ../development/python-modules/vcrpy { };
