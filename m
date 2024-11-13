From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddnet: fix x86 darwin
Date: Wed, 13 Nov 2024 14:07:51 +0000
Message-ID: <355675.patch.a4c1840b8dd7@nixpkgs.nixlore.dev>
In-Reply-To: <355675@nixpkgs.nixlore.dev>
References: <355675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355675/commits/a4c1840b8dd7be8d75579ae3df4c4859f0e7e36a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aligned alloc requires higher sdk.
---
 pkgs/games/ddnet/default.nix    | 10 ++--------
 pkgs/top-level/all-packages.nix |  4 +---
 2 files changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index 165144b7818f..7ab1ef89e2e7 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -8,6 +8,7 @@
   pkg-config,
   rustPlatform,
   rustc,
+  apple-sdk_11,
   curl,
   freetype,
   libGLU,
@@ -27,10 +28,6 @@
   glslang,
   spirv-tools,
   gtest,
-  Carbon,
-  Cocoa,
-  OpenGL,
-  Security,
   buildClient ? true,
 }:
 
@@ -91,10 +88,7 @@ stdenv.mkDerivation rec {
         libX11
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        Carbon
-        Cocoa
-        OpenGL
-        Security
+        apple-sdk_11
       ]
     );
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 930d24a9eb82..f5123095aec2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17025,9 +17025,7 @@ with pkgs;
   deliantra-maps = callPackage ../games/deliantra/maps.nix { };
   deliantra-data = callPackage ../games/deliantra/data.nix { };
 
-  ddnet = callPackage ../games/ddnet {
-    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa OpenGL Security;
-  };
+  ddnet = callPackage ../games/ddnet {};
   ddnet-server = ddnet.override { buildClient = false; };
 
   devilutionx = callPackage ../games/devilutionx {
