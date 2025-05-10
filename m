From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pip: skip docs build on riscv64
Date: Sat, 10 May 2025 02:50:11 +0000
Message-ID: <405762.patch.e191ae4883fa@nixpkgs.nixlore.dev>
In-Reply-To: <405762@nixpkgs.nixlore.dev>
References: <405762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405762/commits/e191ae4883fa5c51056a14bb5f9859cd8e0c15b4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs build requires pandoc, but there is no ghc bootstrap for that
target yet.
---
 .../python-modules/pip/default.nix            | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index fb3cce10c235..00b0697a0d0a 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   buildPythonPackage,
   fetchFromGitHub,
@@ -47,15 +48,18 @@ let
       find -type f -name '*.exe' -delete
     '';
 
-    nativeBuildInputs = [
-      installShellFiles
-      setuptools
-      wheel
+    nativeBuildInputs =
+      [
+        installShellFiles
+        setuptools
+        wheel
 
-      # docs
-      sphinx
-      sphinx-issues
-    ];
+      ]
+      ++ lib.optionals (!stdenv.hostPlatform.isRiscV64) [
+        # docs
+        sphinx
+        sphinx-issues
+      ];
 
     outputs = [
       "out"
@@ -64,7 +68,7 @@ let
 
     # pip uses a custom sphinx extension and unusual conf.py location, mimic the internal build rather than attempting
     # to fit sphinxHook see https://github.com/pypa/pip/blob/0778c1c153da7da457b56df55fb77cbba08dfb0c/noxfile.py#L129-L148
-    postBuild = ''
+    postBuild = lib.optionalString (!stdenv.hostPlatform.isRiscV64) ''
       cd docs
 
       # remove references to sphinx extentions only required for html doc generation
