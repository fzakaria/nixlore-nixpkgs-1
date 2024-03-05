From: "Martin Landa" <landa.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grass: remove default configure options
Date: Tue, 05 Mar 2024 14:55:56 +0000
Message-ID: <293519.patch.de1ff3a00794@nixpkgs.nixlore.dev>
In-Reply-To: <293519@nixpkgs.nixlore.dev>
References: <293519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293519/commits/de1ff3a0079472eae27799ea5d3feb6e20ff4a77
X-GitHub-Login: landam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/grass/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
index 7dbe74703766..c100c9dd1441 100644
--- a/pkgs/applications/gis/grass/default.nix
+++ b/pkgs/applications/gis/grass/default.nix
@@ -93,7 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--with-blas"
-    "--with-fftw"
     "--with-geos"
     # It complains about missing libmysqld but doesn't really seem to need it
     "--with-mysql"
@@ -107,10 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-proj-share=${proj}/share/proj"
     "--with-pthread"
     "--with-readline"
-    "--with-zstd"
     "--without-opengl"
-  ] ++ lib.optionals stdenv.isLinux [
-    "--with-pdal"
   ] ++ lib.optionals stdenv.isDarwin [
     "--without-cairo"
     "--without-freetype"
