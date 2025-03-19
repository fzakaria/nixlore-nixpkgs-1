From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] doitlive: 5.0.0 -> 5.1.0
Date: Wed, 19 Mar 2025 18:12:56 +0000
Message-ID: <391343.patch.b5a46947ae8d@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/b5a46947ae8d27e5440803aca2c181295b921987
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sloria/doitlive/blob/5.1.0/CHANGELOG.rst
---
 pkgs/by-name/do/doitlive/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/do/doitlive/package.nix b/pkgs/by-name/do/doitlive/package.nix
index 00014928191c..135609b55139 100644
--- a/pkgs/by-name/do/doitlive/package.nix
+++ b/pkgs/by-name/do/doitlive/package.nix
@@ -6,17 +6,17 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "doitlive";
-  version = "5.0.0";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jAoibszDpQJjiNCZDhX3fLniALOG7r9YqaYEySkmMM4=";
+    hash = "sha256-trzSX58De36W401oVJMGrbPoyD9uksUewrIlq8BbJcU=";
   };
 
-  nativeBuildInputs = with python3Packages; [ setuptools ];
+  build-system = with python3Packages; [ flit-core ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     click
     click-completion
     click-didyoumean
@@ -25,12 +25,12 @@ python3Packages.buildPythonApplication rec {
   # disable tests (too many failures)
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Tool for live presentations in the terminal";
     homepage = "https://github.com/sloria/doitlive";
     changelog = "https://github.com/sloria/doitlive/blob/${version}/CHANGELOG.rst";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mbode ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mbode ];
     mainProgram = "doitlive";
   };
 }
