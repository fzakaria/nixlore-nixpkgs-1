From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.skia-pathops: 0.8.0.post1 -> 0.8.0.post2
Date: Sun, 19 Jan 2025 20:24:08 +0000
Message-ID: <375144.patch.bdbc7d6440fb@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144/commits/bdbc7d6440fb3b7693ad957fe4ae065851e32002
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skia-pathops/default.nix    | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/skia-pathops/default.nix b/pkgs/development/python-modules/skia-pathops/default.nix
index 308ecd70de06..147303c49881 100644
--- a/pkgs/development/python-modules/skia-pathops/default.nix
+++ b/pkgs/development/python-modules/skia-pathops/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "skia-pathops";
-  version = "0.8.0.post1";
-  format = "setuptools";
+  version = "0.8.0.post2";
+  pyproject = true;
 
   src = fetchPypi {
-    pname = "skia-pathops";
+    pname = "skia_pathops";
     inherit version;
     extension = "zip";
-    hash = "sha256-oFYkneL2H6VRFrnuVVE8aja4eK7gDJFFDkBNFgZIXLs=";
+    hash = "sha256-niUs3rbE0WLoKYbTHb2JxnXRZ3y4AZwuE+YpXUpVcmk=";
   };
 
   postPatch =
@@ -54,11 +54,15 @@ buildPythonPackage rec {
           EOF
         '';
 
+  build-system = [
+    cython
+    setuptools
+    setuptools-scm
+  ];
+
   nativeBuildInputs =
     [
-      cython
       ninja
-      setuptools-scm
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       cctools.libtool
@@ -70,8 +74,6 @@ buildPythonPackage rec {
     OpenGL
   ];
 
-  propagatedBuildInputs = [ setuptools ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pathops" ];
