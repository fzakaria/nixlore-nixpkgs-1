From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.libretranslate: refactor
Date: Mon, 22 Jan 2024 08:27:35 +0000
Message-ID: <282824.patch.cc77de3d6d18@nixpkgs.nixlore.dev>
In-Reply-To: <282824@nixpkgs.nixlore.dev>
References: <282824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282824/commits/cc77de3d6d18918dec3e0769c9a644e80415d1d4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libretranslate/default.nix | 87 ++++++++++---------
 1 file changed, 46 insertions(+), 41 deletions(-)

diff --git a/pkgs/development/python-modules/libretranslate/default.nix b/pkgs/development/python-modules/libretranslate/default.nix
index 9dab13428a95..396105653730 100644
--- a/pkgs/development/python-modules/libretranslate/default.nix
+++ b/pkgs/development/python-modules/libretranslate/default.nix
@@ -1,34 +1,39 @@
 { lib
+, appdirs
+, apscheduler
+, argos-translate-files
+, argostranslate
 , buildPythonPackage
+, expiringdict
 , fetchFromGitHub
-, pytestCheckHook
-, argostranslate
 , flask
-, flask-swagger
-, flask-swagger-ui
-, flask-limiter
 , flask-babel
+, flask-limiter
 , flask-session
-, waitress
-, expiringdict
+, flask-swagger
+, flask-swagger-ui
+, hatchling
+, langdetect
+, lexilang
 , ltpycld2
 , morfessor
-, appdirs
-, apscheduler
-, translatehtml
-, argos-translate-files
-, requests
-, redis
-, prometheus-client
 , polib
+, prometheus-client
 , python
+, pythonOlder
+, pythonRelaxDepsHook
+, redis
+, requests
+, translatehtml
+, waitress
 }:
 
 buildPythonPackage rec {
   pname = "libretranslate";
   version = "1.5.2";
+  pyproject = true;
 
-  format = "setuptools";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "LibreTranslate";
@@ -37,52 +42,52 @@ buildPythonPackage rec {
     hash = "sha256-8bbVpC53wH9GvwwHHlPEYQd/zqMXIqrwixwn4HY6FMg=";
   };
 
+  pythonRelaxDeps = true;
+
+  nativeBuildInputs = [
+    hatchling
+    pythonRelaxDepsHook
+  ];
+
   propagatedBuildInputs = [
+    appdirs
+    apscheduler
+    argos-translate-files
     argostranslate
+    expiringdict
     flask
-    flask-swagger
-    flask-swagger-ui
-    flask-limiter
     flask-babel
+    flask-limiter
     flask-session
-    waitress
-    expiringdict
+    flask-swagger
+    flask-swagger-ui
+    langdetect
+    lexilang
     ltpycld2
     morfessor
-    appdirs
-    apscheduler
-    translatehtml
-    argos-translate-files
-    requests
-    redis
-    prometheus-client
     polib
+    prometheus-client
+    redis
+    requests
+    translatehtml
+    waitress
   ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt  \
-      --replace "==" ">="
-
-    substituteInPlace setup.py  \
-      --replace "'pytest-runner'" ""
-  '';
-
   postInstall = ''
     # expose static files to be able to serve them via web-server
     mkdir -p $out/share/libretranslate
     ln -s $out/${python.sitePackages}/libretranslate/static $out/share/libretranslate/static
   '';
 
-  doCheck = false; # needs network access
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  # Tests need network access
+  doCheck = false;
 
   # required for import check to work (argostranslate)
   env.HOME = "/tmp";
 
-  pythonImportsCheck = [ "libretranslate" ];
+  pythonImportsCheck = [
+    "libretranslate"
+  ];
 
   meta = with lib; {
     description = "Free and Open Source Machine Translation API. Self-hosted, no limits, no ties to proprietary services";
