From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] git-branchstack: migrate to by-name
Date: Sun, 13 Oct 2024 17:32:50 +0000
Message-ID: <348315.patch.bbf870ddd68c@nixpkgs.nixlore.dev>
In-Reply-To: <348315@nixpkgs.nixlore.dev>
References: <348315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348315/commits/bbf870ddd68c282884890760f6d655adf2372737
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-branchstack/default.nix               | 26 -------------------
 pkgs/by-name/gi/git-branchstack/package.nix   | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 26 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-branchstack/default.nix
 create mode 100644 pkgs/by-name/gi/git-branchstack/package.nix

diff --git a/pkgs/applications/version-management/git-branchstack/default.nix b/pkgs/applications/version-management/git-branchstack/default.nix
deleted file mode 100644
index 0ff5568034c1..000000000000
--- a/pkgs/applications/version-management/git-branchstack/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib
-, fetchPypi
-, python3Packages
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "git-branchstack";
-  version = "0.2.0";
-
-  src = fetchPypi {
-    pname = "git-branchstack";
-    inherit version;
-    hash = "sha256-gja93LOcVCQ6l+Cygvsm+3uomvxtvUl6t23GIb/tKyQ=";
-  };
-
-  buildInputs = with python3Packages; [
-    git-revise
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/krobelus/git-branchstack";
-    description = "Efficiently manage Git branches without leaving your local branch";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/by-name/gi/git-branchstack/package.nix b/pkgs/by-name/gi/git-branchstack/package.nix
new file mode 100644
index 000000000000..0ff5568034c1
--- /dev/null
+++ b/pkgs/by-name/gi/git-branchstack/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchPypi
+, python3Packages
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "git-branchstack";
+  version = "0.2.0";
+
+  src = fetchPypi {
+    pname = "git-branchstack";
+    inherit version;
+    hash = "sha256-gja93LOcVCQ6l+Cygvsm+3uomvxtvUl6t23GIb/tKyQ=";
+  };
+
+  buildInputs = with python3Packages; [
+    git-revise
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/krobelus/git-branchstack";
+    description = "Efficiently manage Git branches without leaving your local branch";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b91c5fcebc3e..3e2416748fc2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2191,8 +2191,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
 
-  git-branchstack = callPackage ../applications/version-management/git-branchstack { };
-
   git-bug = callPackage ../applications/version-management/git-bug { };
 
   git-bug-migration = callPackage ../applications/version-management/git-bug-migration { };
