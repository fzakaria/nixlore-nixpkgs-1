From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mlton20211017Binary: fix and enable strictDeps
Date: Fri, 06 Dec 2024 13:28:43 +0000
Message-ID: <362408.patch.54b140d42913@nixpkgs.nixlore.dev>
In-Reply-To: <362408@nixpkgs.nixlore.dev>
References: <362408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362408/commits/54b140d42913ab86b133f75e2340deb2c2074fc4
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mlton/20210117-binary.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/mlton/20210117-binary.nix b/pkgs/development/compilers/mlton/20210117-binary.nix
index 523d46ed8c39..6efb8fb863d2 100644
--- a/pkgs/development/compilers/mlton/20210117-binary.nix
+++ b/pkgs/development/compilers/mlton/20210117-binary.nix
@@ -4,6 +4,7 @@
   fetchpatch,
   fetchurl,
   patchelf,
+  bash,
   gmp,
 }:
 let
@@ -41,8 +42,12 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  buildInputs = [ gmp ];
+  buildInputs = [
+    bash
+    gmp
+  ];
   nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux patchelf;
+  strictDeps = true;
 
   buildPhase = ''
     make update \
