From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.cvxpy: fix build
Date: Sat, 13 Jan 2024 22:30:39 +0000
Message-ID: <280823.patch.d39caaa7d658@nixpkgs.nixlore.dev>
In-Reply-To: <280823@nixpkgs.nixlore.dev>
References: <280823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280823/commits/d39caaa7d658d771a76decd2454a096089695639
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/cvxpy/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
index 3d34b6edda8a..ae52143bef5b 100644
--- a/pkgs/development/python-modules/cvxpy/default.nix
+++ b/pkgs/development/python-modules/cvxpy/default.nix
@@ -4,6 +4,7 @@
 , cvxopt
 , ecos
 , fetchPypi
+, fetchpatch
 , numpy
 , osqp
 , pytestCheckHook
@@ -19,15 +20,26 @@
 buildPythonPackage rec {
   pname = "cvxpy";
   version = "1.4.1";
-  format = "pyproject";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-ep7zTjxX/4yETYbwo4NPtVda8ZIzlHY53guld8YSLj4=";
   };
 
+  patches = [
+    (fetchpatch {  #https://github.com/cvxpy/cvxpy/pull/2234
+      name = "add-support-for-bounds";
+      url = "https://github.com/cvxpy/cvxpy/commit/113fd03969d95679ba2ea6eae7ffb43125ebcae8.patch";
+      hash = "sha256-zdBelWrRew0ggAEtvErqz9ILxsZDquUa6iA808qQjh0=";
+      excludes = [
+        "doc/source/tutorial/advanced/index.rst"
+      ];
+    })
+  ];
+
   # we need to patch out numpy version caps from upstream
   postPatch = ''
     sed -i 's/\(numpy>=[0-9.]*\),<[0-9.]*;/\1;/g' pyproject.toml
