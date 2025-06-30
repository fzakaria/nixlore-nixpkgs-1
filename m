From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] release.nix: pass lib-tests to tarball
Date: Mon, 30 Jun 2025 08:27:40 +0000
Message-ID: <421183.patch.abf6c295aaf4@nixpkgs.nixlore.dev>
In-Reply-To: <421183@nixpkgs.nixlore.dev>
References: <421183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421183/commits/abf6c295aaf4c5229830768dfbeddd1a0366e726
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't make sense for release.nix to run these twice; once
directly, and once as part of the tarball job.

(cherry picked from commit 1063473001bb85bf3af2fe21f3a76011ea8c558b)
---
 pkgs/top-level/release.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 61218537e7e3..21555a3e03d0 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -95,8 +95,15 @@ let
     "aarch64"
   ] (arch: elem "${arch}-darwin" supportedSystems);
 
-  nonPackageJobs = {
-    tarball = import ./make-tarball.nix { inherit pkgs nixpkgs officialRelease; };
+  nonPackageJobs = rec {
+    tarball = import ./make-tarball.nix {
+      inherit
+        pkgs
+        lib-tests
+        nixpkgs
+        officialRelease
+        ;
+    };
 
     release-checks = import ./nixpkgs-basic-release-checks.nix {
       inherit pkgs nixpkgs supportedSystems;
