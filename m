From: "Philippe Schaaf" <philippe.schaaf@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-markdownextradata-plugin: init at 0.2.4
Date: Thu, 30 Nov 2023 14:11:55 +0000
Message-ID: <271193.patch.e94296f5d628@nixpkgs.nixlore.dev>
In-Reply-To: <271193@nixpkgs.nixlore.dev>
References: <271193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271193/commits/e94296f5d6281a1ddf5c96f6a8bc8e12730e36be
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Philippe Schaaf <philippe.schaaf@secunet.com>
---
 .../default.nix                               | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 +-
 2 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/mkdocs-markdownextradata-plugin/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-markdownextradata-plugin/default.nix b/pkgs/development/python-modules/mkdocs-markdownextradata-plugin/default.nix
new file mode 100644
index 000000000000..18134fb767f2
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-markdownextradata-plugin/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, mkdocs
+, pytestCheckHook
+, pythonOlder
+, pyyaml
+, click
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-markdownextradata-plugin";
+  version = "0.2.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rosscdh";
+    repo = "mkdocs-markdownextradata-plugin";
+    rev = "refs/tags/${version}";
+    hash = "sha256-wXk3xV+7xwN4udGNAKFR4C/q8hJS7k18XJJxxFmUR5A=";
+  };
+
+  propagatedBuildInputs = [
+    mkdocs
+    pyyaml
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    click
+    pyyaml
+  ];
+
+  pythonImportsCheck = [
+    "markdownextradata"
+  ];
+
+  meta = with lib; {
+    description = "A MkDocs plugin that injects the mkdocs.yml extra variables into the markdown template";
+    homepage = "https://github.com/rosscdh/mkdocs-markdownextradata-plugin";
+    license = licenses.mit;
+    maintainers = with maintainers; [ snpschaaf ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 970c05a0f36b..91ce00891625 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6933,12 +6933,13 @@ self: super: with self; {
   mkdocs-autorefs = callPackage ../development/python-modules/mkdocs-autorefs { };
   mkdocs-drawio-exporter = callPackage ../development/python-modules/mkdocs-drawio-exporter { };
   mkdocs-exclude = callPackage ../development/python-modules/mkdocs-exclude { };
-  mkdocs-jupyter = callPackage ../development/python-modules/mkdocs-jupyter { };
-  mkdocs-gitlab = callPackage ../development/python-modules/mkdocs-gitlab-plugin { };
   mkdocs-git-authors-plugin = callPackage ../development/python-modules/mkdocs-git-authors-plugin { };
+  mkdocs-gitlab = callPackage ../development/python-modules/mkdocs-gitlab-plugin { };
   mkdocs-git-revision-date-localized-plugin = callPackage ../development/python-modules/mkdocs-git-revision-date-localized-plugin { };
+  mkdocs-jupyter = callPackage ../development/python-modules/mkdocs-jupyter { };
   mkdocs-linkcheck = callPackage ../development/python-modules/mkdocs-linkcheck { };
   mkdocs-macros = callPackage ../development/python-modules/mkdocs-macros { };
+  mkdocs-markdownextradata-plugin = callPackage ../development/python-modules/mkdocs-markdownextradata-plugin { };
   mkdocs-material = callPackage ../development/python-modules/mkdocs-material { };
   mkdocs-material-extensions = callPackage ../development/python-modules/mkdocs-material/mkdocs-material-extensions.nix { };
   mkdocs-minify = callPackage ../development/python-modules/mkdocs-minify { };
