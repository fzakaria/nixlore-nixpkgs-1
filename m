From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: runescape
Date: Sun, 29 Dec 2024 19:36:07 +0000
Message-ID: <368006.c2564820775@nixpkgs.nixlore.dev>
In-Reply-To: <368006@nixpkgs.nixlore.dev>
References: <368006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368006#issuecomment-2564820775
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried
```diff
diff --git a/pkgs/by-name/ru/runescape/package.nix b/pkgs/by-name/ru/runescape/package.nix
index 990466cb8232..0a80acf13445 100644
--- a/pkgs/by-name/ru/runescape/package.nix
+++ b/pkgs/by-name/ru/runescape/package.nix
@@ -15,7 +15,7 @@
   libSM,
   libXxf86vm,
   libX11,
-  openssl_1_1,
+  openssl,
   pango,
   SDL2,
   wrapGAppsHook3,
@@ -52,7 +52,7 @@ let
       libSM
       libXxf86vm
       libX11
-      openssl_1_1
+      openssl
       pango
       zlib
     ];
@@ -61,7 +61,7 @@ let
       libGL
       libpulseaudio
       SDL2
-      openssl_1_1
+      openssl
       xdg-utils # The launcher uses `xdg-open` to open HTTP URLs in the user's browser
       xorg_sys_opengl
       zlib
@@ -92,6 +92,10 @@ let
       cp -r $out/usr/share $out/
 
       rm -r $out/usr
+
+      patchelf --replace-needed libcrypto.so.1.1 libcrypto.so \
+        --replace-needed libssl.so.1.1 libssl.so \
+        $out/share/games/runescape-launcher/runescape
     '';
 
     meta = with lib; {
@@ -127,7 +131,7 @@ buildFHSEnv {
     libSM
     libXxf86vm
     libX11
-    openssl_1_1
+    openssl
     pango
     SDL2
     xdg-utils
```
Didn't work.
```
/nix/store/d0pkgpf6y6qyxni8cjz1va97yjdvxjm9-runescape-launcher-2.2.10/share/games/runescape-launcher/runescape: /nix/store/vaqw3kg6kaigls0ms4i9q0gcyq9hdm4c-openssl-3.3.2/lib/libssl.so: version `OPENSSL_1_1_1' not found (required by /nix/store/d0pkgpf6y6qyxni8cjz1va97yjdvxjm9-runescape-launcher-2.2.10/share/games/runescape-launcher/runescape)
/nix/store/d0pkgpf6y6qyxni8cjz1va97yjdvxjm9-runescape-launcher-2.2.10/share/games/runescape-launcher/runescape: /nix/store/vaqw3kg6kaigls0ms4i9q0gcyq9hdm4c-openssl-3.3.2/lib/libssl.so: version `OPENSSL_1_1_0' not found (required by /nix/store/d0pkgpf6y6qyxni8cjz1va97yjdvxjm9-runescape-launcher-2.2.10/share/games/runescape-launcher/runescape)
/nix/store/d0pkgpf6y6qyxni8cjz1va97yjdvxjm9-runescape-launcher-2.2.10/share/games/runescape-launcher/runescape: /nix/store/vaqw3kg6kaigls0ms4i9q0gcyq9hdm4c-openssl-3.3.2/lib/libcrypto.so: version `OPENSSL_1_1_0' not found (required by /nix/store/d0pkgpf6y6qyxni8cjz1va97yjdvxjm9-runescape-launcher-2.2.10/share/games/runescape-launcher/runescape)
```
