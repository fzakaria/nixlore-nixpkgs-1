From: "ruby0b" <106119328+ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.js2py: remove
Date: Fri, 18 Oct 2024 15:05:32 +0000
Message-ID: <349550.patch.0f79dd4197e3@nixpkgs.nixlore.dev>
In-Reply-To: <349550@nixpkgs.nixlore.dev>
References: <349550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349550/commits/0f79dd4197e3570ff7435e382346b9a3bf15db5b
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unmaintained and insecure: https://github.com/Marven11/CVE-2024-28397-js2py-Sandbox-Escape
---
 .../networking/pyload-ng/default.nix          | 36 +++++++-------
 .../django-js-reverse/default.nix             |  5 +-
 .../python-modules/js2py/default.nix          | 47 -------------------
 .../python-modules/jupysql/default.nix        |  5 +-
 .../python-modules/lark/default.nix           |  2 +-
 .../python-modules/pyjsparser/default.nix     | 10 +---
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 8 files changed, 26 insertions(+), 82 deletions(-)
 delete mode 100644 pkgs/development/python-modules/js2py/default.nix

diff --git a/pkgs/applications/networking/pyload-ng/default.nix b/pkgs/applications/networking/pyload-ng/default.nix
index aae05e4cf10b..75f70393205c 100644
--- a/pkgs/applications/networking/pyload-ng/default.nix
+++ b/pkgs/applications/networking/pyload-ng/default.nix
@@ -30,25 +30,23 @@ python3.pkgs.buildPythonApplication rec {
     sed -i -E 's/([A-z0-9]*)~=[^;]*(.*)/\1\2/' setup.cfg
   '';
 
-  dependencies =
-    with python3.pkgs;
-    [
-      bitmath
-      certifi
-      cheroot
-      cryptography
-      filetype
-      flask
-      flask-babel
-      flask-caching
-      flask-compress
-      flask-session
-      flask-themes2
-      pycurl
-      semver
-      setuptools
-    ]
-    ++ (if pythonOlder "3.12" then [ js2py ] else [ dukpy ]);
+  dependencies = with python3.pkgs; [
+    bitmath
+    certifi
+    cheroot
+    cryptography
+    dukpy
+    filetype
+    flask
+    flask-babel
+    flask-caching
+    flask-compress
+    flask-session
+    flask-themes2
+    pycurl
+    semver
+    setuptools
+  ];
 
   optional-dependencies = {
     plugins = with python3.pkgs; [
diff --git a/pkgs/development/python-modules/django-js-reverse/default.nix b/pkgs/development/python-modules/django-js-reverse/default.nix
index 3e344f881395..49a6e3cb6b5b 100644
--- a/pkgs/development/python-modules/django-js-reverse/default.nix
+++ b/pkgs/development/python-modules/django-js-reverse/default.nix
@@ -7,7 +7,6 @@
   django,
   packaging,
   nodejs,
-  js2py,
   six,
 }:
 
@@ -25,9 +24,11 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ django ] ++ lib.optionals (pythonAtLeast "3.7") [ packaging ];
 
+  # Js2py is needed for tests but it's unmaintained and insecure
+  doCheck = false;
+
   nativeCheckInputs = [
     nodejs
-    js2py
     six
   ];
 
diff --git a/pkgs/development/python-modules/js2py/default.nix b/pkgs/development/python-modules/js2py/default.nix
deleted file mode 100644
index 1ecceaf8329e..000000000000
--- a/pkgs/development/python-modules/js2py/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonPackage,
-  pythonAtLeast,
-  setuptools,
-  tzlocal,
-  six,
-  pyjsparser,
-}:
-
-buildPythonPackage rec {
-  pname = "js2py";
-  version = "0.74";
-  pyproject = true;
-
-  # broken with Python 3.12
-  # https://github.com/PiotrDabkowski/Js2Py/issues/317
-  disabled = pythonAtLeast "3.12";
-
-  src = fetchPypi {
-    pname = "Js2Py";
-    inherit version;
-    hash = "sha256-OfOmqoRpGA77o8hncnHfJ8MTMv0bRx3xryr1i4e4ly8=";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
-    pyjsparser
-    six
-    tzlocal
-  ];
-
-  # Test require network connection
-  doCheck = false;
-
-  pythonImportsCheck = [ "js2py" ];
-
-  meta = with lib; {
-    description = "JavaScript to Python Translator & JavaScript interpreter written in 100% pure Python";
-    homepage = "https://github.com/PiotrDabkowski/Js2Py";
-    license = licenses.mit;
-    maintainers = with maintainers; [ onny ];
-    knownVulnerabilities = [ "CVE-2024-28397" ];
-  };
-}
diff --git a/pkgs/development/python-modules/jupysql/default.nix b/pkgs/development/python-modules/jupysql/default.nix
index ec9f51237679..350c2e43c8f2 100644
--- a/pkgs/development/python-modules/jupysql/default.nix
+++ b/pkgs/development/python-modules/jupysql/default.nix
@@ -22,7 +22,6 @@
   grpcio,
   ipython,
   ipywidgets,
