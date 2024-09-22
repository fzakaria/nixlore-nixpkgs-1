From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stylelint: move to by-name
Date: Sun, 22 Sep 2024 14:25:12 +0000
Message-ID: <343730.patch.7c84974f5bf1@nixpkgs.nixlore.dev>
In-Reply-To: <343730@nixpkgs.nixlore.dev>
References: <343730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343730/commits/7c84974f5bf18acc94a029ed8bd5e508fb656d53
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stylelint/package.nix         | 32 +++++++++++++++++++
 .../tools/analysis/stylelint/default.nix      | 32 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/st/stylelint/package.nix
 delete mode 100644 pkgs/development/tools/analysis/stylelint/default.nix

diff --git a/pkgs/by-name/st/stylelint/package.nix b/pkgs/by-name/st/stylelint/package.nix
new file mode 100644
index 000000000000..ddf631ff8de5
--- /dev/null
+++ b/pkgs/by-name/st/stylelint/package.nix
@@ -0,0 +1,32 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+}:
+
+let
+  version = "16.9.0";
+in
+buildNpmPackage {
+  pname = "stylelint";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "stylelint";
+    repo = "stylelint";
+    rev = version;
+    hash = "sha256-yMj6X3VI/CKw1VdRXV+7FVJQ6rdZ4E4v069wJZq3+dg=";
+  };
+
+  npmDepsHash = "sha256-Ylkx4FPsfEZTy1y2Be0RURHooAev0Z8ew3MJ2wOXjO4=";
+
+  dontNpmBuild = true;
+
+  meta = {
+    description = "Mighty CSS linter that helps you avoid errors and enforce conventions";
+    mainProgram = "stylelint";
+    homepage = "https://stylelint.io";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+}
diff --git a/pkgs/development/tools/analysis/stylelint/default.nix b/pkgs/development/tools/analysis/stylelint/default.nix
deleted file mode 100644
index ddf631ff8de5..000000000000
--- a/pkgs/development/tools/analysis/stylelint/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  buildNpmPackage,
-  fetchFromGitHub,
-  lib,
-}:
-
-let
-  version = "16.9.0";
-in
-buildNpmPackage {
-  pname = "stylelint";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "stylelint";
-    repo = "stylelint";
-    rev = version;
-    hash = "sha256-yMj6X3VI/CKw1VdRXV+7FVJQ6rdZ4E4v069wJZq3+dg=";
-  };
-
-  npmDepsHash = "sha256-Ylkx4FPsfEZTy1y2Be0RURHooAev0Z8ew3MJ2wOXjO4=";
-
-  dontNpmBuild = true;
-
-  meta = {
-    description = "Mighty CSS linter that helps you avoid errors and enforce conventions";
-    mainProgram = "stylelint";
-    homepage = "https://stylelint.io";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ momeemt ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 587c69d8ed05..b98d576d89d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18712,8 +18712,6 @@ with pkgs;
 
   strace-analyzer = callPackage ../development/tools/misc/strace-analyzer { };
 
-  stylelint = callPackage ../development/tools/analysis/stylelint { };
-
   stylua = callPackage ../development/tools/stylua { };
 
   summon = callPackage ../development/tools/summon { };
