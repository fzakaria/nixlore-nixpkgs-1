From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] git-up: modernize
Date: Sat, 26 Apr 2025 15:37:44 +0000
Message-ID: <402064.patch.854b06b4656b@nixpkgs.nixlore.dev>
In-Reply-To: <402064@nixpkgs.nixlore.dev>
References: <402064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402064/commits/854b06b4656bb3804946b3b974c9bb05245a876a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-up/default.nix     | 43 +++++++++----------
 1 file changed, 20 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/version-management/git-up/default.nix b/pkgs/applications/version-management/git-up/default.nix
index fb799c78e417..a63266e5e0c8 100644
--- a/pkgs/applications/version-management/git-up/default.nix
+++ b/pkgs/applications/version-management/git-up/default.nix
@@ -1,11 +1,12 @@
 {
   lib,
-  pythonPackages,
   fetchPypi,
+  python3Packages,
+  writableTmpDirAsHomeHook,
   git,
 }:
 
-pythonPackages.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "git-up";
   version = "2.3.0";
   format = "pyproject";
@@ -20,45 +21,41 @@ pythonPackages.buildPythonApplication rec {
     "termcolor"
   ];
 
-  nativeBuildInputs = with pythonPackages; [
+  nativeBuildInputs = with python3Packages; [
     poetry-core
   ];
 
-  # git should be on path for tool to work correctly
-  propagatedBuildInputs =
-    [
-      git
-    ]
-    ++ (with pythonPackages; [
-      colorama
-      gitpython
-      termcolor
-    ]);
+  # required in PATH for tool to work
+  propagatedBuildInputs = [ git ];
+
+  dependencies = with python3Packages; [
+    colorama
+    gitpython
+    termcolor
+  ];
 
   nativeCheckInputs = [
     git
-    pythonPackages.pytest7CheckHook
+    python3Packages.pytest7CheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  # 1. git fails to run as it cannot detect the email address, so we set it
-  # 2. $HOME is by default not a valid dir, so we have to set that too
-  # https://github.com/NixOS/nixpkgs/issues/12591
+  # git fails without email address
   preCheck = ''
-    export HOME=$TMPDIR
     git config --global user.email "nobody@example.com"
     git config --global user.name "Nobody"
   '';
 
   postInstall = ''
-    rm -r $out/${pythonPackages.python.sitePackages}/PyGitUp/tests
+    rm -r $out/${python3Packages.python.sitePackages}/PyGitUp/tests
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/msiemens/PyGitUp";
     description = "Git pull replacement that rebases all local branches when pulling";
-    license = licenses.mit;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = platforms.all;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    platforms = lib.platforms.all;
     mainProgram = "git-up";
   };
 }
