From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mkdocs-markmap: init at 2.5.2
Date: Thu, 10 Apr 2025 14:04:09 +0000
Message-ID: <397684.patch.25672c5fd7eb@nixpkgs.nixlore.dev>
In-Reply-To: <397684@nixpkgs.nixlore.dev>
References: <397684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397684/commits/25672c5fd7ebe5706799030e1758fb18981f2973
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-markmap/default.nix | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-markmap/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-markmap/default.nix b/pkgs/development/python-modules/mkdocs-markmap/default.nix
new file mode 100644
index 000000000000..115eb1767908
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-markmap/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  attrs,
+  beautifulsoup4,
+  mkdocs,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-markmap";
+  version = "2.5.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "markmap";
+    repo = "mkdocs_markmap";
+    tag = "v${version}";
+    hash = "sha256-jC0MgN0CM8VmUR9NYVM5P6J+f8Qplg1DDal7i246slM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    attrs
+    beautifulsoup4
+    mkdocs
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "mkdocs_markmap"
+  ];
+
+  # No tests available
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/markmap/mkdocs_markmap/releases/tag/v${version}";
+    description = "MkDocs plugin and extension to create mindmaps from markdown using markmap";
+    homepage = "https://github.com/markmap/mkdocs_markmap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b2af8277fcf..401cb7e6d970 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8815,6 +8815,8 @@ self: super: with self; {
 
   mkdocs-macros = callPackage ../development/python-modules/mkdocs-macros { };
 
+  mkdocs-markmap = callPackage ../development/python-modules/mkdocs-markmap { };
+
   mkdocs-material = callPackage ../development/python-modules/mkdocs-material { };
 
   mkdocs-material-extensions =
