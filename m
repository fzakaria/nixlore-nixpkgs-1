From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] SDL2: new parameter enableSdltest
Date: Fri, 06 Sep 2024 12:40:11 +0000
Message-ID: <340077.patch.ab0ae0d5bef9@nixpkgs.nixlore.dev>
In-Reply-To: <340077@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077/commits/ab0ae0d5bef9589aedcb82d61f20165bf3cf8536
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabled by default outside Darwin host.
---
 pkgs/by-name/sd/SDL2/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
index 6c45328920f4..0b4d61a35c55 100644
--- a/pkgs/by-name/sd/SDL2/package.nix
+++ b/pkgs/by-name/sd/SDL2/package.nix
@@ -36,6 +36,7 @@
   alsaSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
   dbusSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
   drmSupport ? false,
+  enableSdltest ? stdenv.hostPlatform.isDarwin,
   ibusSupport ? false,
   libGLSupported ? lib.elem stdenv.hostPlatform.system mesa.meta.platforms,
   libdecorSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
@@ -162,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals (!x11Support) [ "--without-x" ]
     ++ lib.optionals alsaSupport [ "--with-alsa-prefix=${alsa-lib.out}/lib" ]
     ++ lib.optionals stdenv.hostPlatform.isWindows [ "--disable-video-opengles" ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-sdltest" ];
+    ++ lib.optionals (!enableSdltest) [ "--disable-sdltest" ];
 
   dontDisableStatic = withStatic;
 
