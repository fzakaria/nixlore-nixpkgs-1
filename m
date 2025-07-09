From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.color-parser-py: init at 0.1.6
Date: Wed, 09 Jul 2025 02:15:26 +0000
Message-ID: <423682.patch.69fd2399508e@nixpkgs.nixlore.dev>
In-Reply-To: <423682@nixpkgs.nixlore.dev>
References: <423682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423682/commits/69fd2399508ece1d0112a3c3244fb96740c99eaf
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../color-parser-py/default.nix               | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/color-parser-py/default.nix

diff --git a/pkgs/development/python-modules/color-parser-py/default.nix b/pkgs/development/python-modules/color-parser-py/default.nix
new file mode 100644
index 000000000000..9f4ae2bc0b00
--- /dev/null
+++ b/pkgs/development/python-modules/color-parser-py/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "color-parser-py";
+  version = "0.1.6";
+  pyproject = true;
+
+  # PyPI has Cargo.lock
+  src = fetchPypi {
+    pname = "color_parser_py";
+    inherit version;
+    hash = "sha256-m1qhVAwQNtCwz+DLSAdfKhzkohMLMjvPHxynKhlJfN8=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-tKXA6sd5gLCJUaqxzFcZ3lePK41Wk2TbLp0HXBacOyo=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "color_parser_py" ];
+
+  # Support newer python versions
+  env.PYO3_USE_ABI3_FORWARD_COMPATIBILITY = true;
+
+  meta = {
+    description = "Python bindings for color parsing and conversion";
+    homepage = "https://github.com/rusiaaman/color-parser-py";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aleksana ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3aa1ac9f8bfd..bc4dd421582f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2761,6 +2761,8 @@ self: super: with self; {
 
   color-operations = callPackage ../development/python-modules/color-operations { };
 
+  color-parser-py = callPackage ../development/python-modules/color-parser-py { };
+
   colorama = callPackage ../development/python-modules/colorama { };
 
   colorcet = callPackage ../development/python-modules/colorcet { };
