From: "JenChieh" <jcs090218@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eask: Rename eask -> eask-cli
Date: Fri, 06 Sep 2024 00:04:40 +0000
Message-ID: <339932.patch.e81edcaded0a@nixpkgs.nixlore.dev>
In-Reply-To: <339932@nixpkgs.nixlore.dev>
References: <339932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339932/commits/e81edcaded0ab770db700456c13e69feeeadc706
X-GitHub-Login: jcs090218
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/eask-cli/package.nix | 33 ++++++++++++++++++++++++++++
 pkgs/by-name/ea/eask/package.nix     | 33 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 3 files changed, 34 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/ea/eask-cli/package.nix
 delete mode 100644 pkgs/by-name/ea/eask/package.nix

diff --git a/pkgs/by-name/ea/eask-cli/package.nix b/pkgs/by-name/ea/eask-cli/package.nix
new file mode 100644
index 000000000000..745830c0d5a9
--- /dev/null
+++ b/pkgs/by-name/ea/eask-cli/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "eask-cli";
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
+    maintainers = with lib.maintainers; [
+      jcs090218
+      piotrkwiecinski
+    ];
+  };
+}
diff --git a/pkgs/by-name/ea/eask/package.nix b/pkgs/by-name/ea/eask/package.nix
deleted file mode 100644
index 3f7fb419795b..000000000000
--- a/pkgs/by-name/ea/eask/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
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
-    maintainers = with lib.maintainers; [
-      jcs090218
-      piotrkwiecinski
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8bc72301739f..c322fd984509 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -359,6 +359,7 @@ mapAliases ({
   ### E ###
 
   EBTKS = ebtks; # Added 2024-01-21
+  eask = eask-cli; # Added 2024-09-05
   ec2_ami_tools = ec2-ami-tools; # Added 2021-10-08
   ec2_api_tools = ec2-api-tools; # Added 2021-10-08
   ec2-utils = amazon-ec2-utils; # Added 2022-02-01