-  js2py,
   matplotlib,
   numpy,
   pandas,
@@ -69,7 +68,6 @@ buildPythonPackage rec {
     grpcio
     ipython
     ipywidgets
-    js2py
     matplotlib
     numpy
     pandas
@@ -101,6 +99,9 @@ buildPythonPackage rec {
     "src/tests/test_plot.py"
     "src/tests/test_magic.py"
     "src/tests/test_magic_plot.py"
+
+    # require js2py (which is unmaintained and insecure)
+    "src/tests/test_widget.py"
   ];
 
   preCheck = ''
diff --git a/pkgs/development/python-modules/lark/default.nix b/pkgs/development/python-modules/lark/default.nix
index 85f690d93d31..30cdce6885cf 100644
--- a/pkgs/development/python-modules/lark/default.nix
+++ b/pkgs/development/python-modules/lark/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     "lark.grammars"
   ];
 
-  # Js2py is needed for tests but it's marked as insecure
+  # Js2py is needed for tests but it's unmaintained and insecure
   doCheck = false;
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/pyjsparser/default.nix b/pkgs/development/python-modules/pyjsparser/default.nix
index 0b6eab26b5c3..b0988585e21b 100644
--- a/pkgs/development/python-modules/pyjsparser/default.nix
+++ b/pkgs/development/python-modules/pyjsparser/default.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   buildPythonPackage,
   pytestCheckHook,
-  js2py,
 }:
 
 let
@@ -21,18 +20,11 @@ let
 
     nativeCheckInputs = [
       pytestCheckHook
-      js2py
     ];
 
-    # escape infinite recursion with js2py
+    # js2py is needed for tests but it's unmaintained and insecure
     doCheck = false;
 
-    passthru.tests = {
-      check = pyjsparser.overridePythonAttrs (_: {
-        doCheck = true;
-      });
-    };
-
     pythonImportsCheck = [ "pyjsparser" ];
 
     meta = with lib; {
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 322711518c5b..1322de0d75e4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -286,6 +286,7 @@ mapAliases ({
   jinja2_pluralize = jinja2-pluralize; # added 2023-11-01
   jinja2_time = jinja2-time; # added 2022-11-07
   JPype1 = jpype1; # added 2023-02-19
+  js2py = throw "js2py has been removed, as it is unmaintained and insecure"; # added 2024-10-17
   jsonpath_rw = jsonpath-rw; # added 2024-01-06
   jsonschema_3 = throw "jsonschema 3 is neither the latest version nor needed inside nixpkgs anymore"; # added 2023-06-28
   jupyter_client = jupyter-client; # added 2021-10-15
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bf85502d987a..035bdb382678 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6476,8 +6476,6 @@ self: super: with self; {
     inherit (pkgs) jq;
   };
 
-  js2py = callPackage ../development/python-modules/js2py { };
-
   jsbeautifier = callPackage ../development/python-modules/jsbeautifier { };
 
   jschema-to-python = callPackage ../development/python-modules/jschema-to-python { };
