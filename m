From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bokeh: 3.5.0 -> 3.5.2
Date: Tue, 06 Aug 2024 00:58:31 +0000
Message-ID: <332613.patch.9a8f14b55355@nixpkgs.nixlore.dev>
In-Reply-To: <332613@nixpkgs.nixlore.dev>
References: <332613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332613/commits/9a8f14b55355f780cdd142d7e378db1e576f2da5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bokeh/default.nix          | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
index bdd5665f5922..62c537e8de7a 100644
--- a/pkgs/development/python-modules/bokeh/default.nix
+++ b/pkgs/development/python-modules/bokeh/default.nix
@@ -17,7 +17,6 @@
   pytestCheckHook,
   pyyaml,
   setuptools,
-  setuptools-git-versioning,
   xyzservices,
   beautifulsoup4,
   channels,
@@ -47,21 +46,21 @@
 buildPythonPackage rec {
   pname = "bokeh";
   # update together with panel which is not straightforward
-  version = "3.5.0";
-  format = "pyproject";
+  version = "3.5.2";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Zeia3b6QDDevJaIFKuF0ttO6HvCMkf1att/XEuGEw5k=";
+    hash = "sha256-A6VKZ9tne4iBg0JxxiCngbODrlk69cPqIUkWR1REDQc=";
   };
 
   src_test = fetchFromGitHub {
     owner = "bokeh";
-    repo = pname;
+    repo = "bokeh";
     rev = "refs/tags/${version}";
-    hash = "sha256-PK9iLOCcivr4oF9Riq73dzxGfxzWRk3bdrCCpRrTv5g=";
+    hash = "sha256-MAv+6bwc5f+jZasRDsYTJ/ir0i1pYCuwqPMumsYWvws=";
   };
 
   patches = [
@@ -72,11 +71,16 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "setuptools-git-versioning"' "" \
+      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
+  '';
+
+  build-system = [
     colorama
     nodejs
     setuptools
-    setuptools-git-versioning
   ];
 
   nativeCheckInputs = [
@@ -106,7 +110,7 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     jinja2
     contourpy
     numpy
