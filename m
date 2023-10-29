From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] linbox: drop `withSage`
Date: Sun, 29 Oct 2023 08:33:40 +0000
Message-ID: <264126.patch.27ad665e378f@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126/commits/27ad665e378f1b7ab77f368f7be58c82c4635058
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--enable-sage was removed a while ago
https://github.com/linbox-team/linbox/pull/146
---
 pkgs/applications/science/math/sage/default.nix | 2 +-
 pkgs/development/libraries/linbox/default.nix   | 3 ---
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
index 6624dcc36528..6df92fcc6beb 100644
--- a/pkgs/applications/science/math/sage/default.nix
+++ b/pkgs/applications/science/math/sage/default.nix
@@ -18,7 +18,7 @@ let
         inherit flint3;
         inherit sage-src env-locations singular;
         inherit (maxima) lisp-compiler;
-        linbox = pkgs.linbox.override { withSage = true; };
+        linbox = pkgs.linbox;
         pkg-config = pkgs.pkg-config; # not to confuse with pythonPackages.pkg-config
       };
 
diff --git a/pkgs/development/libraries/linbox/default.nix b/pkgs/development/libraries/linbox/default.nix
index 4d0158dbcbe3..ed199914e640 100644
--- a/pkgs/development/libraries/linbox/default.nix
+++ b/pkgs/development/libraries/linbox/default.nix
@@ -8,7 +8,6 @@
 , lapack
 , fflas-ffpack
 , gmpxx
-, withSage ? false # sage support
 }:
 
 assert (!blas.isILP64) && (!lapack.isILP64);
@@ -56,8 +55,6 @@ stdenv.mkDerivation rec {
     "--${if stdenv.hostPlatform.avx2Support   then "enable" else "disable"}-avx2"
     "--${if stdenv.hostPlatform.fmaSupport    then "enable" else "disable"}-fma"
     "--${if stdenv.hostPlatform.fma4Support   then "enable" else "disable"}-fma4"
-  ] ++ lib.optionals withSage [
-    "--enable-sage"
   ];
 
   # https://github.com/linbox-team/linbox/issues/304
