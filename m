From: "Andrei Lapshin" <alapshin@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python313Packages.tatsu-lts: init at 5.13.1
Date: Mon, 06 Jan 2025 20:10:19 +0000
Message-ID: <371541.patch.221f0cb01ee8@nixpkgs.nixlore.dev>
In-Reply-To: <371541@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541/commits/221f0cb01ee834a122a252ba97edc0d4b1ed060b
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tatsu-lts/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/tatsu-lts/default.nix

diff --git a/pkgs/development/python-modules/tatsu-lts/default.nix b/pkgs/development/python-modules/tatsu-lts/default.nix
new file mode 100644
index 000000000000..48c95206cb46
--- /dev/null
+++ b/pkgs/development/python-modules/tatsu-lts/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  colorama,
+  fetchFromGitHub,
+  pytestCheckHook,
+  regex,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "tatsu-lts";
+  version = "5.13.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dnicolodi";
+    repo = "TatSu-LTS";
+    tag = "v${version}-LTS";
+    hash = "sha256-cfGAWZDAnoD3ddhVIkOHyiv7gUDgnAWu1ZBvDEiQ2AQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colorama
+    regex
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "tatsu" ];
+
+  meta = {
+    description = "Generates Python parsers from grammars in a variation of EBNF";
+    longDescription = ''
+      TatSu (the successor to Grako) is a tool that takes grammars in a
+      variation of EBNF as input, and outputs memoizing (Packrat) PEG parsers in
+      Python.
+    '';
+    homepage = "https://tatsu.readthedocs.io/";
+    changelog = "https://github.com/dnicolodi/TatSu-LTS/releases/tag/${src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ alapshin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9612f532197d..75eb7acec0bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16065,6 +16065,8 @@ self: super: with self; {
 
   tatsu = callPackage ../development/python-modules/tatsu { };
 
+  tatsu-lts = callPackage ../development/python-modules/tatsu-lts { };
+
   taxi = callPackage ../development/python-modules/taxi { };
 
   taxii2-client = callPackage ../development/python-modules/taxii2-client { };
