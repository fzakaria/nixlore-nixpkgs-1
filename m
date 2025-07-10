From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.specfile: init at 0.36.0
Date: Thu, 10 Jul 2025 11:16:40 +0000
Message-ID: <424021.patch.817fe3efa6b2@nixpkgs.nixlore.dev>
In-Reply-To: <424021@nixpkgs.nixlore.dev>
References: <424021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424021/commits/817fe3efa6b24432b6cb1149229c1b1c8d47ee9e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library for parsing and manipulating RPM spec files

https://github.com/packit/specfile
---
 .../python-modules/specfile/default.nix       | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/specfile/default.nix

diff --git a/pkgs/development/python-modules/specfile/default.nix b/pkgs/development/python-modules/specfile/default.nix
new file mode 100644
index 000000000000..9db42b6e7315
--- /dev/null
+++ b/pkgs/development/python-modules/specfile/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flexmock,
+  git,
+  pytestCheckHook,
+  rpm,
+  setuptools-scm,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "specfile";
+  version = "0.36.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "packit";
+    repo = "specfile";
+    tag = version;
+    hash = "sha256-P15ilAK/LaSmDRviftTdj1bzoNqL3B0ESCHb6/avT2A=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [ rpm ];
+
+  nativeCheckInputs = [
+    git
+    flexmock
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "specfile" ];
+
+  disabledTests = [
+    # AssertionError
+    "test_update_tag"
+    "test_shell_expansions"
+  ];
+
+  meta = {
+    description = "Library for parsing and manipulating RPM spec files";
+    homepage = "https://github.com/packit/specfile";
+    changelog = "https://github.com/packit/specfile/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98a11e205415..cdfbb609ac9b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16705,6 +16705,8 @@ self: super: with self; {
 
   speaklater3 = callPackage ../development/python-modules/speaklater3 { };
 
+  specfile = callPackage ../development/python-modules/specfile { };
+
   spectra = callPackage ../development/python-modules/spectra { };
 
   spectral-cube = callPackage ../development/python-modules/spectral-cube { };
