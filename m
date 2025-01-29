From: "Joost Nieuwenhuijse" <joost@newhouse.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Added -DMOD_GDK=ON and pango and gdk-pixbuf dependencies.
Date: Wed, 29 Jan 2025 15:36:48 +0000
Message-ID: <377764.patch.f397d392b1fd@nixpkgs.nixlore.dev>
In-Reply-To: <377764@nixpkgs.nixlore.dev>
References: <377764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377764/commits/f397d392b1fdb12933caf449a3e9f43ee63e160e
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mlt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/mlt/default.nix b/pkgs/development/libraries/mlt/default.nix
index 75355eb4c4c9..baa9ebb77a14 100644
--- a/pkgs/development/libraries/mlt/default.nix
+++ b/pkgs/development/libraries/mlt/default.nix
@@ -38,6 +38,8 @@
   SDL2,
   gitUpdater,
   libarchive,
+  pango,
+  gdk-pixbuf
 }:
 
 stdenv.mkDerivation rec {
@@ -61,6 +63,8 @@ stdenv.mkDerivation rec {
       pkg-config
       which
       makeWrapper
+      pango
+      gdk-pixbuf
     ]
     ++ lib.optionals cudaSupport [
       cudaPackages.cuda_nvcc
@@ -124,6 +128,7 @@ stdenv.mkDerivation rec {
       # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
       "-DCMAKE_SKIP_BUILD_RPATH=ON"
       "-DMOD_OPENCV=ON"
+      "-DMOD_GDK=ON"
     ]
     ++ lib.optionals enablePython [
       "-DSWIG_PYTHON=ON"
