From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-remote-codecommit: 1.15.1 -> 1.17
Date: Sat, 22 Feb 2025 01:59:04 +0000
Message-ID: <384113.patch.99f06cd6f573@nixpkgs.nixlore.dev>
In-Reply-To: <384113@nixpkgs.nixlore.dev>
References: <384113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384113/commits/99f06cd6f573a36d3d85ea46b41d1ace3aaf4506
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-remote-codecommit/default.nix         | 39 +++++++++----------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 19 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/version-management/git-remote-codecommit/default.nix b/pkgs/applications/version-management/git-remote-codecommit/default.nix
index 1b0310de1e76..210607e6f151 100644
--- a/pkgs/applications/version-management/git-remote-codecommit/default.nix
+++ b/pkgs/applications/version-management/git-remote-codecommit/default.nix
@@ -5,12 +5,10 @@
   awscli,
 }:
 
-with python3Packages;
-
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "git-remote-codecommit";
-  version = "1.15.1";
-  disabled = !isPy3k;
+  version = "1.17";
+  disabled = !python3Packages.isPy3k;
 
   # The check dependency awscli has some overrides
   # which yield a different botocore.
@@ -21,24 +19,23 @@ buildPythonApplication rec {
 
   src = fetchFromGitHub {
     owner = "aws";
-    repo = pname;
-    rev = version;
-    sha256 = "1vvp7i8ghmq72v57f6smh441h35xnr5ar628q2mr40bzvcifwymw";
+    repo = "git-remote-codecommit";
+    tag = version;
+    hash = "sha256-8heI0Oyfhuvshedw+Eqmwd+e9cOHdDt4O588dplqv/k=";
   };
 
-  propagatedBuildInputs = [ botocore ];
-
-  nativeCheckInputs = [
-    pytest
-    mock
-    flake8
-    tox
-    awscli
-  ];
-
-  checkPhase = ''
-    pytest
-  '';
+  dependencies = with python3Packages; [ botocore ];
+
+  nativeCheckInputs =
+    [
+      awscli
+    ]
+    ++ (with python3Packages; [
+      pytestCheckHook
+      mock
+      flake8
+      tox
+    ]);
 
   meta = {
     description = "Git remote prefix to simplify pushing to and pulling from CodeCommit";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6867e25b744..7442e6d59412 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1240,7 +1240,7 @@ with pkgs;
     util-linux = if stdenv.hostPlatform.isLinux then util-linuxMinimal else util-linux;
   };
 
-  git-remote-codecommit = python3Packages.callPackage ../applications/version-management/git-remote-codecommit { };
+  git-remote-codecommit = callPackage ../applications/version-management/git-remote-codecommit { };
 
   gitRepo = git-repo;
   git-repo-updater = python3Packages.callPackage ../applications/version-management/git-repo-updater { };
