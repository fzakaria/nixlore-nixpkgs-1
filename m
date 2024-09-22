From: "Luka Leer" <luka.leer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.mkdocs-material-insiders: init at 9.5.36-insiders-4.53.13
Date: Sun, 22 Sep 2024 19:21:06 +0000
Message-ID: <343788.patch.b30ee2467274@nixpkgs.nixlore.dev>
In-Reply-To: <343788@nixpkgs.nixlore.dev>
References: <343788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343788/commits/b30ee246727486f44936130658a93fae6f7f4d8d
X-GitHub-Login: mahtaran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Luka Leer <luka.leer@gmail.com>
---
 .../mkdocs-material-insiders/default.nix      | 103 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-material-insiders/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-material-insiders/default.nix b/pkgs/development/python-modules/mkdocs-material-insiders/default.nix
new file mode 100644
index 000000000000..7fb89f3c0ac1
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-material-insiders/default.nix
@@ -0,0 +1,103 @@
+{
+  # Evaluation
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonAtLeast,
+
+  # Build
+  hatchling,
+  hatch-requirements-txt,
+  hatch-nodejs-version,
+  trove-classifiers,
+
+  # Dependencies
+  jinja2,
+  markdown,
+  mkdocs,
+  mkdocs-material-extensions,
+  pygments,
+  pymdown-extensions,
+  babel,
+  colorama,
+  mergedeep,
+  paginate,
+  regex,
+  requests,
+
+  # Optional dependencies
+  mkdocs-minify-plugin,
+  mkdocs-redirects,
+  mkdocs-rss-plugin,
+  mkdocs-git-committers-plugin-2,
+  mkdocs-git-revision-date-localized-plugin,
+  pillow,
+  cairosvg,
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-material";
+  version = "9.5.36-insiders-4.53.13";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "squidfunk";
+    repo = "mkdocs-material-insiders";
+    private = true;
+    rev = "refs/tags/${version}";
+    hash = "sha256-jmu3TftFtNwLTTy1O14+nDQtyqlUB3uUTrFYlEsFM1A=";
+  };
+
+  disabled = !pythonAtLeast "3.8";
+
+  nativeBuildInputs = [
+    hatchling
+    hatch-requirements-txt
+    hatch-nodejs-version
+    trove-classifiers
+  ];
+
+  propagatedBuildInputs = [
+    jinja2
+    markdown
+    mkdocs
+    mkdocs-material-extensions
+    pygments
+    pymdown-extensions
+    babel
+    colorama
+    mergedeep
+    paginate
+    regex
+    requests
+  ];
+
+  passthru.optional-dependencies = {
+    recommended = [
+      mkdocs-minify-plugin
+      mkdocs-redirects
+      mkdocs-rss-plugin
+    ];
+
+    git = [
+      mkdocs-git-committers-plugin-2
+      mkdocs-git-revision-date-localized-plugin
+    ];
+
+    imaging = [
+      pillow
+      cairosvg
+    ];
+  };
+
+  pythonImportsCheck = [ "material" ];
+
+  meta = {
+    changelog = "https://github.com/squidfunk/mkdocs-material-insiders/blob/${version}/CHANGELOG";
+    description = "Sponsor's edition of Material for MkDocs";
+    downloadPage = "https://github.com/squidfunk/mkdocs-material-insiders";
+    homepage = "https://squidfunk.github.io/mkdocs-material/insiders";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mahtaran ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e021d58013e..857b933d8267 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7962,6 +7962,8 @@ self: super: with self; {
 
   mkdocs-material-extensions = callPackage ../development/python-modules/mkdocs-material/mkdocs-material-extensions.nix { };
 
+  mkdocs-material-insiders = callPackage ../development/python-modules/mkdocs-material-insiders { };
+
   mkdocs-mermaid2-plugin = callPackage ../development/python-modules/mkdocs-mermaid2-plugin { };
 
   mkdocs-minify-plugin = callPackage ../development/python-modules/mkdocs-minify-plugin { };
