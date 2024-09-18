From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/36] crocoddyl: add optional dependencies
Date: Wed, 18 Sep 2024 08:12:17 +0000
Message-ID: <342751.patch.a2e568bb557f@nixpkgs.nixlore.dev>
In-Reply-To: <342751@nixpkgs.nixlore.dev>
References: <342751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342751/commits/a2e568bb557fed13aec0de8f815a3c95bb50b6e9
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crocoddyl/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crocoddyl/package.nix b/pkgs/by-name/cr/crocoddyl/package.nix
index 3dd3058460ff..a1a283727743 100644
--- a/pkgs/by-name/cr/crocoddyl/package.nix
+++ b/pkgs/by-name/cr/crocoddyl/package.nix
@@ -1,8 +1,11 @@
 {
+  blas,
   cmake,
   doxygen,
   example-robot-data,
   fetchFromGitHub,
+  ipopt,
+  lapack,
   lib,
   pinocchio,
   pkg-config,
@@ -41,13 +44,19 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   propagatedBuildInputs =
-    lib.optionals (!pythonSupport) [
+    [
+      blas
+      ipopt
+      lapack
+    ]
+    ++ lib.optionals (!pythonSupport) [
       example-robot-data
       pinocchio
     ]
     ++ lib.optionals pythonSupport [
       python3Packages.example-robot-data
       python3Packages.pinocchio
+      python3Packages.scipy
     ];
 
   cmakeFlags = [
