From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] SDL2: fix dontDisableStatic to be a Boolean
Date: Fri, 06 Sep 2024 12:40:08 +0000
Message-ID: <340077.patch.5d8f14629974@nixpkgs.nixlore.dev>
In-Reply-To: <340077@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077/commits/5d8f146299745ff0badaf1614f5fec7bec074135
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
index 4b764bcf5d0a..1f9e4760454a 100644
--- a/pkgs/by-name/sd/SDL2/package.nix
+++ b/pkgs/by-name/sd/SDL2/package.nix
@@ -166,7 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional stdenv.hostPlatform.isWindows "--disable-video-opengles"
     ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-sdltest";
 
-  dontDisableStatic = if withStatic then 1 else 0;
+  dontDisableStatic = withStatic;
 
   strictDeps = true;
 
@@ -181,14 +181,13 @@ stdenv.mkDerivation (finalAttrs: {
   # X11 dependencies.
   # For static linking, it is better to rely on `pkg-config` `.pc`
   # files.
-  postInstall = ''
-    if [ "$dontDisableStatic" -eq "1" ]; then
-      rm $out/lib/*.la
-    else
-      rm $out/lib/*.a
-    fi
-    moveToOutput bin/sdl2-config "$dev"
-  '';
+  postInstall =
+    (if withStatic then
+      ''rm $out/lib/*.la''
+     else
+       ''rm $out/lib/*.a'')
+    + "\n" +
+    ''moveToOutput bin/sdl2-config "$dev"'';
 
   # SDL is weird in that instead of just dynamically linking with
   # libraries when you `--enable-*` (or when `configure` finds) them
