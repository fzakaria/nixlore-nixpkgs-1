From: "Carlos Alexandro Becker" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update default.nix
Date: Thu, 28 Dec 2023 14:55:27 +0000
Message-ID: <277350.patch.3e4fb8bf22af@nixpkgs.nixlore.dev>
In-Reply-To: <277350@nixpkgs.nixlore.dev>
References: <277350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277350/commits/3e4fb8bf22af420931b07d7cf10abb9a93c9ae38
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-rss-plugin/default.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
index 0f73dd847d9a..55d7cc5b575c 100644
--- a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
@@ -5,7 +5,7 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "mkdocs-rss-plugin";
-  version = "1.8.0";
+  version = "1.15.0";
   pyproject = true;
 
   disabled = python3Packages.pythonOlder "3.8";
@@ -14,7 +14,7 @@ python3Packages.buildPythonPackage rec {
     owner = "Guts";
     repo = "mkdocs-rss-plugin";
     rev = "refs/tags/${version}";
-    hash = "sha256-rCz1Uk5uqIsnIWw0b1oBsjAO6aK/tpVgqAX/8dVnAGw=";
+    hash = "sha256-sGm6uWlZeW65uorfTK8pk8ZT2AE9nmsZhe+UYVrSr+8=";
   };
 
   nativeBuildInputs = with python3Packages; [
@@ -26,12 +26,18 @@ python3Packages.buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = with python3Packages; [
-    mkdocs
+    cachecontrol
+    feedparser
     gitpython
+    jsonfeed
+    mkdocs
+    mkdocs-material
+    pytest-cov
+    pytest-cov
+    requests
+    validator-collection
   ];
 
-  doCheck = false;
-
   meta = with lib; {
     description = "Plugin to generate a RSS feeds for created and updated pages";
     longDescription = ''
