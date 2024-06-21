From: "Matt Traudt" <sirmatt@ksu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] ludios_wpull: move to by-name, address feedback (#321601)
Date: Fri, 21 Jun 2024 21:33:02 +0000
Message-ID: <321601.patch.711058531067@nixpkgs.nixlore.dev>
In-Reply-To: <321601@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601/commits/71105853106759a8dcc9395661ba5795d913fc64
X-GitHub-Login: pastly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/ludios_wpull/package.nix      | 68 +++++++++++++++++++
 .../python-modules/ludios_wpull/default.nix   | 68 -------------------
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 70 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/lu/ludios_wpull/package.nix
 delete mode 100644 pkgs/development/python-modules/ludios_wpull/default.nix

diff --git a/pkgs/by-name/lu/ludios_wpull/package.nix b/pkgs/by-name/lu/ludios_wpull/package.nix
new file mode 100644
index 000000000000..ff37b73150ff
--- /dev/null
+++ b/pkgs/by-name/lu/ludios_wpull/package.nix
@@ -0,0 +1,68 @@
+{ lib
+, buildPythonApplication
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
+in with py.pkgs; buildPythonApplication rec {
+  pname = "ludios_wpull";
+  version = "5.0.3";
+
+  disabled = pythonOlder "3.12";
+
+  pyproject = true;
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
+    maintainers = with lib.maintainers; [ ivan ];
+    broken = lib.versions.major tornado.version != "6";
+  };
+}
diff --git a/pkgs/development/python-modules/ludios_wpull/default.nix b/pkgs/development/python-modules/ludios_wpull/default.nix
deleted file mode 100644
index 99acfde2c821..000000000000
--- a/pkgs/development/python-modules/ludios_wpull/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, fetchPypi
-, chardet
-, dnspython
-, html5-parser
-, lxml
-, namedlist
-, psutil
-, setuptools
-, sqlalchemy
-, tornado
-, yapsy
-, python
-, pythonOlder
-# Override Python packages using
-# self: super: { pkg = super.pkg.overridePythonAttrs (oldAttrs: { ... }); }
-# Applied after defaultOverrides
-, packageOverrides ? self: super: {}
-}:
-
-let
-  defaultOverrides = [
-    # override the version of packages pinned in pyproject.toml
-    (self: super: {
-      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {
-        version = "2.0.23";
-        src = oldAttrs.src.override {
-          inherit version;
-          rev = "refs/tags/rel_${lib.replaceStrings [ "." ] [ "_" ] version}";
-          hash = "sha256-UIQlYsiZk1fzxDxKHNTBL06Ua/xPZQ15H5coEdkWc90=";
-        };
-      });
-    })
-  ];
-  py = python.override {
-    # Put packageOverrides at the start so they are applied after defaultOverrides
-    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) ([ packageOverrides ] ++ defaultOverrides);
-  };
-in with py.pkgs; buildPythonPackage rec {
-  pname = "ludios_wpull";
-  version = "5.0.3";
-
-  disabled = pythonOlder "3.12";
-
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    rev = version;
-    owner = "ArchiveTeam";
-    repo = "ludios_wpull";
-    hash = "sha256-TAyqgp5KOvwXMzb66meVX1iPWQihb3nSCYmikt0xeOU=";
-  };
-
-  propagatedBuildInputs = [ chardet dnspython html5-parser lxml namedlist psutil setuptools py.pkgs.sqlalchemy tornado yapsy ];
-
-  # Test suite has tests that fail on all platforms
-  doCheck = false;
-
-  meta = {
-    description = "Web crawler; fork of wpull used by grab-site";
-    homepage = "https://github.com/ArchiveTeam/ludios_wpull";
-    license = lib.licenses.gpl3;
-    maintainers = with maintainers; [ ivan ];
-    broken = lib.versions.major tornado.version != "6";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5020c42dfb9..5d2800a17b67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8712,6 +8712,8 @@ with pkgs;
 
   lucky-cli = callPackage ../development/web/lucky-cli { };
 
+  ludios_wpull = python312Packages.callPackage ../by-name/lu/ludios_wpull/package.nix { };
+
   mac-fdisk = callPackage ../tools/system/mac-fdisk { };
 
   partclone = callPackage ../tools/backup/partclone { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b738c528fc9f..17bc295d63f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7138,8 +7138,6 @@ self: super: with self; {
 
   luddite = callPackage ../development/python-modules/luddite { };
 
-  ludios_wpull = callPackage ../development/python-modules/ludios_wpull { };
-
   luftdaten = callPackage ../development/python-modules/luftdaten { };
 
   luhn = callPackage ../development/python-modules/luhn { };
