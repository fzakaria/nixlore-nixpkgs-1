From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.visions: 0.7.6 -> 0.8.1
Date: Mon, 24 Feb 2025 04:41:29 +0000
Message-ID: <384682.patch.1bf0519aec57@nixpkgs.nixlore.dev>
In-Reply-To: <384682@nixpkgs.nixlore.dev>
References: <384682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384682/commits/1bf0519aec5742a4de89b413eb66ac039a1267ec
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/visions/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/visions/default.nix b/pkgs/development/python-modules/visions/default.nix
index 58b325b3877f..b79e2a403704 100644
--- a/pkgs/development/python-modules/visions/default.nix
+++ b/pkgs/development/python-modules/visions/default.nix
@@ -13,6 +13,7 @@
   numpy,
   pandas,
   pillow,
+  puremagic,
   pydot,
   pygraphviz,
   shapely,
@@ -20,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "visions";
-  version = "0.7.6";
+  version = "0.8.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -28,19 +29,19 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "dylan-profiler";
     repo = "visions";
-    rev = "5fe9dd0c2a5ada0162a005c880bac5296686a5aa"; # no 0.7.6 tag in github
-    hash = "sha256-SZzDXm+faAvrfSOT0fwwAf9IH7upNybwKxbjw1CrHj8=";
+    rev = "v${version}";
+    hash = "sha256-MHseb1XJ0t7jQ45VXKQclYPgddrzmJAC7cde8qqYhNQ=";
   };
 
   nativeBuildInputs = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     attrs
-    imagehash
     multimethod
     networkx
     numpy
     pandas
+    puremagic
   ];
 
   optional-dependencies = {
