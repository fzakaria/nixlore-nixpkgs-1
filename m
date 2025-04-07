From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphviz: remove libjpeg dependency
Date: Mon, 07 Apr 2025 19:54:05 +0000
Message-ID: <396902.patch.a6c1c6fec7e6@nixpkgs.nixlore.dev>
In-Reply-To: <396902@nixpkgs.nixlore.dev>
References: <396902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396902/commits/a6c1c6fec7e6e801b242cac32ac4da58c6c11b92
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

graphviz only uses libjpeg on mingw platforms.
All other platforms use `gd` for working with jpegs.
---
 pkgs/tools/graphics/graphviz/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/graphics/graphviz/default.nix b/pkgs/tools/graphics/graphviz/default.nix
index bcd13cfff089..962b968f5969 100644
--- a/pkgs/tools/graphics/graphviz/default.nix
+++ b/pkgs/tools/graphics/graphviz/default.nix
@@ -10,7 +10,6 @@
   fontconfig,
   gd,
   gts,
-  libjpeg,
   libpng,
   libtool,
   makeWrapper,
@@ -55,7 +54,6 @@ stdenv.mkDerivation rec {
   buildInputs =
     [
       libpng
-      libjpeg
       expat
       fontconfig
       gd
