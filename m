From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] git-up: move to by-name
Date: Sat, 26 Apr 2025 15:37:45 +0000
Message-ID: <402064.patch.a34dd0a41995@nixpkgs.nixlore.dev>
In-Reply-To: <402064@nixpkgs.nixlore.dev>
References: <402064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402064/commits/a34dd0a419955187643cbc25a7bcaedda4023a23
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-up/default.nix     | 61 -------------------
 pkgs/by-name/gi/git-up/package.nix            | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 61 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-up/default.nix
 create mode 100644 pkgs/by-name/gi/git-up/package.nix

diff --git a/pkgs/applications/version-management/git-up/default.nix b/pkgs/applications/version-management/git-up/default.nix
deleted file mode 100644
index a63266e5e0c8..000000000000
--- a/pkgs/applications/version-management/git-up/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  python3Packages,
-  writableTmpDirAsHomeHook,
-  git,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "git-up";
-  version = "2.3.0";
-  format = "pyproject";
-
-  src = fetchPypi {
-    pname = "git_up";
-    inherit version;
-    hash = "sha256-SncbnK6LxsleKRa/sSCm/8dsgPw/XJGvYfkcIeWYDy4=";
-  };
-
-  pythonRelaxDeps = [
-    "termcolor"
-  ];
-
-  nativeBuildInputs = with python3Packages; [
-    poetry-core
-  ];
-
-  # required in PATH for tool to work
-  propagatedBuildInputs = [ git ];
-
-  dependencies = with python3Packages; [
-    colorama
-    gitpython
-    termcolor
-  ];
-
-  nativeCheckInputs = [
-    git
-    python3Packages.pytest7CheckHook
-    writableTmpDirAsHomeHook
-  ];
-
-  # git fails without email address
-  preCheck = ''
-    git config --global user.email "nobody@example.com"
-    git config --global user.name "Nobody"
-  '';
-
-  postInstall = ''
-    rm -r $out/${python3Packages.python.sitePackages}/PyGitUp/tests
-  '';
-
-  meta = {
-    homepage = "https://github.com/msiemens/PyGitUp";
-    description = "Git pull replacement that rebases all local branches when pulling";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ peterhoeg ];
-    platforms = lib.platforms.all;
-    mainProgram = "git-up";
-  };
-}
diff --git a/pkgs/by-name/gi/git-up/package.nix b/pkgs/by-name/gi/git-up/package.nix
new file mode 100644
index 000000000000..a63266e5e0c8
--- /dev/null
+++ b/pkgs/by-name/gi/git-up/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+  writableTmpDirAsHomeHook,
+  git,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "git-up";
+  version = "2.3.0";
+  format = "pyproject";
+
+  src = fetchPypi {
+    pname = "git_up";
+    inherit version;
+    hash = "sha256-SncbnK6LxsleKRa/sSCm/8dsgPw/XJGvYfkcIeWYDy4=";
+  };
+
+  pythonRelaxDeps = [
+    "termcolor"
+  ];
+
+  nativeBuildInputs = with python3Packages; [
+    poetry-core
+  ];
+
+  # required in PATH for tool to work
+  propagatedBuildInputs = [ git ];
+
+  dependencies = with python3Packages; [
+    colorama
+    gitpython
+    termcolor
+  ];
+
+  nativeCheckInputs = [
+    git
+    python3Packages.pytest7CheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  # git fails without email address
+  preCheck = ''
+    git config --global user.email "nobody@example.com"
+    git config --global user.name "Nobody"
+  '';
+
+  postInstall = ''
+    rm -r $out/${python3Packages.python.sitePackages}/PyGitUp/tests
+  '';
+
+  meta = {
+    homepage = "https://github.com/msiemens/PyGitUp";
+    description = "Git pull replacement that rebases all local branches when pulling";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    platforms = lib.platforms.all;
+    mainProgram = "git-up";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 038c4fa1352b..3be6b7c1d311 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1367,10 +1367,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  git-up = callPackage ../applications/version-management/git-up {
-    pythonPackages = python3Packages;
-  };
-
   gittyup = libsForQt5.callPackage ../applications/version-management/gittyup { };
 
   lucky-commit = callPackage ../applications/version-management/lucky-commit {
