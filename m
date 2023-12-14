From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] clasp-common-lisp: use ninjaFlags instead of explicitly setting buildPhase and installPhase
Date: Thu, 14 Dec 2023 08:00:51 +0000
Message-ID: <274171.patch.27a9a1ca3f7c@nixpkgs.nixlore.dev>
In-Reply-To: <274171@nixpkgs.nixlore.dev>
References: <274171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274171/commits/27a9a1ca3f7c2d078ed64a55cfd1daa42d98efd4
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/clasp/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/clasp/default.nix b/pkgs/development/compilers/clasp/default.nix
index a099272f2168..64617d01f156 100644
--- a/pkgs/development/compilers/clasp/default.nix
+++ b/pkgs/development/compilers/clasp/default.nix
@@ -59,6 +59,8 @@ stdenv.mkDerivation {
     libclang
   ];
 
+  ninjaFlags = [ "-C" "build" ];
+
   postUnpack = lib.concatStringsSep "\n" (builtins.map unpackDependency dependencies);
 
   configurePhase = ''
@@ -75,14 +77,6 @@ stdenv.mkDerivation {
       --share-path=$out/share
   '';
 
-  buildPhase = ''
-    ninja -C build
-  '';
-
-  installPhase = ''
-    ninja -C build install
-  '';
-
   meta = {
     description = "A Common Lisp implementation based on LLVM with C++ integration";
     license = lib.licenses.lgpl21Plus ;
