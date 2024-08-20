From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] commandergenius: fix cmakeFlags and makeFlags for __structuredAttrs
Date: Tue, 20 Aug 2024 22:08:00 +0000
Message-ID: <336178.patch.2d66a0bf73a0@nixpkgs.nixlore.dev>
In-Reply-To: <336178@nixpkgs.nixlore.dev>
References: <336178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336178/commits/2d66a0bf73a0dd3d54d2da4cc5a6c7fc5e703f55
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/commandergenius/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/commandergenius/default.nix b/pkgs/games/commandergenius/default.nix
index 568dcc7e51e1..d3549fd211f2 100644
--- a/pkgs/games/commandergenius/default.nix
+++ b/pkgs/games/commandergenius/default.nix
@@ -28,10 +28,14 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ SDL2 SDL2_image SDL2_mixer SDL2_ttf libGL boost libvorbis zlib curl python3 ];
 
-  preConfigure = ''
-    export cmakeFlags="$cmakeFlags -DCMAKE_INSTALL_PREFIX=$out -DSHAREDIR=$out/share"
-    export makeFlags="$makeFlags DESTDIR=$(out)"
-  '';
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
+    "-DSHAREDIR=${placeholder "out"}/share"
+  ];
+
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+  ];
 
   nativeBuildInputs = [ cmake pkg-config ];
 
