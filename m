From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python311Packages.enum-tools: init at 0.11.0
Date: Mon, 08 Jul 2024 11:31:18 +0000
Message-ID: <325516.patch.800ed480cfb1@nixpkgs.nixlore.dev>
In-Reply-To: <325516@nixpkgs.nixlore.dev>
References: <325516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325516/commits/800ed480cfb1ae4724c375bb85d0313de6315351
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/enum-tools/default.nix     | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/enum-tools/default.nix

diff --git a/pkgs/development/python-modules/enum-tools/default.nix b/pkgs/development/python-modules/enum-tools/default.nix
new file mode 100644
index 000000000000..ca870bee924e
--- /dev/null
+++ b/pkgs/development/python-modules/enum-tools/default.nix
@@ -0,0 +1,61 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, whey
+, pygments
+, typing-extensions
+, sphinx
+#, sphinx-jinja2-compat
+#, sphinx-toolbox
+, beautifulsoup4
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "enum-tools";
+  version = "0.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "domdfcoding";
+    repo = "enum_tools";
+    rev = "v${version}";
+    hash = "sha256-D5xMIcryOCtydfgNkEDFhsBSzbIuozGd5bZls9DAwaE=";
+  };
+
+  build-system = [
+    whey
+  ];
+
+  dependencies = [
+    pygments
+    typing-extensions
+  ];
+
+  passthru.optional-dependencies = {
+    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") passthru.optional-dependencies));
+    sphinx = [
+      sphinx
+      #sphinx-jinja2-compat
+      #sphinx-toolbox
+    ];
+  };
+
+  pythonImportsCheck = [ "enum_tools" ];
+
+  nativeCheckInputs = [
+    beautifulsoup4
+    pytestCheckHook
+    sphinx
+  ];
+
+  # requires coincidence which hasn't been packaged yet
+  doCheck = false;
+
+  meta = {
+    description = "Tools to expand Python's enum module";
+    homepage = "https://github.com/domdfcoding/enum_tools";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d209c569698d..73ef4a43e569 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3795,6 +3795,8 @@ self: super: with self; {
 
   enum-compat = callPackage ../development/python-modules/enum-compat { };
 
+  enum-tools = callPackage ../development/python-modules/enum-tools { };
+
   env-canada = callPackage ../development/python-modules/env-canada { };
 
   environmental-override = callPackage ../development/python-modules/environmental-override { };
