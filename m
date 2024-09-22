From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.blacken-docs: move from top-level
Date: Sun, 22 Sep 2024 01:44:01 +0000
Message-ID: <343632.patch.8a242099b860@nixpkgs.nixlore.dev>
In-Reply-To: <343632@nixpkgs.nixlore.dev>
References: <343632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343632/commits/8a242099b8601f5c0c11a45bcf935fac3276f685
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need it as a Python module for nbqa.
---
 .../python-modules/blacken-docs/default.nix   | 42 +++++++++++++++++++
 pkgs/tools/misc/blacken-docs/default.nix      | 39 -----------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 45 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/development/python-modules/blacken-docs/default.nix
 delete mode 100644 pkgs/tools/misc/blacken-docs/default.nix

diff --git a/pkgs/development/python-modules/blacken-docs/default.nix b/pkgs/development/python-modules/blacken-docs/default.nix
new file mode 100644
index 000000000000..7370471c2604
--- /dev/null
+++ b/pkgs/development/python-modules/blacken-docs/default.nix
@@ -0,0 +1,42 @@
+{
+  black,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "blacken-docs";
+  version = "1.15.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adamchainz";
+    repo = "blacken-docs";
+    rev = version;
+    hash = "sha256-3FGuFOAHCcybPwujWlh58NWtuF5CebaKTgBWgCGpSL8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    black
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/adamchainz/blacken-docs";
+    changelog = "https://github.com/adamchainz/blacken-docs/blob/${src.rev}/CHANGELOG.rst";
+    description = "Run Black on Python code blocks in documentation files";
+    license = licenses.mit;
+    maintainers = with maintainers; [ l0b0 ];
+    mainProgram = "blacken-docs";
+  };
+}
diff --git a/pkgs/tools/misc/blacken-docs/default.nix b/pkgs/tools/misc/blacken-docs/default.nix
deleted file mode 100644
index 434f684b78d2..000000000000
--- a/pkgs/tools/misc/blacken-docs/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ black
-, fetchFromGitHub
-, lib
-, python3
-}:
-python3.pkgs.buildPythonApplication rec {
-  pname = "blacken-docs";
-  version = "1.15.0";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "adamchainz";
-    repo = "blacken-docs";
-    rev = version;
-    hash = "sha256-3FGuFOAHCcybPwujWlh58NWtuF5CebaKTgBWgCGpSL8=";
-  };
-
-  nativeBuildInputs = [
-    python3.pkgs.setuptools
-  ];
-
-  propagatedBuildInputs = [
-    black
-  ];
-
-  nativeCheckInputs = [
-    black
-    python3.pkgs.pytestCheckHook
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/adamchainz/blacken-docs";
-    changelog = "https://github.com/adamchainz/blacken-docs/blob/${src.rev}/CHANGELOG.rst";
-    description = "Run Black on Python code blocks in documentation files";
-    license = licenses.mit;
-    maintainers = with maintainers; [ l0b0 ];
-    mainProgram = "blacken-docs";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c874ee7429e3..cce8fa3b248f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6605,7 +6605,7 @@ with pkgs;
 
   bbin = callPackage ../development/tools/bbin { };
 
-  blacken-docs = callPackage ../tools/misc/blacken-docs { };
+  blacken-docs = with python3Packages; toPythonApplication blacken-docs;
 
   bore = callPackage ../tools/networking/bore {
     inherit (darwin) Libsystem;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74cb990650ae..62bcc9a550c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1667,6 +1667,8 @@ self: super: with self; {
 
   black = callPackage ../development/python-modules/black { };
 
+  blacken-docs = callPackage ../development/python-modules/blacken-docs { };
+
   blackjax = callPackage ../development/python-modules/blackjax { };
 
   black-macchiato = callPackage ../development/python-modules/black-macchiato { };
