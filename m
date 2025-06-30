From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sideswap: do not depend on mesa and libglvnd
Date: Mon, 30 Jun 2025 19:57:21 +0000
Message-ID: <421333.patch.4df8501c99f5@nixpkgs.nixlore.dev>
In-Reply-To: <421333@nixpkgs.nixlore.dev>
References: <421333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421333/commits/4df8501c99f5b1efadd9c71e48ab98f9143009f4
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the discussion in:
https://github.com/NixOS/nixpkgs/pull/423076/files#r2188855006

Also use --prefix instead of --set to preserve entries in LD_LIBRARY_PATH.

To launch on non-NixOS, install package "mesa" and run the following:
$ LD_LIBRARY_PATH=/nix/store/w4jg7b7f7kbq5c8xai4wzck3z1y34bih-mesa-25.1.5/lib/ sideswap
(Adjust the path for your "mesa" version.)
---
 pkgs/by-name/si/sideswap/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/si/sideswap/package.nix b/pkgs/by-name/si/sideswap/package.nix
index c99e0f6cfc21..9428fb8777d1 100644
--- a/pkgs/by-name/si/sideswap/package.nix
+++ b/pkgs/by-name/si/sideswap/package.nix
@@ -2,8 +2,6 @@
   lib,
   fetchFromGitHub,
   flutter332,
-  mesa,
-  libglvnd,
   callPackage,
   makeDesktopItem,
   copyDesktopItems,
@@ -37,10 +35,8 @@ flutter332.buildFlutterApplication rec {
 
   # Provide OpenGL and libsideswap_client.so for the Flutter application.
   extraWrapProgramArgs = ''
-    --set LD_LIBRARY_PATH ${
+    --prefix LD_LIBRARY_PATH : ${
       lib.makeLibraryPath [
-        mesa
-        libglvnd
         libsideswap-client
       ]
     }
