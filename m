From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] petsc: add fullDeps test
Date: Sun, 23 Mar 2025 13:59:43 +0000
Message-ID: <392392.patch.1f4f2e029214@nixpkgs.nixlore.dev>
In-Reply-To: <392392@nixpkgs.nixlore.dev>
References: <392392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392392/commits/1f4f2e029214c3b4badd1166537767de25dadaf3
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 7d7fe18a86db..8d682f86bbba 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -41,6 +41,9 @@
   mumps_par,
   p4est,
   zlib, # propagated by p4est but required by petsc
+
+  # Used in passthru.tests
+  petsc,
 }:
 assert withFullDeps -> withCommonDeps;
 
@@ -199,6 +202,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit mpiSupport pythonSupport;
+    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      fullDeps = petsc.override {
+        withFullDeps = true;
+        withParmetis = false;
+      };
+    };
   };
 
   setupHook = ./setup-hook.sh;
