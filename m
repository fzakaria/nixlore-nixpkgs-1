From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python313Packages.deprecated: 1.2.15 -> 1.2.18
Date: Fri, 07 Mar 2025 09:57:37 +0000
Message-ID: <387840.patch.2fb7068f4e7b@nixpkgs.nixlore.dev>
In-Reply-To: <387840@nixpkgs.nixlore.dev>
References: <387840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387840/commits/2fb7068f4e7b39e26c0720f68f45910ef5ca1689
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tantale/deprecated/compare/refs/tags/v1.2.15...v1.2.18
---
 .../python-modules/deprecated/default.nix       |  9 ++-------
 .../deprecated/sphinx8-compat.patch             | 17 -----------------
 2 files changed, 2 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/python-modules/deprecated/sphinx8-compat.patch

diff --git a/pkgs/development/python-modules/deprecated/default.nix b/pkgs/development/python-modules/deprecated/default.nix
index 4c2d6b1b2b95..b330d700489a 100644
--- a/pkgs/development/python-modules/deprecated/default.nix
+++ b/pkgs/development/python-modules/deprecated/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "deprecated";
-  version = "1.2.15";
+  version = "1.2.18";
   pyproject = true;
 
   outputs = [
@@ -23,14 +23,9 @@ buildPythonPackage rec {
     owner = "tantale";
     repo = "deprecated";
     tag = "v${version}";
-    hash = "sha256-slMPL2L0TZ7L19nfHMOM4jQlkJ7HIyyDPlfC9yhhd98=";
+    hash = "sha256-gx5D1KAPELKfb2U93lvuztv3Ea3V+PshcfshIS6uwCo=";
   };
 
-  patches = [
-    # https://github.com/laurent-laporte-pro/deprecated/pull/79
-    ./sphinx8-compat.patch
-  ];
-
   build-system = [ setuptools ];
 
   nativeBuildInputs = [ sphinxHook ];
diff --git a/pkgs/development/python-modules/deprecated/sphinx8-compat.patch b/pkgs/development/python-modules/deprecated/sphinx8-compat.patch
deleted file mode 100644
index 7e8a7801efdf..000000000000
--- a/pkgs/development/python-modules/deprecated/sphinx8-compat.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/docs/source/conf.py b/docs/source/conf.py
-index bed3b95..bd81db5 100644
---- a/docs/source/conf.py
-+++ b/docs/source/conf.py
-@@ -173,9 +173,9 @@ texinfo_documents = [
- 
- # Example configuration for intersphinx: refer to the Python standard library.
- intersphinx_mapping = {
--    'https://docs.python.org/3/': None,
--    'https://wrapt.readthedocs.io/en/latest/': None,
--    'http://flask.pocoo.org/docs/1.0/': None,
-+    'python': ('https://docs.python.org/3/', None),
-+    'wrapt': ('https://wrapt.readthedocs.io/en/latest/', None),
-+    'flask': ('http://flask.pocoo.org/docs/1.0/', None),
-     'django': ('https://docs.djangoproject.com/en/2.1/', 'https://docs.djangoproject.com/en/2.1/_objects/'),
- }
- 
