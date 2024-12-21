From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pallets-sphinx-themes: 2.1.3 -> 2.3.0
Date: Sat, 21 Dec 2024 13:06:13 +0000
Message-ID: <367099.patch.14f3a068b534@nixpkgs.nixlore.dev>
In-Reply-To: <367099@nixpkgs.nixlore.dev>
References: <367099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367099/commits/14f3a068b534524792d71860b5b3d14634c32a63
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fcdc5ba4805bfe46d9489310467c62419ab6bc1c)
---
 .../pallets-sphinx-themes/default.nix         | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pallets-sphinx-themes/default.nix b/pkgs/development/python-modules/pallets-sphinx-themes/default.nix
index bba0de1f208f..08c68587a0e0 100644
--- a/pkgs/development/python-modules/pallets-sphinx-themes/default.nix
+++ b/pkgs/development/python-modules/pallets-sphinx-themes/default.nix
@@ -4,33 +4,38 @@
   fetchFromGitHub,
   sphinx,
   packaging,
+  flit-core,
+  sphinx-notfound-page,
 }:
 
 buildPythonPackage rec {
   pname = "pallets-sphinx-themes";
-  version = "2.1.3";
-  format = "setuptools";
+  version = "2.3.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets";
     repo = "pallets-sphinx-themes";
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-uXSejJLVmYpzRCP92JQKHosnlx7dgZlFf5XzbxOfvII=";
+    tag = version;
+    hash = "sha256-+etmWzjCiYbM8cHSnJr0tHs3DpvozNYShQ6x60UADS4=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    flit-core
+  ];
+
+  dependencies = [
     packaging
     sphinx
+    sphinx-notfound-page
   ];
 
   pythonImportsCheck = [ "pallets_sphinx_themes" ];
 
-  doCheck = false;
-
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/pallets/pallets-sphinx-themes";
     description = "Sphinx theme for Pallets projects";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ kaction ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kaction ];
   };
 }
