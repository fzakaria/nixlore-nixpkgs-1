From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mumps: allow static build
Date: Thu, 05 Jun 2025 20:10:23 +0000
Message-ID: <414327.patch.abf447176138@nixpkgs.nixlore.dev>
In-Reply-To: <414327@nixpkgs.nixlore.dev>
References: <414327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414327/commits/abf4471761389186445db0d0dfcfc9051a20973a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mumps/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index 88aa4f0f3d1c..9d613b4b057d 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -12,6 +12,7 @@
   metis,
   parmetis,
   mpiCheckPhaseHook,
+  static ? stdenv.hostPlatform.isStatic,
   mpiSupport ? false,
   withParmetis ? false, # default to false due to unfree license
   withPtScotch ? mpiSupport,
@@ -85,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
       "OPTC=-O3"
       "OPTL=-O3"
       "SCALAP=-lscalapack"
-      "allshared"
+      "${if static then "all" else "allshared"}"
     ];
 
   installPhase =
