From: =?utf-8?q?=C3=93lafur_Bjarki_Bogason?= <olafur@genkiinstruments.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cardinal: format using `nixfmt-rfc-style`
Date: Tue, 03 Dec 2024 14:56:41 +0000
Message-ID: <361468.patch.77e0353571e5@nixpkgs.nixlore.dev>
In-Reply-To: <361468@nixpkgs.nixlore.dev>
References: <361468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361468/commits/77e0353571e52a734b7aa59b5d74ee919a356704
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cardinal/package.nix | 56 +++++++++++++++-------------
 1 file changed, 31 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ca/cardinal/package.nix b/pkgs/by-name/ca/cardinal/package.nix
index cd88194a659b..d0b6c4fa49d6 100644
--- a/pkgs/by-name/ca/cardinal/package.nix
+++ b/pkgs/by-name/ca/cardinal/package.nix
@@ -52,31 +52,32 @@ stdenv.mkDerivation rec {
     python3
   ];
 
-  buildInputs = [
-    dbus
-    fftwFloat
-    freetype
-    jansson
-    libarchive
-    liblo
-    libsamplerate
-    libsndfile
-    speexdsp
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libGL
-    libX11
-    libXcursor
-    libXext
-    libXrandr
-    libglvnd # libGL.so
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin ([
-    apple-sdk_15
-  ]);
+  buildInputs =
+    [
+      dbus
+      fftwFloat
+      freetype
+      jansson
+      libarchive
+      liblo
+      libsamplerate
+      libsndfile
+      speexdsp
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libGL
+      libX11
+      libXcursor
+      libXext
+      libXrandr
+      libglvnd # libGL.so
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin ([
+      apple-sdk_15
+    ]);
 
   hardeningDisable = [ "format" ];
-  
+
   makeFlags =
     [
       "SYSDEPS=true"
@@ -104,7 +105,8 @@ stdenv.mkDerivation rec {
     rm -f $out/bin/CardinalNative
   '';
 
-  installPhase = if stdenv.hostPlatform.isDarwin then
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
       ''
         mkdir -p $out/bin $out/lib/{lv2,clap,vst,vst3} $out/share/{cardinal,doc/cardinal/docs}
 
@@ -129,7 +131,11 @@ stdenv.mkDerivation rec {
     description = "Plugin wrapper around VCV Rack";
     homepage = "https://github.com/DISTRHO/cardinal";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ magnetophon PowerUser64 multivac61 ];
+    maintainers = with lib.maintainers; [
+      magnetophon
+      PowerUser64
+      multivac61
+    ];
     mainProgram = "Cardinal";
     platforms = lib.platforms.all;
   };
