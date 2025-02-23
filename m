From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.jinja2-humanize-extension: init at 0.4.0
Date: Sun, 23 Feb 2025 10:54:52 +0000
Message-ID: <384484.patch.aaa5a6f96bc5@nixpkgs.nixlore.dev>
In-Reply-To: <384484@nixpkgs.nixlore.dev>
References: <384484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384484/commits/aaa5a6f96bc50d2adfd70ae6ee0bf3615c27c6e7
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jinja2-humanize: add tests
---
 .../jinja2-humanize-extension/default.nix     | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/jinja2-humanize-extension/default.nix

diff --git a/pkgs/development/python-modules/jinja2-humanize-extension/default.nix b/pkgs/development/python-modules/jinja2-humanize-extension/default.nix
new file mode 100644
index 000000000000..03bc08cec638
--- /dev/null
+++ b/pkgs/development/python-modules/jinja2-humanize-extension/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  humanize,
+  jinja2,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "jinja2-humanize-extension";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "metwork-framework";
+    repo = "jinja2_humanize_extension";
+    tag = "v${version}";
+    hash = "sha256-bSSwPCPLIWIRhIgaSwHnVTj5mpvwn259GXYeGr5NHBQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    humanize
+    jinja2
+  ];
+
+  pythonImportsCheck = [
+    "jinja2_humanize_extension"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "A jinja2 extension to use humanize library inside jinja2 templates";
+    homepage = "https://github.com/metwork-framework/jinja2_humanize_extension";
+    changelog = "https://github.com/metwork-framework/jinja2_humanize_extension/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7bea2c22951..493b73f6c234 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6733,6 +6733,8 @@ self: super: with self; {
 
   jinja2-git = callPackage ../development/python-modules/jinja2-git { };
 
+  jinja2-humanize-extension = callPackage ../development/python-modules/jinja2-humanize-extension { };
+
   jinja2-pluralize = callPackage ../development/python-modules/jinja2-pluralize { };
 
   jinja2-strcase = callPackage ../development/python-modules/jinja2-strcase { };
