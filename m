From: "Carlos Alexandro Becker" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update default.nix
Date: Thu, 28 Dec 2023 14:55:26 +0000
Message-ID: <277350.patch.1f6745410ad9@nixpkgs.nixlore.dev>
In-Reply-To: <277350@nixpkgs.nixlore.dev>
References: <277350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277350/commits/1f6745410ad992592928894ea17ced216fbdbd4e
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-rss-plugin/default.nix              | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
index 87a38c9f2697..0f73dd847d9a 100644
--- a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
@@ -1,14 +1,14 @@
 { lib
-, buildPythonPackage
+, python3Packages
 , fetchFromGitHub
 }:
 
-buildPythonPackage {
+python3Packages.buildPythonPackage rec {
   pname = "mkdocs-rss-plugin";
   version = "1.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = python3Packages.pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "Guts";
@@ -16,12 +16,18 @@ buildPythonPackage {
     rev = "refs/tags/${version}";
     hash = "sha256-rCz1Uk5uqIsnIWw0b1oBsjAO6aK/tpVgqAX/8dVnAGw=";
   };
-  nativeBuildInputs = [
+
+  nativeBuildInputs = with python3Packages; [
     setuptools
   ];
 
-  propagatedBuildInputs = [
-    ...
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    mkdocs
+    gitpython
   ];
 
   doCheck = false;
