From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python311Packages.pyproject-parser: init at 0.9.1
Date: Mon, 08 Jul 2024 11:31:16 +0000
Message-ID: <325516.patch.a8a6857e2ed1@nixpkgs.nixlore.dev>
In-Reply-To: <325516@nixpkgs.nixlore.dev>
References: <325516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325516/commits/a8a6857e2ed18722546fdbd2e13f102300e2c256
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyproject-parser/default.nix              | 86 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyproject-parser/default.nix

diff --git a/pkgs/development/python-modules/pyproject-parser/default.nix b/pkgs/development/python-modules/pyproject-parser/default.nix
new file mode 100644
index 000000000000..065fa6484387
--- /dev/null
+++ b/pkgs/development/python-modules/pyproject-parser/default.nix
@@ -0,0 +1,86 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, setuptools
+, apeye-core
+, attrs
+, dom-toml
+, domdf-python-tools
+, natsort
+, packaging
+, shippinglabel
+, toml
+, tomli
+, typing-extensions
+, click
+, consolekit
+#, sdjson
+, docutils
+, readme-renderer
+, pytest-regressions
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "pyproject-parser";
+  version = "0.9.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "repo-helper";
+    repo = "pyproject-parser";
+    rev = "v${version}";
+    hash = "sha256-9poW60WTDPd573hVO1PF7WID/SbniQm3nWnL/cO7XNo=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    apeye-core
+    attrs
+    dom-toml
+    domdf-python-tools
+    natsort
+    packaging
+    shippinglabel
+    toml
+    typing-extensions
+  ] ++ lib.optionals (pythonOlder "3.11") [
+    tomli
+  ];
+
+  passthru.optional-dependencies = {
+    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") passthru.optional-dependencies));
+    cli = [
+      click
+      consolekit
+      #sdjson
+    ];
+    readme = [
+      docutils
+      readme-renderer
+    ];
+  };
+
+  pythonImportsCheck = [ "pyproject_parser" ];
+
+  nativeCheckInputs = [
+    pytest-regressions
+    pytestCheckHook
+  ];
+
+  # requires coincidence which hasn't been packaged yet
+  doCheck = false;
+
+  meta = {
+    description = "Parser for 'pyproject.toml'";
+    homepage = "https://github.com/repo-helper/pyproject-parser";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b23afb1aea58..3be919bd28e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9607,6 +9607,8 @@ self: super: with self; {
 
   pyproject-hooks = callPackage ../development/python-modules/pyproject-hooks { };
 
+  pyproject-parser = callPackage ../development/python-modules/pyproject-parser { };
+
   pypsrp = callPackage ../development/python-modules/pypsrp { };
 
   phpserialize = callPackage ../development/python-modules/phpserialize { };
