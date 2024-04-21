From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.backports-shutil-get-terminal-size: rename from 'backports_shutil_get_terminal_size'
Date: Sun, 21 Apr 2024 18:28:44 +0000
Message-ID: <305808.patch.0ced46e7812f@nixpkgs.nixlore.dev>
In-Reply-To: <305808@nixpkgs.nixlore.dev>
References: <305808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305808/commits/0ced46e7812fb4fe2e23ea3964a49da17142de18
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 35 +++++++++++++++++++
 .../default.nix                               | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 37 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/development/python-modules/backports-shutil-get-terminal-size/default.nix
 delete mode 100644 pkgs/development/python-modules/backports_shutil_get_terminal_size/default.nix

diff --git a/pkgs/development/python-modules/backports-shutil-get-terminal-size/default.nix b/pkgs/development/python-modules/backports-shutil-get-terminal-size/default.nix
new file mode 100644
index 000000000000..237cde584ebd
--- /dev/null
+++ b/pkgs/development/python-modules/backports-shutil-get-terminal-size/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytest
+, pythonOlder
+}:
+
+if !(pythonOlder "3.3") then null else buildPythonPackage {
+  pname = "backports-shutil-get-terminal-size";
+  version = "unstable-2016-02-21";
+
+  # there have been numerous fixes committed since the initial release.
+  # Most notably fixing a problem where the backport would always return
+  # terminal size 0. See https://trac.sagemath.org/ticket/25320#comment:5.
+  # Unfortunately the maintainer seems inactive and has not responded to
+  # a request for a new release since 2016:
+  # https://github.com/chrippa/backports.shutil_get_terminal_size/issues/7
+  src = fetchFromGitHub {
+    owner = "chrippa";
+    repo = "backports.shutil_get_terminal_size";
+    rev = "159e269450dbf37c3a837f6ea7e628d59acbb96a";
+    sha256 = "17sgv8vg0xxfdnca45l1mmwwvj29gich5c8kqznnj51kfccch7sg";
+  };
+
+  nativeCheckInputs = [
+    pytest
+  ];
+
+  meta = with lib; {
+    description = "A backport of the get_terminal_size function from Python 3.3’s shutil.";
+    homepage = "https://github.com/chrippa/backports.shutil_get_terminal_size";
+    license = with licenses; [ mit ];
+    maintainers = teams.sage.members;
+  };
+}
diff --git a/pkgs/development/python-modules/backports_shutil_get_terminal_size/default.nix b/pkgs/development/python-modules/backports_shutil_get_terminal_size/default.nix
deleted file mode 100644
index aec6077dd766..000000000000
--- a/pkgs/development/python-modules/backports_shutil_get_terminal_size/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, pytest
-, pythonOlder
-}:
-
-if !(pythonOlder "3.3") then null else buildPythonPackage {
-  pname = "backports.shutil_get_terminal_size";
-  version = "unstable-2016-02-21";
-
-  # there have been numerous fixes committed since the initial release.
-  # Most notably fixing a problem where the backport would always return
-  # terminal size 0. See https://trac.sagemath.org/ticket/25320#comment:5.
-  # Unfortunately the maintainer seems inactive and has not responded to
-  # a request for a new release since 2016:
-  # https://github.com/chrippa/backports.shutil_get_terminal_size/issues/7
-  src = fetchFromGitHub {
-    owner = "chrippa";
-    repo = "backports.shutil_get_terminal_size";
-    rev = "159e269450dbf37c3a837f6ea7e628d59acbb96a";
-    sha256 = "17sgv8vg0xxfdnca45l1mmwwvj29gich5c8kqznnj51kfccch7sg";
-  };
-
-  nativeCheckInputs = [
-    pytest
-  ];
-
-  meta = with lib; {
-    description = "A backport of the get_terminal_size function from Python 3.3’s shutil.";
-    homepage = "https://github.com/chrippa/backports.shutil_get_terminal_size";
-    license = with licenses; [ mit ];
-    maintainers = teams.sage.members;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4a4a5addeac0..26d99eb9265f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -57,6 +57,7 @@ mapAliases ({
   Babel = babel; # added 2022-05-06
   backports_csv = throw "backports_csv has been removed, since we no longer need to backport to python2"; # added 2023-07-28
   backports_functools_lru_cache = throw "backports_functools_lru_cache has been removed, since we no longer need to backport to python3.2"; # added 2023-07-28
+  backports_shutil_get_terminal_size = backports-shutil-get-terminal-size; # added 2024-04-21
   backports_tempfile = throw "backports_tempfile has been removed, since we no longer need to backport to python3.3"; # added 2023-07-28
   backports_unittest-mock = throw "backports_unittest-mock has been removed, since we no longer need to backport to python3.2"; # added 2023-07-28
   backports_weakref = throw "backports_weakref has been removed, since we no longer need to backport to python3.3"; # added 2023-07-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ccfa2087a5f..552601b19d89 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1352,7 +1352,7 @@ self: super: with self; {
 
   backports-entry-points-selectable = callPackage ../development/python-modules/backports-entry-points-selectable { };
 
-  backports_shutil_get_terminal_size = callPackage ../development/python-modules/backports_shutil_get_terminal_size { };
+  backports-shutil-get-terminal-size = callPackage ../development/python-modules/backports-shutil-get-terminal-size { };
 
   backports-shutil-which = callPackage ../development/python-modules/backports-shutil-which { };
 
