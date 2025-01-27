From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python313Packages.deprecated: fix sphinx 8 compat
Date: Mon, 27 Jan 2025 09:03:30 +0000
Message-ID: <377253.patch.26492faaee6b@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/26492faaee6ba259bb59caa1a8a445fabb0b3b47
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deprecated/default.nix       |  5 +++++
 .../deprecated/sphinx8-compat.patch             | 17 +++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/deprecated/sphinx8-compat.patch

diff --git a/pkgs/development/python-modules/deprecated/default.nix b/pkgs/development/python-modules/deprecated/default.nix
index f3caa9cefcd4..4c2d6b1b2b95 100644
--- a/pkgs/development/python-modules/deprecated/default.nix
+++ b/pkgs/development/python-modules/deprecated/default.nix
@@ -26,6 +26,11 @@ buildPythonPackage rec {
     hash = "sha256-slMPL2L0TZ7L19nfHMOM4jQlkJ7HIyyDPlfC9yhhd98=";
   };
 
+  patches = [
+    # https://github.com/laurent-laporte-pro/deprecated/pull/79
+    ./sphinx8-compat.patch
+  ];
+
   build-system = [ setuptools ];
 
   nativeBuildInputs = [ sphinxHook ];
diff --git a/pkgs/development/python-modules/deprecated/sphinx8-compat.patch b/pkgs/development/python-modules/deprecated/sphinx8-compat.patch
new file mode 100644
index 000000000000..7e8a7801efdf
--- /dev/null
+++ b/pkgs/development/python-modules/deprecated/sphinx8-compat.patch
@@ -0,0 +1,17 @@
+diff --git a/docs/source/conf.py b/docs/source/conf.py
+index bed3b95..bd81db5 100644
+--- a/docs/source/conf.py
++++ b/docs/source/conf.py
+@@ -173,9 +173,9 @@ texinfo_documents = [
+ 
+ # Example configuration for intersphinx: refer to the Python standard library.
+ intersphinx_mapping = {
+-    'https://docs.python.org/3/': None,
+-    'https://wrapt.readthedocs.io/en/latest/': None,
+-    'http://flask.pocoo.org/docs/1.0/': None,
++    'python': ('https://docs.python.org/3/', None),
++    'wrapt': ('https://wrapt.readthedocs.io/en/latest/', None),
++    'flask': ('http://flask.pocoo.org/docs/1.0/', None),
+     'django': ('https://docs.djangoproject.com/en/2.1/', 'https://docs.djangoproject.com/en/2.1/_objects/'),
+ }
+ 
