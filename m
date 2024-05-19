From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.rules: 3.3.0 -> 3.4.0
Date: Sun, 19 May 2024 00:02:17 +0000
Message-ID: <312761.patch.f9f118d44c0b@nixpkgs.nixlore.dev>
In-Reply-To: <312761@nixpkgs.nixlore.dev>
References: <312761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312761/commits/f9f118d44c0bebcb646b28282db35d377ef5b316
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dfunckt/django-rules/blob/v3.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/rules/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rules/default.nix b/pkgs/development/python-modules/rules/default.nix
index 3563b76affe7..cc153e44c6f3 100644
--- a/pkgs/development/python-modules/rules/default.nix
+++ b/pkgs/development/python-modules/rules/default.nix
@@ -2,6 +2,9 @@
 , buildPythonPackage
 , fetchFromGitHub
 
+# build-system
+, setuptools
+
 # tests
 , django
 , djangorestframework
@@ -10,16 +13,20 @@
 
 buildPythonPackage rec {
   pname = "rules";
-  version = "3.3.0";
-  format = "setuptools";
+  version = "3.4.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dfunckt";
     repo = "django-rules";
     rev = "v${version}";
-    hash = "sha256-UFRfRwcvxEn0fD3ScJJ7f/EHd93BOpY3cEF9QDryJZY=";
+    hash = "sha256-fxLaxjni+0S59vtvKBduR0pYMwJWWBPzR5mnH+j6gVE=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   pythonImportsCheck = [
     "rules"
   ];
