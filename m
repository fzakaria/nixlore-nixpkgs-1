From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] dvc, dvc-with-remotes: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:32 +0000
Message-ID: <295499.patch.aa7d96bbf0aa@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/aa7d96bbf0aaebc543718cf33c2c3863b4142257
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overrides can be complicated sometimes!
---
 pkgs/by-name/dv/dvc-with-remotes/package.nix | 9 +++++++++
 pkgs/by-name/dv/dvc/package.nix              | 4 ++++
 pkgs/top-level/all-packages.nix              | 9 ---------
 3 files changed, 13 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/dv/dvc-with-remotes/package.nix
 create mode 100644 pkgs/by-name/dv/dvc/package.nix

diff --git a/pkgs/by-name/dv/dvc-with-remotes/package.nix b/pkgs/by-name/dv/dvc-with-remotes/package.nix
new file mode 100644
index 000000000000..83cafab0f08e
--- /dev/null
+++ b/pkgs/by-name/dv/dvc-with-remotes/package.nix
@@ -0,0 +1,9 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication (dvc.override {
+  enableGoogle = true;
+  enableAWS = true;
+  enableAzure = true;
+  enableSSH = true;
+})
diff --git a/pkgs/by-name/dv/dvc/package.nix b/pkgs/by-name/dv/dvc/package.nix
new file mode 100644
index 000000000000..8f83c41c4b36
--- /dev/null
+++ b/pkgs/by-name/dv/dvc/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication dvc
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba8d6130d4c1..490e4c8719ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5115,15 +5115,6 @@ with pkgs;
 
   duperemove = callPackage ../tools/filesystems/duperemove { };
 
-  dvc = with python3.pkgs; toPythonApplication dvc;
-
-  dvc-with-remotes = dvc.override {
-    enableGoogle = true;
-    enableAWS = true;
-    enableAzure = true;
-    enableSSH = true;
-  };
-
   dynamic-colors = callPackage ../tools/misc/dynamic-colors { };
 
   dynamic-wallpaper = callPackage ../tools/graphics/dynamic-wallpaper { };
