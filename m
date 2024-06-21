From: "Matt Traudt" <sirmatt@ksu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] ludios_wpull: 3.0.9 -> 5.0.3
Date: Fri, 21 Jun 2024 21:32:54 +0000
Message-ID: <321601.patch.7417f4b667fa@nixpkgs.nixlore.dev>
In-Reply-To: <321601@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601/commits/7417f4b667fa6210bfa5d541a3024ab8a2175295
X-GitHub-Login: pastly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ludios_wpull/default.nix   | 67 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 -
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 69 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/ludios_wpull/default.nix

diff --git a/pkgs/development/python-modules/ludios_wpull/default.nix b/pkgs/development/python-modules/ludios_wpull/default.nix
new file mode 100644
index 000000000000..747ab7ce79ad
--- /dev/null
+++ b/pkgs/development/python-modules/ludios_wpull/default.nix
@@ -0,0 +1,67 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fetchPypi
+, chardet
+, dnspython
+, html5-parser
+, lxml
+, namedlist
+, psutil
+, setuptools
+, sqlalchemy
+, tornado
+, yapsy
+, python
+, pythonOlder
+# Override Python packages using
+# self: super: { pkg = super.pkg.overridePythonAttrs (oldAttrs: { ... }); }
+# Applied after defaultOverrides
+, packageOverrides ? self: super: {}
+}:
+
+let
+  defaultOverrides = [
+    # override the version of packages pinned in pyproject.toml
+    (self: super: {
+      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {
+        version = "2.0.23";
+        src = oldAttrs.src.override {
+          inherit version;
+          rev = "refs/tags/rel_${lib.replaceStrings [ "." ] [ "_" ] version}";
+          hash = "sha256-UIQlYsiZk1fzxDxKHNTBL06Ua/xPZQ15H5coEdkWc90=";
+        };
+      });
+    })
+  ];
+  py = python.override {
+    # Put packageOverrides at the start so they are applied after defaultOverrides
+    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) ([ packageOverrides ] ++ defaultOverrides);
+  };
+in with py.pkgs; buildPythonPackage rec {
+  pname = "ludios_wpull";
+  version = "5.0.3";
+
+  disabled = pythonOlder "3.12";
+
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    rev = version;
+    owner = "ArchiveTeam";
+    repo = "ludios_wpull";
+    hash = "sha256-TAyqgp5KOvwXMzb66meVX1iPWQihb3nSCYmikt0xeOU=";
+  };
+
+  propagatedBuildInputs = [ chardet dnspython html5-parser lxml namedlist psutil setuptools py.pkgs.sqlalchemy tornado yapsy ];
+
+  # Test suite has tests that fail on all platforms
+  doCheck = false;
+
+  meta = {
+    description = "Web crawler; fork of wpull used by grab-site";
+    homepage = "https://github.com/ArchiveTeam/ludios_wpull";
+    license = lib.licenses.gpl3;
+    broken = lib.versions.major tornado.version != "6";
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 09a3029bda53..c387aa0dcf07 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -280,7 +280,6 @@ mapAliases ({
   logilab_astng = throw "logilab-astng has not been released since 2013 and is unmaintained"; # added 2022-11-29
   logilab_common = logilab-common; # added 2022-11-21
   loo-py = loopy; # added 2022-05-03
-  ludios_wpull = throw "ludios_wpull has been removed because it's unmaintained and broken"; # added 2023-11-12
   lcov_cobertura = lcov-cobertura; # added 2024-01-07
   Mako = mako; # added 2023-02-19
   Markups = markups; # added 2022-02-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 17bc295d63f0..b738c528fc9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7138,6 +7138,8 @@ self: super: with self; {
 
   luddite = callPackage ../development/python-modules/luddite { };
 
+  ludios_wpull = callPackage ../development/python-modules/ludios_wpull { };
+
   luftdaten = callPackage ../development/python-modules/luftdaten { };
 
   luhn = callPackage ../development/python-modules/luhn { };
