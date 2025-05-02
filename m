From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] aligator: clean
Date: Fri, 02 May 2025 12:37:35 +0000
Message-ID: <403612.patch.5333a03e39fd@nixpkgs.nixlore.dev>
In-Reply-To: <403612@nixpkgs.nixlore.dev>
References: <403612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403612/commits/5333a03e39fd09973cea20a8b72d9bd2989a461f
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/aligator/package.nix | 31 ++++++++++++++++++----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
index 7c26ac68aa57..98c1e82576e0 100644
--- a/pkgs/by-name/al/aligator/package.nix
+++ b/pkgs/by-name/al/aligator/package.nix
@@ -1,21 +1,29 @@
 {
-  cmake,
-  crocoddyl,
-  doxygen,
+  lib,
+  stdenv,
   fetchFromGitHub,
-  fmt,
   fontconfig,
-  gbenchmark,
-  graphviz,
-  lib,
   llvmPackages,
-  pinocchio,
-  pkg-config,
-  proxsuite-nlp,
   python3Packages,
   pythonSupport ? false,
-  stdenv,
+
+  # nativeBuildInputs
+  doxygen,
+  cmake,
+  graphviz,
+  pkg-config,
+
+  # buildInputs
+  fmt,
+
+  # propagatedBuildInputs
   suitesparse,
+  crocoddyl,
+  pinocchio,
+  proxsuite-nlp,
+
+  # checkInputs
+  gbenchmark,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       pkg-config
     ]
     ++ lib.optionals pythonSupport [
+      python3Packages.python
       python3Packages.pythonImportsCheckHook
     ];
   buildInputs =
