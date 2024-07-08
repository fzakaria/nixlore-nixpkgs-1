From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python311Packages.whey: init at 0.0.25
Date: Mon, 08 Jul 2024 11:31:17 +0000
Message-ID: <325516.patch.d7d8b0beca62@nixpkgs.nixlore.dev>
In-Reply-To: <325516@nixpkgs.nixlore.dev>
References: <325516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325516/commits/d7d8b0beca62abda057f6315932caee3093f19c1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/whey/default.nix           | 80 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/development/python-modules/whey/default.nix

diff --git a/pkgs/development/python-modules/whey/default.nix b/pkgs/development/python-modules/whey/default.nix
new file mode 100644
index 000000000000..1473288c67a1
--- /dev/null
+++ b/pkgs/development/python-modules/whey/default.nix
@@ -0,0 +1,80 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, setuptools
+, attrs
+, click
+, consolekit
+, dist-meta
+, dom-toml
+, domdf-python-tools
+, handy-archives
+, natsort
+, packaging
+, pyproject-parser
+, shippinglabel
+, docutils
+, editables
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "whey";
+  version = "0.0.25";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "repo-helper";
+    repo = "whey";
+    rev = "v${version}";
+    hash = "sha256-fJkqdhwdP0ewIyRGe7F+Ltk2njTds0sBJnBJT9QROqs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    attrs
+    click
+    consolekit
+    dist-meta
+    dom-toml
+    domdf-python-tools
+    handy-archives
+    natsort
+    packaging
+    pyproject-parser
+    shippinglabel
+  ];
+
+  passthru.optional-dependencies = {
+    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") passthru.optional-dependencies));
+    editable = [
+      editables
+    ];
+    readme = [
+      docutils
+      pyproject-parser
+    ];
+  };
+
+  pythonImportsCheck = [ "whey" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # requires coincidence which hasn't been packaged yet
+  doCheck = false;
+
+  meta = {
+    description = "A simple Python wheel builder for simple projects";
+    homepage = "https://github.com/repo-helper/whey";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3be919bd28e8..d209c569698d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16648,6 +16648,8 @@ self: super: with self; {
 
   whenever = callPackage ../development/python-modules/whenever { };
 
+  whey = callPackage ../development/python-modules/whey { };
+
   whichcraft = callPackage ../development/python-modules/whichcraft { };
 
   whirlpool-sixth-sense = callPackage ../development/python-modules/whirlpool-sixth-sense { };
