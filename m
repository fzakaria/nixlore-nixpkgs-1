From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] idris2Packages.buildIdris: QoL improvements
Date: Thu, 12 Sep 2024 14:13:20 +0000
Message-ID: <341387.patch.90d67c3e4fcb@nixpkgs.nixlore.dev>
In-Reply-To: <341387@nixpkgs.nixlore.dev>
References: <341387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341387/commits/90d67c3e4fcb98df1f50ee378a5a5ed913e55f44
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use binary wrapper
- put environment variable into env attribute
- support adding attributes to passthru
---
 pkgs/development/compilers/idris2/build-idris.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/idris2/build-idris.nix b/pkgs/development/compilers/idris2/build-idris.nix
index 1efe6088f6d1..bc3e0f551705 100644
--- a/pkgs/development/compilers/idris2/build-idris.nix
+++ b/pkgs/development/compilers/idris2/build-idris.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   idris2,
-  makeWrapper,
+  makeBinaryWrapper,
 }:
 # Usage: let
 #          pkg = idris2Packages.buildIdris {
@@ -61,11 +61,11 @@ let
       src = src;
       nativeBuildInputs = [
         idris2
-        makeWrapper
+        makeBinaryWrapper
       ] ++ attrs.nativeBuildInputs or [ ];
       buildInputs = propagatedIdrisLibraries ++ attrs.buildInputs or [ ];
 
-      IDRIS2_PACKAGE_PATH = libDirs;
+      env.IDRIS2_PACKAGE_PATH = libDirs;
 
       buildPhase = ''
         runHook preBuild
@@ -75,10 +75,10 @@ let
 
       passthru = {
         inherit propagatedIdrisLibraries;
-      };
+      } // (attrs.passthru or { });
 
       shellHook = ''
-        export IDRIS2_PACKAGE_PATH="${finalAttrs.IDRIS2_PACKAGE_PATH}"
+        export IDRIS2_PACKAGE_PATH="${finalAttrs.env.IDRIS2_PACKAGE_PATH}"
       '';
     }
   );
