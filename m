From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] robotframework-tidy: move from python3Packages.robotframework-tidy
Date: Mon, 25 Mar 2024 19:00:14 +0000
Message-ID: <298990.patch.82754c4dee78@nixpkgs.nixlore.dev>
In-Reply-To: <298990@nixpkgs.nixlore.dev>
References: <298990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298990/commits/82754c4dee7828280f84dd2cd052d0ba65e1e477
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 472ab96dbd3e..7197a85ef138 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13093,8 +13093,6 @@ self: super: with self; {
 
   robotframework-sshlibrary = callPackage ../development/python-modules/robotframework-sshlibrary { };
 
-  robotframework-tidy = callPackage ../development/python-modules/robotframework-tidy { };
-
   robotframework-tools = callPackage ../development/python-modules/robotframework-tools { };
 
   robotstatuschecker = callPackage ../development/python-modules/robotstatuschecker { };
