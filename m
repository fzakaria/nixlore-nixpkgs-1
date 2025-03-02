From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] curv: 0.5-unstable-2025-01-06 -> 0.5-unstable-2025-01-20
Date: Sun, 02 Mar 2025 21:11:53 +0000
Message-ID: <386478.patch.e46f7b3ec86d@nixpkgs.nixlore.dev>
In-Reply-To: <386478@nixpkgs.nixlore.dev>
References: <386478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386478/commits/e46f7b3ec86dbfd1d51842c7f049283b0f2a22b8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curv/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
index ae6d0b8f3ac7..bb1d3bc3ca4e 100644
--- a/pkgs/by-name/cu/curv/package.nix
+++ b/pkgs/by-name/cu/curv/package.nix
@@ -15,18 +15,19 @@
   xorg,
   ilmbase,
   llvmPackages,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation rec {
   pname = "curv";
-  version = "0.5-unstable-2025-01-06";
+  version = "0.5-unstable-2025-01-20";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "doug-moen";
     repo = "curv";
-    rev = "a496d98459b65d15feae8e69036944dafb7ec26e";
-    hash = "sha256-2pe76fBU78xRvHxol8O1xv0bBVwbpKDVPLQqqUCTO0Y=";
+    rev = "ef082c6612407dd8abce06015f9a16b1ebf661b8";
+    hash = "sha256-BGL07ZBA+ao3fg3qp56sVTe+3tM2SOp8TGu/jF7SVlM=";
     fetchSubmodules = true;
   };
 
@@ -70,6 +71,8 @@ stdenv.mkDerivation rec {
     runHook postInstallCheck
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = with lib; {
     description = "2D and 3D geometric modelling programming language for creating art with maths";
     homepage = "https://codeberg.org/doug-moen/curv";
