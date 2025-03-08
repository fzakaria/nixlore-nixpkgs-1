From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python313Packages.hier-config: init at 3.2.2
Date: Sat, 08 Mar 2025 13:50:27 +0000
Message-ID: <388215.patch.cad01ebfeb21@nixpkgs.nixlore.dev>
In-Reply-To: <388215@nixpkgs.nixlore.dev>
References: <388215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388215/commits/cad01ebfeb2165d6f75a7fb697c2d43092de78da
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to handle hierarchical configurations

https://github.com/netdevops/hier_config
---
 .../python-modules/hier-config/default.nix    | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/hier-config/default.nix

diff --git a/pkgs/development/python-modules/hier-config/default.nix b/pkgs/development/python-modules/hier-config/default.nix
new file mode 100644
index 000000000000..15f980e1a36e
--- /dev/null
+++ b/pkgs/development/python-modules/hier-config/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pydantic,
+  pytestCheckHook,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "hier-config";
+  version = "3.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "netdevops";
+    repo = "hier_config";
+    tag = "v${version}";
+    hash = "sha256-3xSxzdIxoQgJtA3CX141jP2Zl2j8Dwfplv4JYpHpCdQ=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ pydantic ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "hier_config" ];
+
+  meta = {
+    description = "Module to handle hierarchical configurations";
+    homepage = "https://github.com/netdevops/hier_config";
+    changelog = "https://github.com/netdevops/hier_config/releases/tag/v${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83ea6631bbee..5db503d5a99d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6034,6 +6034,8 @@ self: super: with self; {
 
   hid-parser = callPackage ../development/python-modules/hid-parser { };
 
+  hier-config = callPackage ../development/python-modules/hier-config { };
+
   hieroglyph = callPackage ../development/python-modules/hieroglyph { };
 
   hijri-converter = callPackage ../development/python-modules/hijri-converter { };
