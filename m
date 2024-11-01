From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] riffdiff: migrate to by-name
Date: Fri, 01 Nov 2024 17:14:26 +0000
Message-ID: <352930.patch.ac04a3ca253b@nixpkgs.nixlore.dev>
In-Reply-To: <352930@nixpkgs.nixlore.dev>
References: <352930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352930/commits/ac04a3ca253baa9558639ab9a03f44a000a0816c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riffdiff/package.nix | 23 +++++++++++++++++++++++
 pkgs/tools/text/riffdiff/default.nix | 23 -----------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 23 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/ri/riffdiff/package.nix
 delete mode 100644 pkgs/tools/text/riffdiff/default.nix

diff --git a/pkgs/by-name/ri/riffdiff/package.nix b/pkgs/by-name/ri/riffdiff/package.nix
new file mode 100644
index 000000000000..481a75e1bd12
--- /dev/null
+++ b/pkgs/by-name/ri/riffdiff/package.nix
@@ -0,0 +1,23 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "riffdiff";
+  version = "3.3.3";
+
+  src = fetchFromGitHub {
+    owner = "walles";
+    repo = "riff";
+    rev = version;
+    hash = "sha256-IdYQ8vD3ZIzqdNY4JtR8f2huV/DWOhV8FUn7tuRe7IQ=";
+  };
+
+  cargoHash = "sha256-1on4CTstEvjNLtk1RG6dcNl0XhaPYAy+U0DYn/aVzEg=";
+
+  meta = with lib; {
+    description = "Diff filter highlighting which line parts have changed";
+    homepage = "https://github.com/walles/riff";
+    license = licenses.mit;
+    maintainers = with maintainers; [ johnpyp ];
+    mainProgram = "riff";
+  };
+}
diff --git a/pkgs/tools/text/riffdiff/default.nix b/pkgs/tools/text/riffdiff/default.nix
deleted file mode 100644
index 481a75e1bd12..000000000000
--- a/pkgs/tools/text/riffdiff/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "riffdiff";
-  version = "3.3.3";
-
-  src = fetchFromGitHub {
-    owner = "walles";
-    repo = "riff";
-    rev = version;
-    hash = "sha256-IdYQ8vD3ZIzqdNY4JtR8f2huV/DWOhV8FUn7tuRe7IQ=";
-  };
-
-  cargoHash = "sha256-1on4CTstEvjNLtk1RG6dcNl0XhaPYAy+U0DYn/aVzEg=";
-
-  meta = with lib; {
-    description = "Diff filter highlighting which line parts have changed";
-    homepage = "https://github.com/walles/riff";
-    license = licenses.mit;
-    maintainers = with maintainers; [ johnpyp ];
-    mainProgram = "riff";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1f7c2b7d27e..34bef17b5252 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18186,8 +18186,6 @@ with pkgs;
 
   riff = callPackage ../development/tools/misc/riff { };
 
-  riffdiff = callPackage ../tools/text/riffdiff {};
-
   rman = callPackage ../development/tools/misc/rman { };
 
   rnginline = with python3Packages; toPythonApplication rnginline;
