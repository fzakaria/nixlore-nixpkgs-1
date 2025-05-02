From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aligator: clean
Date: Fri, 02 May 2025 12:26:38 +0000
Message-ID: <403610.patch.fd2943c8dc44@nixpkgs.nixlore.dev>
In-Reply-To: <403610@nixpkgs.nixlore.dev>
References: <403610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403610/commits/fd2943c8dc44924992009437c0aff1908793d169
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/aligator/package.nix | 30 ++++++++++++++++++----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
index 7c26ac68aa57..1c5db4c8998a 100644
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
