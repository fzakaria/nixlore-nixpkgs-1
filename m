From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] bump2version: move to python-modules
Date: Sat, 10 Aug 2024 15:25:17 +0000
Message-ID: <333709.patch.814cecf7451a@nixpkgs.nixlore.dev>
In-Reply-To: <333709@nixpkgs.nixlore.dev>
References: <333709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333709/commits/814cecf7451a6c28e469b09894b70e3a8d5f017e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bump2version/default.nix                  | 46 ----------------
 .../python-modules/bump2version/default.nix   | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 55 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/version-management/bump2version/default.nix
 create mode 100644 pkgs/development/python-modules/bump2version/default.nix

diff --git a/pkgs/applications/version-management/bump2version/default.nix b/pkgs/applications/version-management/bump2version/default.nix
deleted file mode 100644
index 86d1618cc48d..000000000000
--- a/pkgs/applications/version-management/bump2version/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, buildPythonApplication
-, fetchFromGitHub
-, pytestCheckHook
-, pythonOlder
-, testfixtures
-}:
-
-buildPythonApplication rec {
-  pname = "bump2version";
-  version = "1.0.1";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    owner = "c4urself";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-j6HKi3jTwSgGBrA8PCJJNg+yQqRMo1aqaLgPGf4KAKU=";
-  };
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    testfixtures
-  ];
-
-  disabledTests = [
-    # X's in pytest are git tests which won't run in sandbox
-    "usage_string_fork"
-    "test_usage_string"
-    "test_defaults_in_usage_with_config"
-  ];
-
-  pythonImportsCheck = [ "bumpversion" ];
-
-  meta = with lib; {
-    description = "Version-bump your software with a single command";
-    longDescription = ''
-      A small command line tool to simplify releasing software by updating
-      all version strings in your source code by the correct increment.
-    '';
-    homepage = "https://github.com/c4urself/bump2version";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jefflabonte ];
-  };
-}
diff --git a/pkgs/development/python-modules/bump2version/default.nix b/pkgs/development/python-modules/bump2version/default.nix
new file mode 100644
index 000000000000..c7bbb8f327f9
--- /dev/null
+++ b/pkgs/development/python-modules/bump2version/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  testfixtures,
+}:
+
+buildPythonPackage rec {
+  pname = "bump2version";
+  version = "1.0.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "c4urself";
+    repo = "bump2version";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-j6HKi3jTwSgGBrA8PCJJNg+yQqRMo1aqaLgPGf4KAKU=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    testfixtures
+  ];
+
+  disabledTests = [
+    # X's in pytest are git tests which won't run in sandbox
+    "usage_string_fork"
+    "test_usage_string"
+    "test_defaults_in_usage_with_config"
+  ];
+
+  pythonImportsCheck = [ "bumpversion" ];
+
+  meta = with lib; {
+    description = "Version-bump your software with a single command";
+    longDescription = ''
+      A small command line tool to simplify releasing software by updating
+      all version strings in your source code by the correct increment.
+    '';
+    homepage = "https://github.com/c4urself/bump2version";
+    changelog = "https://github.com/c4urself/bump2version/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jefflabonte ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d3e8e80c3f5..de766359e319 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2147,7 +2147,7 @@ with pkgs;
 
   bitbucket-server-cli = callPackage ../applications/version-management/bitbucket-server-cli { };
 
-  bump2version = python3Packages.callPackage ../applications/version-management/bump2version { };
+  bump2version = with python3Packages; toPythonApplication bump2version;
 
   cgit = callPackage ../applications/version-management/cgit { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9320c4ec1ff9..fd6b7e342a8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1893,6 +1893,8 @@ self: super: with self; {
 
   buildcatrust = callPackage ../development/python-modules/buildcatrust { };
 
+  bump2version = callPackage ../development/python-modules/bump2version { };
+
   bumps = callPackage ../development/python-modules/bumps { };
 
   bunch = callPackage ../development/python-modules/bunch { };
