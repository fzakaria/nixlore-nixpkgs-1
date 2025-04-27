From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bombono: bin to boost183 to fix the build
Date: Sun, 27 Apr 2025 18:57:22 +0000
Message-ID: <402340.patch.a68ed670b0b8@nixpkgs.nixlore.dev>
In-Reply-To: <402340@nixpkgs.nixlore.dev>
References: <402340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402340/commits/a68ed670b0b868202d792c1f77c2773f38cd4ce1
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `bombono` build fails on `master` as
https://hydra.nixos.org/build/294719057:

    In file included from src/mbase/project/_extlibs_.h:61,
                     from src/mgui/_extlibs_.h:31,
                     from src/mgui/_pc_.h:29,
                     from src/mgui/dialog.cpp:22:
    src/mlib/sdk/bfs.h:12:10: fatal error: boost/filesystem/convenience.hpp: No such file or directory
       12 | #include <boost/filesystem/convenience.hpp> // fs::create_directories()
          |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
---
 pkgs/by-name/bo/bombono/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bombono/package.nix b/pkgs/by-name/bo/bombono/package.nix
index e309785aec6c..f10dd7a7c941 100644
--- a/pkgs/by-name/bo/bombono/package.nix
+++ b/pkgs/by-name/bo/bombono/package.nix
@@ -6,7 +6,7 @@
   fetchpatch,
   fetchpatch2,
   scons,
-  boost,
+  boost183,
   dvdauthor,
   dvdplusrwtools,
   enca,
@@ -60,7 +60,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    boost
+    boost183
     dvdauthor
     dvdplusrwtools
     enca
