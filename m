From: "Edmund Miller" <git@edmundmiller.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python31{1,2}Packages.nf-core: init at 2.12
Date: Mon, 05 Feb 2024 14:12:13 +0000
Message-ID: <286496.patch.9522662d2d4e@nixpkgs.nixlore.dev>
In-Reply-To: <286496@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496/commits/9522662d2d4e13e8357b6c23649fcac14387d97b
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add missing dependencies
switch to Python package
add setuptools
---
 pkgs/by-name/nf/nf-core/package.nix           |  3 +
 .../python-modules/nf-core/default.nix        | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/nf/nf-core/package.nix
 create mode 100644 pkgs/development/python-modules/nf-core/default.nix

diff --git a/pkgs/by-name/nf/nf-core/package.nix b/pkgs/by-name/nf/nf-core/package.nix
new file mode 100644
index 000000000000..cacb9cb7489c
--- /dev/null
+++ b/pkgs/by-name/nf/nf-core/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.nf-core
diff --git a/pkgs/development/python-modules/nf-core/default.nix b/pkgs/development/python-modules/nf-core/default.nix
new file mode 100644
index 000000000000..a1b48b766357
--- /dev/null
+++ b/pkgs/development/python-modules/nf-core/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  click,
+  filetype,
+  gitpython,
+  jinja2,
+  jsonschema,
+  markdown,
+  packaging,
+  pdiff,
+  pillow,
+  pre-commit,
+  prompt-toolkit,
+  pytest,
+  pytest-workflow,
+  pyyaml,
+  questionary,
+  requests,
+  requests-cache,
+  rich,
+  rich-click,
+  tabulate,
+  trogon,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "nf-core";
+  version = "2.12.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nf-core";
+    repo = "tools";
+    rev = version;
+    hash = "sha256-LuJm6/v/RFQ999U0LznzsMp3Hnxi3r5cl2iOZ2BtnKE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
+    filetype
+    gitpython
+    jinja2
+    jsonschema
+    markdown
+    packaging
+    pdiff
+    pillow
+    pre-commit
+    prompt-toolkit
+    pytest
+    pytest-workflow
+    pyyaml
+    questionary
+    requests
+    requests-cache
+    rich
+    rich-click
+    setuptools
+    tabulate
+    trogon
+  ];
+
+  # NOTE Not going to support as it would require packaging up 10+ additional
+  # packages and is a niche feature nf-core plans on dropping support for
+  pythonRemoveDeps = [ "refgenie" ];
+
+  pythonImportsCheck = [ "nf_core" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Python package with helper tools for the nf-core community";
+    homepage = "https://nf-co.re/tools";
+    changelog = "https://github.com/nf-core/tools/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ edmundmiller ];
+    mainProgram = "nf-core";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a43dedbbff29..0b0af4afe311 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9056,6 +9056,8 @@ self: super: with self; {
 
   nextdns = callPackage ../development/python-modules/nextdns { };
 
+  nf-core = callPackage ../development/python-modules/nf-core { };
+
   nfcpy = callPackage ../development/python-modules/nfcpy { };
 
   nftables = callPackage ../os-specific/linux/nftables/python.nix {
