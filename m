From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] git-branchstack: get rid of rec
Date: Sun, 13 Oct 2024 17:32:51 +0000
Message-ID: <348315.patch.843db916ec7f@nixpkgs.nixlore.dev>
In-Reply-To: <348315@nixpkgs.nixlore.dev>
References: <348315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348315/commits/843db916ec7f142ebb742ae45b46f8a78ecce709
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-branchstack/package.nix | 44 +++++++++++----------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/gi/git-branchstack/package.nix b/pkgs/by-name/gi/git-branchstack/package.nix
index 0ff5568034c1..e70814e9e852 100644
--- a/pkgs/by-name/gi/git-branchstack/package.nix
+++ b/pkgs/by-name/gi/git-branchstack/package.nix
@@ -1,26 +1,30 @@
-{ lib
-, fetchPypi
-, python3Packages
+{
+  lib,
+  fetchPypi,
+  python3Packages,
 }:
 
-python3Packages.buildPythonApplication rec {
-  pname = "git-branchstack";
-  version = "0.2.0";
-
-  src = fetchPypi {
+let
+  self = python3Packages.buildPythonApplication {
     pname = "git-branchstack";
-    inherit version;
-    hash = "sha256-gja93LOcVCQ6l+Cygvsm+3uomvxtvUl6t23GIb/tKyQ=";
-  };
+    version = "0.2.0";
+
+    src = fetchPypi {
+      pname = "git-branchstack";
+      inherit (self) version;
+      hash = "sha256-gja93LOcVCQ6l+Cygvsm+3uomvxtvUl6t23GIb/tKyQ=";
+    };
 
-  buildInputs = with python3Packages; [
-    git-revise
-  ];
+    buildInputs = with python3Packages; [
+      git-revise
+    ];
 
-  meta = with lib; {
-    homepage = "https://github.com/krobelus/git-branchstack";
-    description = "Efficiently manage Git branches without leaving your local branch";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
+    meta = {
+      homepage = "https://github.com/krobelus/git-branchstack";
+      description = "Efficiently manage Git branches without leaving your local branch";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ AndersonTorres ];
+    };
   };
-}
+in
+self
