From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xonotic: add missing xorg.libX11 depend
Date: Wed, 02 Apr 2025 05:34:05 +0000
Message-ID: <395378.patch.0cedde399cc6@nixpkgs.nixlore.dev>
In-Reply-To: <395378@nixpkgs.nixlore.dev>
References: <395378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395378/commits/0cedde399cc6266b0c1d8fff6aaf6f036c93a9b5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build in `staging` fails as:

    ld: cannot find -lX11: No such file or directory
---
 pkgs/games/xonotic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
index f4aa2de0d37c..68687b9756a1 100644
--- a/pkgs/games/xonotic/default.nix
+++ b/pkgs/games/xonotic/default.nix
@@ -17,8 +17,8 @@
   freetype,
   libpng,
   libtheora,
-  # glx
   libX11,
+  # glx
   libGLU,
   libGL,
   libXpm,
@@ -100,9 +100,9 @@ let
         libvorbis
         curl
         gmp
+        libX11
       ]
       ++ lib.optionals withGLX [
-        libX11
         libGLU
         libGL
         libXpm
