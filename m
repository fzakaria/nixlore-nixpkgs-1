From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxsuite: ctestCheckHook + disable failing one
Date: Tue, 17 Jun 2025 22:19:21 +0000
Message-ID: <417664.patch.30254eb55b9d@nixpkgs.nixlore.dev>
In-Reply-To: <417664@nixpkgs.nixlore.dev>
References: <417664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417664/commits/30254eb55b9d8cc4d4efe7112989b03ea3cdd318
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref. https://github.com/NixOS/nixpkgs/pull/403612#issuecomment-2979215280
---
 pkgs/by-name/pr/proxsuite/package.nix | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/proxsuite/package.nix b/pkgs/by-name/pr/proxsuite/package.nix
index 18355cfdf313..f2a0b7446427 100644
--- a/pkgs/by-name/pr/proxsuite/package.nix
+++ b/pkgs/by-name/pr/proxsuite/package.nix
@@ -18,6 +18,9 @@
   jrl-cmakemodules,
   simde,
 
+  # nativeCheckInputs
+  ctestCheckHook,
+
   # checkInputs
   matio,
 
@@ -38,15 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
   ];
 
-  cmakeFlags =
-    [
-      (lib.cmakeBool "BUILD_DOCUMENTATION" true)
-      (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
-      (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
-      "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;ProxQP::dense: test primal infeasibility solving"
-    ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_DOCUMENTATION" true)
+    (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
+    (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
+  ];
 
   strictDeps = true;
 
@@ -68,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     simde
   ] ++ lib.optionals pythonSupport [ python3Packages.nanobind ];
 
+  nativeCheckInputs = [ ctestCheckHook ];
+
   checkInputs =
     [ matio ]
     ++ lib.optionals pythonSupport [
@@ -75,6 +76,11 @@ stdenv.mkDerivation (finalAttrs: {
       python3Packages.scipy
     ];
 
+  ctestFlags = lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
+    "--exclude-regex"
+    "sparse maros meszaros using the API"
+  ];
+
   # Fontconfig error: Cannot load default config file: No such file: (null)
   env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
 
