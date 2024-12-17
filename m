From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kstars: 3.7.2 -> 3.7.4
Date: Tue, 17 Dec 2024 19:05:03 +0000
Message-ID: <365965.patch.5ae32439cd06@nixpkgs.nixlore.dev>
In-Reply-To: <365965@nixpkgs.nixlore.dev>
References: <365965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365965/commits/5ae32439cd06a17383fdb3e15a26c45eca2dddbe
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/astronomy/kstars/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
index d2d83bce0e05..205981c1b005 100644
--- a/pkgs/applications/science/astronomy/kstars/default.nix
+++ b/pkgs/applications/science/astronomy/kstars/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  mkDerivation,
   extra-cmake-modules,
   fetchurl,
   kconfig,
@@ -34,15 +33,15 @@
   wcslib,
   stellarsolver,
   libxisf,
+  curl,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "kstars";
-  version = "3.7.2";
+  version = "3.7.4";
 
   src = fetchurl {
     url = "mirror://kde/stable/kstars/${finalAttrs.version}/kstars-${finalAttrs.version}.tar.xz";
-    hash = "sha256-fEu3BGBW5cgrY38zBB3iL0/SRrobEtJVsGNWRNtT40s=";
+    hash = "sha256-WdVsPCwDQWW/NIRehuqk5f8rgtucAbGLSbmwZLMLiHM=";
   };
 
   nativeBuildInputs = [
@@ -80,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     wcslib
     stellarsolver
     libxisf
+    curl
   ];
 
   cmakeFlags = [
