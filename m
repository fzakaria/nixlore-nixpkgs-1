From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.sphinx-bootstrap-theme: init at 0.8.1
Date: Mon, 30 Jun 2025 01:07:53 +0000
Message-ID: <421149.patch.a5bc7ecec71e@nixpkgs.nixlore.dev>
In-Reply-To: <421149@nixpkgs.nixlore.dev>
References: <421149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421149/commits/a5bc7ecec71ebcac41c22bcf3b1e28ed16f5b351
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-bootstrap-theme/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-bootstrap-theme/default.nix

diff --git a/pkgs/development/python-modules/sphinx-bootstrap-theme/default.nix b/pkgs/development/python-modules/sphinx-bootstrap-theme/default.nix
new file mode 100644
index 000000000000..c9a55460727b
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-bootstrap-theme/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  sphinx,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-bootstrap-theme";
+  version = "0.8.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ryan-roemer";
+    repo = "sphinx-bootstrap-theme";
+    tag = "v${version}";
+    hash = "sha256-T9quULA7cY+DtV74x3F7rIFxkljVndoSYC+nGF9m3Vk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    sphinx
+  ];
+
+  pythonImportsCheck = [ "sphinx_bootstrap_theme" ];
+
+  meta = {
+    homepage = "https://github.com/ryan-roemer/sphinx-bootstrap-theme";
+    description = "Sphinx theme that integrates the Bootstrap CSS / JavaScript framework";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kaction ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d3262b216a4..a42aaf0e9da8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16682,6 +16682,8 @@ self: super: with self; {
 
   sphinx-book-theme = callPackage ../development/python-modules/sphinx-book-theme { };
 
+  sphinx-bootstrap-theme = callPackage ../development/python-modules/sphinx-bootstrap-theme { };
+
   sphinx-click = callPackage ../development/python-modules/sphinx-click { };
 
   sphinx-codeautolink = callPackage ../development/python-modules/sphinx-codeautolink { };
