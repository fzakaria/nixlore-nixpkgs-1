From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] python312Packages.nbconvert: 7.16.4 -> 7.16.5
Date: Sat, 18 Jan 2025 09:01:45 +0000
Message-ID: <374760.patch.fe79c96ab486@nixpkgs.nixlore.dev>
In-Reply-To: <374760@nixpkgs.nixlore.dev>
References: <374760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374760/commits/fe79c96ab486cb238eda4e928fcf04c84b91ef7a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyter/nbconvert/blob/v7.16.5/CHANGELOG.md
---
 .../python-modules/nbconvert/default.nix      | 41 ++++++++++---------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
index d13414c12567..8b012a4100e1 100644
--- a/pkgs/development/python-modules/nbconvert/default.nix
+++ b/pkgs/development/python-modules/nbconvert/default.nix
@@ -17,7 +17,6 @@
   packaging,
   pandocfilters,
   pygments,
-  tinycss2,
   traitlets,
   importlib-metadata,
   flaky,
@@ -35,14 +34,14 @@ let
 in
 buildPythonPackage rec {
   pname = "nbconvert";
-  version = "7.16.4";
+  version = "7.16.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-hsqRuiZrCkSNyW+mxbnZiv+r3ihns2MlhwNTaAf59/Q=";
+    hash = "sha256-yDRnu1d3/fqsXru46GTzALJ39oaS7MBNbaty8thEI0Q=";
   };
 
   # Add $out/share/jupyter to the list of paths that are used to search for
@@ -56,24 +55,26 @@ buildPythonPackage rec {
     cp ${style-css} share/templates/classic/static/style.css
   '';
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
-    beautifulsoup4
-    bleach
-    defusedxml
-    jinja2
-    jupyter-core
-    jupyterlab-pygments
-    markupsafe
-    mistune
-    nbclient
-    packaging
-    pandocfilters
-    pygments
-    tinycss2
-    traitlets
-  ] ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
+  dependencies =
+    [
+      beautifulsoup4
+      bleach
+      defusedxml
+      jinja2
+      jupyter-core
+      jupyterlab-pygments
+      markupsafe
+      mistune
+      nbclient
+      packaging
+      pandocfilters
+      pygments
+      traitlets
+    ]
+    ++ bleach.optional-dependencies.css
+    ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
 
   preCheck = ''
     export HOME=$(mktemp -d)
