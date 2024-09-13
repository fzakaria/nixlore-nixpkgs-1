From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.nbdime: 4.0.1 -> 4.0.2
Date: Fri, 13 Sep 2024 14:01:37 +0000
Message-ID: <341588.patch.227b94720e2c@nixpkgs.nixlore.dev>
In-Reply-To: <341588@nixpkgs.nixlore.dev>
References: <341588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341588/commits/227b94720e2cac90a8debac01b9c5dc739b1c1d1
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyter/nbdime/blob/4.0.2/CHANGELOG.md
---
 pkgs/development/python-modules/nbdime/749.patch   | 10 ----------
 pkgs/development/python-modules/nbdime/default.nix | 14 ++++----------
 2 files changed, 4 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/development/python-modules/nbdime/749.patch

diff --git a/pkgs/development/python-modules/nbdime/749.patch b/pkgs/development/python-modules/nbdime/749.patch
deleted file mode 100644
index b88aec0f67e3..000000000000
--- a/pkgs/development/python-modules/nbdime/749.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/nbdime/webapp/nbdimeserver.py
-+++ b/nbdime/webapp/nbdimeserver.py
-@@ -388,6 +388,7 @@
-         'jinja2_env': env,
-         'local_hostnames': ['localhost', '127.0.0.1'],
-         'cookie_secret': base64.encodebytes(os.urandom(32)), # Needed even for an unsecured server.
-+        'allow_unauthenticated_access': True,
-     }
- 
-     try:
diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
index 7441a6123d23..7a873014640e 100644
--- a/pkgs/development/python-modules/nbdime/default.nix
+++ b/pkgs/development/python-modules/nbdime/default.nix
@@ -22,29 +22,23 @@
 
 buildPythonPackage rec {
   pname = "nbdime";
-  version = "4.0.1";
+  version = "4.0.2";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8adgwLAMG6m0lFwWzpJXfzk/tR0YTzUbdoW6boUCCY4=";
+    hash = "sha256-2Cefj0sjbAslOyDWDEgxu2eEPtjb1uCfI06wEdNvG/I=";
   };
 
-  patches = [
-    # this fixes the webserver (nbdiff-web) when jupyter-server >=2.13 is used
-    # see https://github.com/jupyter/nbdime/issues/749
-    ./749.patch
-  ];
-
-  nativeBuildInputs = [
+  build-system = [
     hatch-jupyter-builder
     hatchling
     jupyterlab
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     nbformat
     colorama
     pygments
