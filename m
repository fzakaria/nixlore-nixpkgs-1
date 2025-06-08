From: "nothingnesses" <18732253+nothingnesses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] subtitle-parser: init at version 2.0.1
Date: Sun, 08 Jun 2025 16:35:20 +0000
Message-ID: <415063.patch.1e876541a85b@nixpkgs.nixlore.dev>
In-Reply-To: <415063@nixpkgs.nixlore.dev>
References: <415063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415063/commits/1e876541a85b986a46a187648a6a18fe4b7c6dda
X-GitHub-Login: nothingnesses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../subtitle-parser/default.nix               | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/subtitle-parser/default.nix

diff --git a/pkgs/development/python-modules/subtitle-parser/default.nix b/pkgs/development/python-modules/subtitle-parser/default.nix
new file mode 100644
index 000000000000..95405f31ed55
--- /dev/null
+++ b/pkgs/development/python-modules/subtitle-parser/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  chardet,
+  pytestCheckHook,
+}:
+let
+  version = "2.0.1";
+in
+buildPythonPackage {
+  inherit version;
+  pname = "subtitle-parser";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "remram44";
+    repo = "subtitle-parser";
+    tag = "v${version}";
+    hash = "sha256-uqMedb/WSUaXUHccNTiin3S7V5dDMEaAxla/evIKU1E=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    chardet
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    "tests.py"
+  ];
+
+  pythonImportsCheck = [ "subtitle_parser" ];
+
+  meta = {
+    homepage = "https://github.com/remram44/subtitle-parser";
+    changelog = "https://raw.githubusercontent.com/remram44/subtitle-parser/refs/tags/v${version}/CHANGELOG.md";
+    description = "Parser for SRT and WebVTT subtitle files";
+    longDescription = "This is a simple Python library for parsing subtitle files in SRT or WebVTT format.";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 67816e883f4d..0b336ba854e7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18691,6 +18691,8 @@ self: super: with self; {
 
   subprocess-tee = callPackage ../development/python-modules/subprocess-tee { };
 
+  subtitle-parser = callPackage ../development/python-modules/subtitle-parser { };
+
   subunit = callPackage ../development/python-modules/subunit {
     inherit (pkgs) subunit cppunit check;
   };
