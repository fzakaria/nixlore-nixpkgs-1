From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] git-branchstack: use standard callPackage
Date: Sun, 13 Oct 2024 17:32:49 +0000
Message-ID: <348315.patch.99b6e99ac284@nixpkgs.nixlore.dev>
In-Reply-To: <348315@nixpkgs.nixlore.dev>
References: <348315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348315/commits/99b6e99ac284ec8e5987b113777a44a8fb0e4ada
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-branchstack/default.nix | 14 +++++++-------
 pkgs/top-level/all-packages.nix                    |  2 +-
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/version-management/git-branchstack/default.nix b/pkgs/applications/version-management/git-branchstack/default.nix
index b536642cbf55..0ff5568034c1 100644
--- a/pkgs/applications/version-management/git-branchstack/default.nix
+++ b/pkgs/applications/version-management/git-branchstack/default.nix
@@ -1,26 +1,26 @@
 { lib
 , fetchPypi
-, buildPythonApplication
-, git-revise
+, python3Packages
 }:
 
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "git-branchstack";
   version = "0.2.0";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "git-branchstack";
+    inherit version;
     hash = "sha256-gja93LOcVCQ6l+Cygvsm+3uomvxtvUl6t23GIb/tKyQ=";
   };
 
-  buildInputs = [
+  buildInputs = with python3Packages; [
     git-revise
   ];
 
   meta = with lib; {
     homepage = "https://github.com/krobelus/git-branchstack";
     description = "Efficiently manage Git branches without leaving your local branch";
-    license = licenses.mit;
-    maintainers = [ maintainers.AndersonTorres ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d325c2dfeadb..b91c5fcebc3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2191,7 +2191,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
 
-  git-branchstack = python3.pkgs.callPackage ../applications/version-management/git-branchstack { };
+  git-branchstack = callPackage ../applications/version-management/git-branchstack { };
 
   git-bug = callPackage ../applications/version-management/git-bug { };
 
