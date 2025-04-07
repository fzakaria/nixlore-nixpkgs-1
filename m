From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Mon, 07 Apr 2025 07:36:47 +0000
Message-ID: <396753.patch.88fbfdc07605@nixpkgs.nixlore.dev>
In-Reply-To: <396753@nixpkgs.nixlore.dev>
References: <396753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396753/commits/88fbfdc076053a8b79dd8d24b8b73f7e1703360d
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-simple-blog/default.nix            | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-simple-blog/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
new file mode 100644
index 000000000000..2ca00316fd64
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mkdocs,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "mkdocs-simple-blog";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FernandoCelmer";
+    repo = "mkdocs-simple-blog";
+    tag = "v${version}";
+    hash = "sha256-pzoQb5cBzd7Gt2jbai4cr37i5n30y0lfaukhQETSsjA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    mkdocs
+  ];
+
+  # This package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "mkdocs_simple_blog" ];
+
+  meta = {
+    description = "Simple blog generator plugin for MkDocs";
+    homepage = "https://fernandocelmer.github.io/mkdocs-simple-blog/";
+    changelog = "https://github.com/FernandoCelmer/mkdocs-simple-blog/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index faf0040093ef..aca97c81c50e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9112,6 +9112,8 @@ self: super: with self; {
 
   mkdocs-rss-plugin = callPackage ../development/python-modules/mkdocs-rss-plugin { };
 
+  mkdocs-simple-blog = callPackage ../development/python-modules/mkdocs-simple-blog { };
+
   mkdocs-swagger-ui-tag = callPackage ../development/python-modules/mkdocs-swagger-ui-tag { };
 
   mkdocstrings = callPackage ../development/python-modules/mkdocstrings { };
