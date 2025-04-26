From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.ipython: 9.0.2 -> 9.2.0
Date: Sat, 26 Apr 2025 09:12:27 +0000
Message-ID: <401977.patch.112464f2ace8@nixpkgs.nixlore.dev>
In-Reply-To: <401977@nixpkgs.nixlore.dev>
References: <401977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401977/commits/112464f2ace88e6d3f8ce6e3184da272c1cec9cf
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ipython/ipython/blob/9.2.0/docs/source/whatsnew/version9.rst
---
 .../python-modules/ipython/default.nix        | 55 ++++++-------------
 1 file changed, 17 insertions(+), 38 deletions(-)

diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
index 7f6365975198..24b01c759570 100644
--- a/pkgs/development/python-modules/ipython/default.nix
+++ b/pkgs/development/python-modules/ipython/default.nix
@@ -11,7 +11,6 @@
 
   # Runtime dependencies
   decorator,
-  exceptiongroup,
   ipython-pygments-lexers,
   jedi,
   matplotlib-inline,
@@ -23,14 +22,7 @@
   typing-extensions,
 
   # Optional dependencies
-  ipykernel,
-  ipyparallel,
-  ipywidgets,
   matplotlib,
-  nbconvert,
-  nbformat,
-  notebook,
-  qtconsole,
 
   # Reverse dependency
   sage,
@@ -44,42 +36,29 @@
 
 buildPythonPackage rec {
   pname = "ipython";
-  version = "9.0.2";
+  version = "9.2.0";
   pyproject = true;
-  disabled = pythonOlder "3.10";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7HtHnj5WVr9PWMZSwSBJTfGCD08o9SL7fKCeITwqq1I=";
+    hash = "sha256-Yqk3PbwS8o+f6vRwDQUhlb+JgGJ5/IyhHz9UAX0EdRs=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies =
-    [
-      decorator
-      ipython-pygments-lexers
-      jedi
-      matplotlib-inline
-      pexpect
-      prompt-toolkit
-      pygments
-      stack-data
-      traitlets
-    ]
-    ++ lib.optionals (pythonOlder "3.11") [ exceptiongroup ]
-    ++ lib.optionals (pythonOlder "3.12") [ typing-extensions ];
+  dependencies = [
+    decorator
+    ipython-pygments-lexers
+    jedi
+    matplotlib-inline
+    pexpect
+    prompt-toolkit
+    pygments
+    stack-data
+    traitlets
+  ] ++ lib.optionals (pythonOlder "3.12") [ typing-extensions ];
 
   optional-dependencies = {
-    kernel = [ ipykernel ];
-    nbconvert = [ nbconvert ];
-    nbformat = [ nbformat ];
-    notebook = [
-      ipywidgets
-      notebook
-    ];
-    parallel = [ ipyparallel ];
-    qtconsole = [ qtconsole ];
     matplotlib = [ matplotlib ];
   };
 
@@ -119,13 +98,13 @@ buildPythonPackage rec {
     inherit sage;
   };
 
-  meta = with lib; {
+  meta = {
     description = "IPython: Productive Interactive Computing";
     downloadPage = "https://github.com/ipython/ipython/";
     homepage = "https://ipython.org/";
     changelog = "https://github.com/ipython/ipython/blob/${version}/docs/source/whatsnew/version${lib.versions.major version}.rst";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ bjornfor ];
-    teams = [ teams.jupyter ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ bjornfor ];
+    teams = [ lib.teams.jupyter ];
   };
 }
