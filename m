From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.pytest-services: add patch to relace distutils
Date: Sat, 24 Feb 2024 15:26:06 +0000
Message-ID: <291170.patch.e16e8bbfe940@nixpkgs.nixlore.dev>
In-Reply-To: <291170@nixpkgs.nixlore.dev>
References: <291170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291170/commits/e16e8bbfe9403d6ddbe210023b1fc253341bae33
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cherrypy/default.nix        | 18 ++++--------------
 .../python-modules/pytest-services/default.nix | 10 ++++++++++
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
index c34195f6c685..903be65bf068 100644
--- a/pkgs/development/python-modules/cherrypy/default.nix
+++ b/pkgs/development/python-modules/cherrypy/default.nix
@@ -18,7 +18,6 @@
 , pythonOlder
 , requests-toolbelt
 , routes
-, setuptools
 , setuptools-scm
 , simplejson
 , zc-lockfile
@@ -58,7 +57,6 @@ buildPythonPackage rec {
   '';
 
   nativeBuildInputs = [
-    setuptools
     setuptools-scm
   ];
 
@@ -129,18 +127,10 @@ buildPythonPackage rec {
   ];
 
   passthru.optional-dependencies = {
-    json = [
-      simplejson
-    ];
-    memcached_session = [
-      python-memcached
-    ];
-    routes_dispatcher = [
-      routes
-    ];
-    ssl = [
-      pyopenssl
-    ];
+    json = [ simplejson ];
+    memcached_session = [ python-memcached ];
+    routes_dispatcher = [ routes ];
+    ssl = [ pyopenssl ];
     # not packaged yet
     xcgi = [ /* flup */ ];
   };
diff --git a/pkgs/development/python-modules/pytest-services/default.nix b/pkgs/development/python-modules/pytest-services/default.nix
index 10913f94924c..0b6a8f8f87b5 100644
--- a/pkgs/development/python-modules/pytest-services/default.nix
+++ b/pkgs/development/python-modules/pytest-services/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , psutil
 , pylibmc
 , pytest
@@ -28,6 +29,15 @@ buildPythonPackage rec {
     hash = "sha256-E/VcKcAb1ekypm5jP4lsSz1LYJTcTSed6i5OY5ihP30=";
   };
 
+  patches = [
+    # Replace distutils.spawn.find_executable with shutil.which, https://github.com/pytest-dev/pytest-services/pull/46
+    (fetchpatch {
+      name = "replace-distutils.patch";
+      url = "https://github.com/pytest-dev/pytest-services/commit/e0e2a85434a2dcbcc0584299c5b2b751efe0b6db.patch";
+      hash = "sha256-hvr7EedfjfonHDn6v2slwUBqz1xQoF7Ez/kqAhZRXEc=";
+    })
+  ];
+
   nativeBuildInputs = [
     setuptools-scm
     toml
