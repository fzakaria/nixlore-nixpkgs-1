From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] parmetis: not need to set CXX to mpicxx
Date: Mon, 10 Mar 2025 14:29:31 +0000
Message-ID: <388704.patch.a5276b47a4e7@nixpkgs.nixlore.dev>
In-Reply-To: <388704@nixpkgs.nixlore.dev>
References: <388704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388704/commits/a5276b47a4e72cc4e49441c7683b0efd98a824fa
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parmetis/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
index 1757dd4559af..1f1985858e61 100644
--- a/pkgs/by-name/pa/parmetis/package.nix
+++ b/pkgs/by-name/pa/parmetis/package.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation {
     (lib.cmakeBool "SHARED" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
     (lib.cmakeFeature "CMAKE_C_COMPILER" "mpicc")
-    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "mpicxx")
   ];
 
   meta = with lib; {
