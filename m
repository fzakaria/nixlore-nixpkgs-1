From: =?utf-8?q?=C3=93lafur_Bjarki_Bogason?= <olafur@genkiinstruments.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cardinal: 24.09 working on aarch64-darwin
Date: Tue, 03 Dec 2024 14:56:40 +0000
Message-ID: <361468.patch.a2bd0d477c41@nixpkgs.nixlore.dev>
In-Reply-To: <361468@nixpkgs.nixlore.dev>
References: <361468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361468/commits/a2bd0d477c41f47ebcacf2dfc8f6d182b6eb6aa3
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cardinal/package.nix | 63 +++++++++++++++-------------
 1 file changed, 33 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ca/cardinal/package.nix b/pkgs/by-name/ca/cardinal/package.nix
index 9895f34d51ad..cd88194a659b 100644
--- a/pkgs/by-name/ca/cardinal/package.nix
+++ b/pkgs/by-name/ca/cardinal/package.nix
@@ -52,29 +52,28 @@ stdenv.mkDerivation rec {
     python3
   ];
 
-  buildInputs =
-    [
-      dbus
-      fftwFloat
-      freetype
-      jansson
-      libarchive
-      liblo
-      libsamplerate
-      libsndfile
-      speexdsp
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libGL
-      libX11
-      libXcursor
-      libXext
-      libXrandr
-      libglvnd # libGL.so
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin ([
-      apple-sdk_15
-    ]);
+  buildInputs = [
+    dbus
+    fftwFloat
+    freetype
+    jansson
+    libarchive
+    liblo
+    libsamplerate
+    libsndfile
+    speexdsp
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    libX11
+    libXcursor
+    libXext
+    libXrandr
+    libglvnd # libGL.so
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin ([
+    apple-sdk_15
+  ]);
 
   hardeningDisable = [ "format" ];
   
@@ -86,6 +85,14 @@ stdenv.mkDerivation rec {
     ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "CROSS_COMPILING=true"
     ++ lib.optional headless "HEADLESS=true";
 
+  postPatch = lib.optionals stdenv.hostPlatform.isDarwin ''
+    substituteInPlace ./src/CardinalRemote/main.cpp \
+      --replace "/Library/Application Support/Cardinal" $out/share/Cardinal
+
+    substituteInPlace ./src/CardinalCommon.cpp \
+      --replace "/Library/Application Support/Cardinal" $out/share/Cardinal
+  '';
+
   postInstall = lib.optionals stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/Cardinal \
     --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}
@@ -97,10 +104,10 @@ stdenv.mkDerivation rec {
     rm -f $out/bin/CardinalNative
   '';
 
-  installPhase =
-    if stdenv.hostPlatform.isDarwin then
+  installPhase = if stdenv.hostPlatform.isDarwin then
       ''
         mkdir -p $out/bin $out/lib/{lv2,clap,vst,vst3} $out/share/{cardinal,doc/cardinal/docs}
+
         cp -rf bin/*.lv2      $out/lib/lv2/
         cp -rf bin/*.clap     $out/lib/clap/
         cp -rf bin/*.vst      $out/lib/vst/
@@ -122,11 +129,7 @@ stdenv.mkDerivation rec {
     description = "Plugin wrapper around VCV Rack";
     homepage = "https://github.com/DISTRHO/cardinal";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      magnetophon
-      PowerUser64
-      multivac61
-    ];
+    maintainers = with lib.maintainers; [ magnetophon PowerUser64 multivac61 ];
     mainProgram = "Cardinal";
     platforms = lib.platforms.all;
   };
