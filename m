From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkdocs-print-site-plugin: init at 2.6.0
Date: Fri, 06 Sep 2024 18:49:25 +0000
Message-ID: <340163.patch.7723e827091f@nixpkgs.nixlore.dev>
In-Reply-To: <340163@nixpkgs.nixlore.dev>
References: <340163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340163/commits/7723e827091fdbe5aa4a440bfb9cc59f68bdf556
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-print-site-plugin/default.nix      | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-print-site-plugin/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-print-site-plugin/default.nix b/pkgs/development/python-modules/mkdocs-print-site-plugin/default.nix
new file mode 100644
index 000000000000..b41e146457b1
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-print-site-plugin/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  mkdocs,
+  mkdocs-material,
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-print-site-plugin";
+  version = "2.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "timvink";
+    repo = "mkdocs-print-site-plugin";
+    rev = "v${version}";
+    hash = "sha256-o0VOvm/KVTD7/1RQpLUSVZj8MdhFLSOh2y8gpmsM2KY=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    mkdocs
+    mkdocs-material
+  ];
+
+  meta = with lib; {
+    description = "MkDocs Plugin that adds an additional page that combines all pages, allowing easy exports to PDF and standalone HTML.";
+    homepage = "https://timvink.github.io/mkdocs-print-site-plugin/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ eliandoran ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a9231aecd6e8..e971713708c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7968,6 +7968,8 @@ self: super: with self; {
 
   mkdocs-minify-plugin = callPackage ../development/python-modules/mkdocs-minify-plugin { };
 
+  mkdocs-print-site-plugin = callPackage ../development/python-modules/mkdocs-print-site-plugin { };
+
   mkdocs-redirects = callPackage ../development/python-modules/mkdocs-redirects { };
 
   mkdocs-redoc-tag = callPackage ../development/python-modules/mkdocs-redoc-tag { };
