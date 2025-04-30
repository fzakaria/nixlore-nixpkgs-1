From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openmpi: 5.0.6 -> 5.0.7
Date: Wed, 30 Apr 2025 08:15:17 +0000
Message-ID: <402993.patch.f706e88d15c3@nixpkgs.nixlore.dev>
In-Reply-To: <402993@nixpkgs.nixlore.dev>
References: <402993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402993/commits/f706e88d15c34c8a2cbd6bc6ecfa28133f0c8e52
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmpi/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
index 5c72a6dbbc7f..f9408d69dacb 100644
--- a/pkgs/by-name/op/openmpi/package.nix
+++ b/pkgs/by-name/op/openmpi/package.nix
@@ -41,21 +41,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openmpi";
-  version = "5.0.6";
+  version = "5.0.7";
 
   src = fetchurl {
     url = "https://www.open-mpi.org/software/ompi/v${lib.versions.majorMinor finalAttrs.version}/downloads/openmpi-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-vUGD/LxDR3wlR5m0Kd8abldsBC50otL4s31Tey/5gVc=";
+    sha256 = "sha256-EZ8gCZNqQDM00N88DXTVWVoy2ZSX+bHUHpABn+4vwt0=";
   };
 
   patches = [
-    # This patch can be removed with the next openmpi update (>5.0.6)
-    # See https://github.com/open-mpi/ompi/issues/12784 and https://github.com/open-mpi/ompi/pull/13003
-    # Fixes issue where the shared memory backing file cannot be created because directory trees are never created
+    # Fixes a compilation error, see:
+    # https://github.com/open-mpi/ompi/issues/13103, and:
+    # https://github.com/open-mpi/ompi/pull/13106
     (fetchpatch {
       name = "fix-singletons-session-dir";
-      url = "https://github.com/open-mpi/ompi/commit/4d4f7212decd0d0ca719688b15dc9b3ee7553a52.patch";
-      hash = "sha256-Mb8qXtAUhAQ90v0SdL24BoTASsKRq2Gu8nYqoeSc9DI=";
+      url = "https://github.com/open-mpi/ompi/commit/beee36956b7bd4e6b4672f73015d9df3ae6ce44a.patch";
+      hash = "sha256-G3krkhZAH2xhs1KNPYon8faW6KfsAc+4dsh0qmZSt7Q=";
     })
   ];
 
