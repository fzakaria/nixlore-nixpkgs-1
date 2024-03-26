From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] robotframework-tidy: move from python3Packages.robotframework-tidy
Date: Tue, 26 Mar 2024 09:20:55 +0000
Message-ID: <299133.patch.3a63585e611a@nixpkgs.nixlore.dev>
In-Reply-To: <299133@nixpkgs.nixlore.dev>
References: <299133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299133/commits/3a63585e611af58c0dfbe3171dcac2a130fba85e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82754c4dee7828280f84dd2cd052d0ba65e1e477)
---
 .../ro/robotframework-tidy/package.nix        | 42 +++++++++++++++++
 .../robotframework-tidy/default.nix           | 46 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 42 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/ro/robotframework-tidy/package.nix
 delete mode 100644 pkgs/development/python-modules/robotframework-tidy/default.nix

diff --git a/pkgs/by-name/ro/robotframework-tidy/package.nix b/pkgs/by-name/ro/robotframework-tidy/package.nix
new file mode 100644
index 000000000000..7acac862a50f
--- /dev/null
+++ b/pkgs/by-name/ro/robotframework-tidy/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "robotframework-tidy";
+  version = "4.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MarketSquare";
+    repo = "robotframework-tidy";
+    rev = version;
+    hash = "sha256-pWW7Ex184WgnPfqHg5qQjfE+9UPvCmE5pwkY8jrp9bI=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    robotframework
+    click
+    colorama
+    pathspec
+    tomli
+    rich-click
+    jinja2
+    tomli-w
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "Code autoformatter for Robot Framework";
+    homepage = "https://robotidy.readthedocs.io";
+    changelog = "https://github.com/MarketSquare/robotframework-tidy/blob/main/docs/releasenotes/${version}.rst";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ otavio ];
+    mainProgram = "robotidy";
+  };
+}
diff --git a/pkgs/development/python-modules/robotframework-tidy/default.nix b/pkgs/development/python-modules/robotframework-tidy/default.nix
deleted file mode 100644
index f89e7c88c78a..000000000000
--- a/pkgs/development/python-modules/robotframework-tidy/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  robotframework,
-  click,
-  colorama,
-  pathspec,
-  tomli,
-  rich-click,
-  jinja2,
-}:
-
-buildPythonPackage rec {
-  pname = "robotframework-tidy";
-  version = "4.11.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "MarketSquare";
-    repo = "robotframework-tidy";
-    rev = "${version}";
-    hash = "sha256-pWW7Ex184WgnPfqHg5qQjfE+9UPvCmE5pwkY8jrp9bI=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    robotframework
-    click
-    colorama
-    pathspec
-    tomli
-    rich-click
-    jinja2
-  ];
-
-  meta = with lib; {
-    changelog = "https://github.com/MarketSquare/robotframework-tidy/blob/main/docs/releasenotes/${version}.rst";
-    description = "Code autoformatter for Robot Framework";
-    homepage = "https://robotidy.readthedocs.io";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ otavio ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db2a4520e34e..2c35edd35826 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12422,8 +12422,6 @@ self: super: with self; {
 
   robotframework-sshlibrary = callPackage ../development/python-modules/robotframework-sshlibrary { };
 
-  robotframework-tidy = callPackage ../development/python-modules/robotframework-tidy { };
-
   robotframework-tools = callPackage ../development/python-modules/robotframework-tools { };
 
   robotstatuschecker = callPackage ../development/python-modules/robotstatuschecker { };
