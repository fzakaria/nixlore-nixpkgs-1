From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages: dash-bootstrap-templates: init at 1.3.0
Date: Thu, 13 Feb 2025 05:33:06 +0000
Message-ID: <381652.patch.b99fa6e0290e@nixpkgs.nixlore.dev>
In-Reply-To: <381652@nixpkgs.nixlore.dev>
References: <381652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381652/commits/b99fa6e0290e4d50d491e037930bd8d469655bc1
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces a collection of 52 Plotly figure templates with a
Bootstrap theme. Two theme switch components. Stylesheet to apply
Bootstrap themes to Plotly Dash components.

It is the last 1.x version. The recently released 2.x version is only
compatible with Plotly 6, while everything in nixpkgs currently still
uses Plotly 5.
---
 .../dash-bootstrap-templates/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/dash-bootstrap-templates/default.nix

diff --git a/pkgs/development/python-modules/dash-bootstrap-templates/default.nix b/pkgs/development/python-modules/dash-bootstrap-templates/default.nix
new file mode 100644
index 000000000000..29457bf57494
--- /dev/null
+++ b/pkgs/development/python-modules/dash-bootstrap-templates/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  dash,
+  dash-bootstrap-components,
+  numpy,
+}:
+
+buildPythonPackage rec {
+  pname = "dash-bootstrap-templates";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AnnMarieW";
+    repo = "dash-bootstrap-templates";
+    rev = "V${version}";
+    hash = "sha256-dbXqqncxfIZ6traVQ2a/2E1Co4MVdoiU8ox6nBnqviE=";
+  };
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    dash
+    dash-bootstrap-components
+    numpy
+  ];
+
+  pythonImportsCheck = [ "dash_bootstrap_templates" ];
+
+  # There are no tests.
+  doCheck = false;
+
+  meta = {
+    description = "A collection of 52 Plotly figure templates with a Bootstrap theme";
+    homepage = "https://github.com/AnnMarieW/dash-bootstrap-templates";
+    changelog = "https://github.com/AnnMarieW/dash-bootstrap-templates/releases/tag/V${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ flokli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b98d245a8297..284cd9cfa267 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2949,6 +2949,8 @@ self: super: with self; {
 
   dash-bootstrap-components = callPackage ../development/python-modules/dash-bootstrap-components { };
 
+  dash-bootstrap-templates = callPackage ../development/python-modules/dash-bootstrap-templates { };
+
   dash-core-components = callPackage ../development/python-modules/dash-core-components { };
 
   dash-html-components = callPackage ../development/python-modules/dash-html-components { };
