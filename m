From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python311Packages.repoze-who: rename from repoze_who
Date: Sat, 11 Nov 2023 09:24:28 +0000
Message-ID: <266822.patch.1ef3bec475c5@nixpkgs.nixlore.dev>
In-Reply-To: <266822@nixpkgs.nixlore.dev>
References: <266822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266822/commits/1ef3bec475c55ae95197f8fd94dcea3f0ff0cd94
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/repoze-who/default.nix     | 33 +++++++++++++++++++
 .../python-modules/repoze_who/default.nix     | 32 ------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 35 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/repoze-who/default.nix
 delete mode 100644 pkgs/development/python-modules/repoze_who/default.nix

diff --git a/pkgs/development/python-modules/repoze-who/default.nix b/pkgs/development/python-modules/repoze-who/default.nix
new file mode 100644
index 000000000000..0ee14dea649f
--- /dev/null
+++ b/pkgs/development/python-modules/repoze-who/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, zope_interface
+, webob
+}:
+
+buildPythonPackage rec {
+  pname = "repoze-who";
+  version = "3.0.0";
+
+  src = fetchPypi {
+    pname = "repoze.who";
+    inherit version;
+    hash = "sha256-6VWt8AwfCwxxXoKJeaI37Ev37nCCe9l/Xhe/gnYNyzA=";
+  };
+
+  propagatedBuildInputs = [ zope_interface webob ];
+
+  # skip failing test
+  # OSError: [Errno 22] Invalid argument
+  preCheck = ''
+    rm repoze/who/plugins/tests/test_htpasswd.py
+  '';
+
+  meta = with lib; {
+    description = "WSGI Authentication Middleware / API";
+    homepage = "http://www.repoze.org";
+    changelog = "https://github.com/repoze/repoze.who/blob/${version}/CHANGES.rst";
+    license = licenses.bsd0;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/repoze_who/default.nix b/pkgs/development/python-modules/repoze_who/default.nix
deleted file mode 100644
index 3231eafb0fc9..000000000000
--- a/pkgs/development/python-modules/repoze_who/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, zope_interface
-, webob
-}:
-
-buildPythonPackage rec {
-  pname = "repoze.who";
-  version = "3.0.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-6VWt8AwfCwxxXoKJeaI37Ev37nCCe9l/Xhe/gnYNyzA=";
-  };
-
-  propagatedBuildInputs = [ zope_interface webob ];
-
-  # skip failing test
-  # OSError: [Errno 22] Invalid argument
-  preCheck = ''
-    rm repoze/who/plugins/tests/test_htpasswd.py
-  '';
-
-  meta = with lib; {
-    description = "WSGI Authentication Middleware / API";
-    homepage = "http://www.repoze.org";
-    changelog = "https://github.com/repoze/repoze.who/blob/${version}/CHANGES.rst";
-    license = licenses.bsd0;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 70823c9de28d..0f34485c19f1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -390,6 +390,7 @@ mapAliases ({
   repeated_test = repeated-test; # added 2022-11-15
   repoze_lru = repoze-lru; # added 2023-11-11
   repoze_sphinx_autointerface = repoze-sphinx-autointerface; # added 2023-11-11
+  repoze_who = repoze-who; # added 2023-11-11
   requests_oauthlib = requests-oauthlib; # added 2022-02-12
   requests_toolbelt = requests-toolbelt; # added 2017-09-26
   restructuredtext_lint = restructuredtext-lint; # added 2023-11-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 118f36198e1a..47a14036ae1a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12444,7 +12444,7 @@ self: super: with self; {
 
   repoze-sphinx-autointerface = callPackage ../development/python-modules/repoze-sphinx-autointerface { };
 
-  repoze_who = callPackage ../development/python-modules/repoze_who { };
+  repoze-who = callPackage ../development/python-modules/repoze-who { };
 
   reproject = callPackage ../development/python-modules/reproject { };
 
