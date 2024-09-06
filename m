From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] SDL2: use lib.* functions at configureFlags
Date: Fri, 06 Sep 2024 12:40:12 +0000
Message-ID: <340077.patch.6af8ac4a0273@nixpkgs.nixlore.dev>
In-Reply-To: <340077@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077/commits/6af8ac4a0273cb35fa303474cd896ae77234aefb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
index 0b4d61a35c55..6afc081b9e1e 100644
--- a/pkgs/by-name/sd/SDL2/package.nix
+++ b/pkgs/by-name/sd/SDL2/package.nix
@@ -159,11 +159,12 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   configureFlags =
-    [ "--disable-oss" ]
-    ++ lib.optionals (!x11Support) [ "--without-x" ]
-    ++ lib.optionals alsaSupport [ "--with-alsa-prefix=${alsa-lib.out}/lib" ]
-    ++ lib.optionals stdenv.hostPlatform.isWindows [ "--disable-video-opengles" ]
-    ++ lib.optionals (!enableSdltest) [ "--disable-sdltest" ];
+    [ (lib.enableFeature false "oss")
+      (lib.withFeature x11Support "x")
+      (lib.withFeatureAs alsaSupport "alsa-prefix" "${lib.getLib alsa-lib}/lib")
+      (lib.enableFeature (!stdenv.hostPlatform.isWindows) "video-opengles")
+      (lib.enableFeature enableSdltest "sdltest")
+    ];
 
   dontDisableStatic = withStatic;
 
