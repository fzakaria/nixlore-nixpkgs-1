From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Sat, 05 Apr 2025 08:30:30 +0000
Message-ID: <396255.patch.f1fc556927e7@nixpkgs.nixlore.dev>
In-Reply-To: <396255@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255/commits/f1fc556927e79f17963a49ed8d31327291bf4601
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-simple-blog/default.nix            | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-simple-blog/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
new file mode 100644
index 000000000000..db5af00385e0
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mkdocs,
+}:
+buildPythonPackage rec {
+  pname = "mkdocs-simple-blog";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "FernandoCelmer";
+    repo = "mkdocs-simple-blog";
+    tag = "v${version}";
+    hash = "sha256-pzoQb5cBzd7Gt2jbai4cr37i5n30y0lfaukhQETSsjA=";
+  };
+
+  dependencies = [
+    mkdocs
+  ];
+
+  # Add a postPatch phase to fix the module structure if needed
+  postPatch = ''
+    # Ensure the package is importable
+    if [ ! -d "mkdocs_simple_blog" ] && [ -d "mkdocs-simple-blog" ]; then
+      mv mkdocs-simple-blog mkdocs_simple_blog
+    fi
+
+    # Create an __init__.py if it doesn't exist
+    if [ ! -f "mkdocs_simple_blog/__init__.py" ]; then
+      touch mkdocs_simple_blog/__init__.py
+    fi
+  '';
+
+  # Since there are no tests in the repository, we can disable the test phase
+  # but still check that the module can be imported
+  doCheck = false;
+
+  pythonImportsCheck = [ "mkdocs_simple_blog" ];
+
+  meta = {
+    description = "A simple blog generator plugin for MkDocs";
+    homepage = "https://github.com/FernandoCelmer/mkdocs-simple-blog";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed1d4d7bc5dd..753ed89f8ff1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8814,6 +8814,8 @@ self: super: with self; {
 
   mkdocs-rss-plugin = callPackage ../development/python-modules/mkdocs-rss-plugin { };
 
+  mkdocs-simple-blog = callPackage ../development/python-modules/mkdocs-simple-blog { };
+
   mkdocs-swagger-ui-tag = callPackage ../development/python-modules/mkdocs-swagger-ui-tag { };
 
   mkdocstrings = callPackage ../development/python-modules/mkdocstrings { };
