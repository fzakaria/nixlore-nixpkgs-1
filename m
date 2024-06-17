From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] eask: migrate to pkgs/by-name
Date: Mon, 17 Jun 2024 22:03:51 +0000
Message-ID: <320621.patch.89b6ee2b7616@nixpkgs.nixlore.dev>
In-Reply-To: <320621@nixpkgs.nixlore.dev>
References: <320621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320621/commits/89b6ee2b7616372ecb25ab8245345881b723fefb
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/eask/package.nix        | 29 +++++++++++++++++++++++++
 pkgs/development/tools/eask/default.nix | 29 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/ea/eask/package.nix
 delete mode 100644 pkgs/development/tools/eask/default.nix

diff --git a/pkgs/by-name/ea/eask/package.nix b/pkgs/by-name/ea/eask/package.nix
new file mode 100644
index 000000000000..4c1e10d473a2
--- /dev/null
+++ b/pkgs/by-name/ea/eask/package.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+}:
+
+buildNpmPackage rec {
+  pname = "eask";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "emacs-eask";
+    repo = "cli";
+    rev = version;
+    hash = "sha256-bTig1g9G/2NYlvlo6TBMIQjmCqaC8AOwvTiPDbLv//Q=";
+  };
+
+  npmDepsHash = "sha256-JEk+dbLndXn8Bfz9HZWzY9Blk2ZyEf5AH6M4+X1uwaM=";
+
+  dontBuild = true;
+
+  meta = {
+    changelog = "https://github.com/emacs-eask/cli/blob/${src.rev}/CHANGELOG.md";
+    description = "CLI for building, runing, testing, and managing your Emacs Lisp dependencies";
+    homepage = "https://emacs-eask.github.io/";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "eask";
+    maintainers = with lib.maintainers; [ jcs090218 ];
+  };
+}
diff --git a/pkgs/development/tools/eask/default.nix b/pkgs/development/tools/eask/default.nix
deleted file mode 100644
index 4c1e10d473a2..000000000000
--- a/pkgs/development/tools/eask/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
-}:
-
-buildNpmPackage rec {
-  pname = "eask";
-  version = "0.10.0";
-
-  src = fetchFromGitHub {
-    owner = "emacs-eask";
-    repo = "cli";
-    rev = version;
-    hash = "sha256-bTig1g9G/2NYlvlo6TBMIQjmCqaC8AOwvTiPDbLv//Q=";
-  };
-
-  npmDepsHash = "sha256-JEk+dbLndXn8Bfz9HZWzY9Blk2ZyEf5AH6M4+X1uwaM=";
-
-  dontBuild = true;
-
-  meta = {
-    changelog = "https://github.com/emacs-eask/cli/blob/${src.rev}/CHANGELOG.md";
-    description = "CLI for building, runing, testing, and managing your Emacs Lisp dependencies";
-    homepage = "https://emacs-eask.github.io/";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "eask";
-    maintainers = with lib.maintainers; [ jcs090218 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5500c6652448..df4f8845f4de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18547,8 +18547,6 @@ with pkgs;
 
   dwz = callPackage ../development/tools/misc/dwz { };
 
-  eask = callPackage ../development/tools/eask { };
-
   easypdkprog = callPackage ../development/embedded/easypdkprog { };
 
   editorconfig-checker = callPackage ../development/tools/misc/editorconfig-checker { };
