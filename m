From: "Carlos Alexandro Becker" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Apply suggestions from code review
Date: Thu, 28 Dec 2023 14:55:25 +0000
Message-ID: <277350.patch.5feace32774a@nixpkgs.nixlore.dev>
In-Reply-To: <277350@nixpkgs.nixlore.dev>
References: <277350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277350/commits/5feace32774a000032167eafb3371cb6314d66c5
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 .../mkdocs-rss-plugin/default.nix             | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
index 5a56c15291b1..87a38c9f2697 100644
--- a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
@@ -6,20 +6,34 @@
 buildPythonPackage {
   pname = "mkdocs-rss-plugin";
   version = "1.8.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "Guts";
     repo = "mkdocs-rss-plugin";
-    rev = "1.8.0";
-    sha256 = "sha256-rCz1Uk5uqIsnIWw0b1oBsjAO6aK/tpVgqAX/8dVnAGw=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-rCz1Uk5uqIsnIWw0b1oBsjAO6aK/tpVgqAX/8dVnAGw=";
   };
+  nativeBuildInputs = [
+    setuptools
+  ];
 
+  propagatedBuildInputs = [
+    ...
+  ];
 
   doCheck = false;
 
   meta = with lib; {
-    description = "MkDocs plugin to generate a RSS feeds for created and updated pages, using git log and YAML frontmatter (page.meta).";
+    description = "Plugin to generate a RSS feeds for created and updated pages";
+    longDescription = ''
+      MkDocs plugin to generate a RSS feeds for created and updated pages, using
+      git log and YAML frontmatter (page.meta).
+    '';
     homepage = "https://github.com/Guts/mkdocs-rss-plugin";
+    changelog = "https://github.com/Guts/mkdocs-rss-plugin/blob/${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ caarlos0 ];
   };
