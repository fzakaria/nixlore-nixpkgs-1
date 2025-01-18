From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mpl-typst: init at 0.1.0
Date: Sat, 18 Jan 2025 10:07:59 +0000
Message-ID: <374768.patch.fe5b3e767c63@nixpkgs.nixlore.dev>
In-Reply-To: <374768@nixpkgs.nixlore.dev>
References: <374768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374768/commits/fe5b3e767c6387632c729bcb523ec8ff62c0856f
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python312Packages.mpl-typst: remove numpy dependency
---
 .../python-modules/mpl-typst/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/mpl-typst/default.nix

diff --git a/pkgs/development/python-modules/mpl-typst/default.nix b/pkgs/development/python-modules/mpl-typst/default.nix
new file mode 100644
index 000000000000..040807fde8cd
--- /dev/null
+++ b/pkgs/development/python-modules/mpl-typst/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  matplotlib,
+  numpy,
+  pytestCheckHook,
+  pillow,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "mpl-typst";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "daskol";
+    repo = "mpl-typst";
+    tag = "v${version}";
+    hash = "sha256-Pm5z4tkpgwjYtpBh9+AJWlsHl7HNGxyftfaNSwQDpdk=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    matplotlib
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pillow
+    numpy
+  ];
+
+  pythonImportsCheck = [
+    "mpl_typst"
+    "mpl_typst.as_default"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Typst backend for matplotlib";
+    homepage = "https://github.com/daskol/mpl-typst";
+    changelog = "https://github.com/daskol/mpl-typst/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ genga898 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28a3a37924f0..1cb5eb65b2ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8499,6 +8499,8 @@ self: super: with self; {
 
   mpl-scatter-density = callPackage ../development/python-modules/mpl-scatter-density { };
 
+  mpl-typst = callPackage ../development/python-modules/mpl-typst { };
+
   mpmath = callPackage ../development/python-modules/mpmath { };
 
   mpris-server = callPackage ../development/python-modules/mpris-server { };
