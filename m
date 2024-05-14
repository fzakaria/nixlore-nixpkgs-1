From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grass: enable optional opengl support
Date: Tue, 14 May 2024 09:47:21 +0000
Message-ID: <311615.patch.a34507735adc@nixpkgs.nixlore.dev>
In-Reply-To: <311615@nixpkgs.nixlore.dev>
References: <311615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311615/commits/a34507735adc956a651354e109f5f0962b047d79
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/grass/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
index 4eb10a34d2e2..f6803c8304f0 100644
--- a/pkgs/applications/gis/grass/default.nix
+++ b/pkgs/applications/gis/grass/default.nix
@@ -5,6 +5,8 @@
 , makeWrapper
 , wrapGAppsHook3
 
+, enableOpenGL ? false
+
 , bison
 , blas
 , cairo
@@ -13,6 +15,7 @@
 , flex
 , gdal
 , geos
+, libGLU
 , libiconv
 , libmysqlclient
 , libpng
@@ -75,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
     wxGTK32
     zlib
     zstd
+  ] ++ lib.optionals enableOpenGL [
+    libGLU
   ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
 
   strictDeps = true;
@@ -104,6 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-proj-share=${proj}/share/proj"
     "--with-pthread"
     "--with-readline"
+  ] ++ lib.optionals (!enableOpenGL) [
     "--without-opengl"
   ] ++ lib.optionals stdenv.isDarwin [
     "--without-cairo"
