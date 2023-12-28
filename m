From: "Carlos Alexandro Becker" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mkdocs-rss-plugin: init at 1.8.0
Date: Thu, 28 Dec 2023 14:55:24 +0000
Message-ID: <277350.patch.992595d8053e@nixpkgs.nixlore.dev>
In-Reply-To: <277350@nixpkgs.nixlore.dev>
References: <277350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277350/commits/992595d8053e144ea5822b3acd374c79e82b320f
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Carlos Alexandro Becker <caarlos0@users.noreply.github.com>
---
 .../mkdocs-rss-plugin/default.nix             | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-rss-plugin/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
new file mode 100644
index 000000000000..5a56c15291b1
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+}:
+
+buildPythonPackage {
+  pname = "mkdocs-rss-plugin";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "Guts";
+    repo = "mkdocs-rss-plugin";
+    rev = "1.8.0";
+    sha256 = "sha256-rCz1Uk5uqIsnIWw0b1oBsjAO6aK/tpVgqAX/8dVnAGw=";
+  };
+
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "MkDocs plugin to generate a RSS feeds for created and updated pages, using git log and YAML frontmatter (page.meta).";
+    homepage = "https://github.com/Guts/mkdocs-rss-plugin";
+    license = licenses.mit;
+    maintainers = with maintainers; [ caarlos0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f42299fb536..6ad530bc3fe9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7074,6 +7074,7 @@ self: super: with self; {
   mkdocs-redirects = callPackage ../development/python-modules/mkdocs-redirects { };
   mkdocs-simple-hooks = callPackage ../development/python-modules/mkdocs-simple-hooks { };
   mkdocs-swagger-ui-tag = callPackage ../development/python-modules/mkdocs-swagger-ui-tag { };
+  mkdocs-rss-plugin = callPackage ../development/python-modules/mkdocs-rss-plugin { };
 
   mkdocstrings = callPackage ../development/python-modules/mkdocstrings { };
 
