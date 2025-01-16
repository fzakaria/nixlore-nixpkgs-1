From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apbs: fix compiler flag passing
Date: Thu, 16 Jan 2025 08:48:55 +0000
Message-ID: <374252.patch.15ef93d934c2@nixpkgs.nixlore.dev>
In-Reply-To: <374252@nixpkgs.nixlore.dev>
References: <374252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374252/commits/15ef93d934c2ae79b0f7efe4ee0db31b9acd17e9
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apbs/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ap/apbs/package.nix b/pkgs/by-name/ap/apbs/package.nix
index 41a05f70f9fc..ef3affff4068 100644
--- a/pkgs/by-name/ap/apbs/package.nix
+++ b/pkgs/by-name/ap/apbs/package.nix
@@ -31,12 +31,9 @@ let
       "-DBLAS_LIBRARIES=${blas}/lib"
       "-DBLA_STATIC=OFF"
       "-DBUILD_SUPERLU=OFF"
+      "-DCMAKE_C_FLAGS=-Wno-error=implicit-int"
     ];
 
-    env = lib.optionalAttrs stdenv.cc.isClang {
-      NIX_CFLAGS_COMPILE = "-Wno-error=implicit-int";
-    };
-
     buildInputs = [
       blas
       superlu
@@ -95,12 +92,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-DAPBS_LIBS=mc;maloc"
     "-DCMAKE_MODULE_PATH=${fetk}/share/fetk/cmake;"
     "-DENABLE_TESTS=1"
+    "-DCMAKE_C_FLAGS=-Wno-error=incompatible-pointer-types"
   ];
 
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-function-pointer-types";
-  };
-
   doCheck = true;
 
   meta = with lib; {
