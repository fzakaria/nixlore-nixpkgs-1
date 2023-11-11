From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python311Packages.repoze-sphinx-autointerface: rename from repoze_sphinx_autointerface
Date: Sat, 11 Nov 2023 09:24:26 +0000
Message-ID: <266822.patch.4205b1a2bc1a@nixpkgs.nixlore.dev>
In-Reply-To: <266822@nixpkgs.nixlore.dev>
References: <266822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266822/commits/4205b1a2bc1a3636ba9e878c5729564c56912610
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../repoze-sphinx-autointerface/default.nix   | 37 +++++++++++++++++++
 .../repoze_sphinx_autointerface/default.nix   | 36 ------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 39 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/development/python-modules/repoze-sphinx-autointerface/default.nix
 delete mode 100644 pkgs/development/python-modules/repoze_sphinx_autointerface/default.nix

diff --git a/pkgs/development/python-modules/repoze-sphinx-autointerface/default.nix b/pkgs/development/python-modules/repoze-sphinx-autointerface/default.nix
new file mode 100644
index 000000000000..ca12c4ab359f
--- /dev/null
+++ b/pkgs/development/python-modules/repoze-sphinx-autointerface/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, zope_interface
+, zope_testrunner
+, sphinx
+}:
+
+buildPythonPackage rec {
+  pname = "repoze-sphinx-autointerface";
+  version = "1.0.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "repoze.sphinx.autointerface";
+    inherit version;
+    hash = "sha256-SGvxQjpGlrkVPkiM750ybElv/Bbd6xSwyYh7RsYOKKE=";
+  };
+
+  propagatedBuildInputs = [
+    zope_interface
+    sphinx
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    zope_testrunner
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/repoze/repoze.sphinx.autointerface";
+    description = "Auto-generate Sphinx API docs from Zope interfaces";
+    license = licenses.bsd0;
+    maintainers = with maintainers; [ domenkozar ];
+  };
+}
diff --git a/pkgs/development/python-modules/repoze_sphinx_autointerface/default.nix b/pkgs/development/python-modules/repoze_sphinx_autointerface/default.nix
deleted file mode 100644
index 073977d1252e..000000000000
--- a/pkgs/development/python-modules/repoze_sphinx_autointerface/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pytestCheckHook
-, zope_interface
-, zope_testrunner
-, sphinx
-}:
-
-buildPythonPackage rec {
-  pname = "repoze.sphinx.autointerface";
-  version = "1.0.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-SGvxQjpGlrkVPkiM750ybElv/Bbd6xSwyYh7RsYOKKE=";
-  };
-
-  propagatedBuildInputs = [
-    zope_interface
-    sphinx
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    zope_testrunner
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/repoze/repoze.sphinx.autointerface";
-    description = "Auto-generate Sphinx API docs from Zope interfaces";
-    license = licenses.bsd0;
-    maintainers = with maintainers; [ domenkozar ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a21994296875..70823c9de28d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -389,6 +389,7 @@ mapAliases ({
   retworkx = rustworkx; # added 2023-05-14
   repeated_test = repeated-test; # added 2022-11-15
   repoze_lru = repoze-lru; # added 2023-11-11
+  repoze_sphinx_autointerface = repoze-sphinx-autointerface; # added 2023-11-11
   requests_oauthlib = requests-oauthlib; # added 2022-02-12
   requests_toolbelt = requests-toolbelt; # added 2017-09-26
   restructuredtext_lint = restructuredtext-lint; # added 2023-11-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 66dd1305b13d..118f36198e1a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12442,7 +12442,7 @@ self: super: with self; {
 
   repoze-lru = callPackage ../development/python-modules/repoze-lru { };
 
-  repoze_sphinx_autointerface = callPackage ../development/python-modules/repoze_sphinx_autointerface { };
+  repoze-sphinx-autointerface = callPackage ../development/python-modules/repoze-sphinx-autointerface { };
 
   repoze_who = callPackage ../development/python-modules/repoze_who { };
 
