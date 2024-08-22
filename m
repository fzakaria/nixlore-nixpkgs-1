From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flameshot: fix build on Darwin
Date: Thu, 22 Aug 2024 23:32:56 +0000
Message-ID: <336647.patch.0174d4a34cbd@nixpkgs.nixlore.dev>
In-Reply-To: <336647@nixpkgs.nixlore.dev>
References: <336647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336647/commits/0174d4a34cbdb0406796669d2553c3d5e46c9ea1
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flameshot/package.nix | 75 ++++++++++++++++++++++-----
 1 file changed, 62 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
index 287225141bfb..f8172c2ecc03 100644
--- a/pkgs/by-name/fl/flameshot/package.nix
+++ b/pkgs/by-name/fl/flameshot/package.nix
@@ -1,9 +1,13 @@
 {
   stdenv,
   lib,
+  overrideSDK,
+  darwin,
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  imagemagick,
+  libicns,
   libsForQt5,
   grim,
   makeBinaryWrapper,
@@ -12,7 +16,13 @@
   enableMonochromeIcon ? false,
 }:
 
-stdenv.mkDerivation {
+assert stdenv.isDarwin -> (!enableWlrSupport);
+
+let
+  stdenv' = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;
+in
+
+stdenv'.mkDerivation {
   pname = "flameshot";
   # wlr screenshotting is currently only available on unstable version (>12.1.0)
   version = "12.1.0-unstable-2024-08-02";
@@ -42,29 +52,68 @@ stdenv.mkDerivation {
     ++ lib.optionals stdenv.isLinux [
       (lib.cmakeBool "USE_WAYLAND_CLIPBOARD" true)
       (lib.cmakeBool "USE_WAYLAND_GRIM" enableWlrSupport)
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      (lib.cmakeFeature "Qt5_DIR" "${libsForQt5.qtbase.dev}/lib/cmake/Qt5")
     ];
 
-  nativeBuildInputs = [
-    cmake
-    libsForQt5.qttools
-    libsForQt5.qtsvg
-    libsForQt5.wrapQtAppsHook
-    makeBinaryWrapper
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+      libsForQt5.qttools
+      libsForQt5.qtsvg
+      libsForQt5.wrapQtAppsHook
+      makeBinaryWrapper
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      imagemagick
+      libicns
+    ];
 
   buildInputs = [
     libsForQt5.qtbase
     libsForQt5.kguiaddons
   ];
 
-  dontWrapQtApps = true;
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    # Fix icns generation running concurrently with png generation
+    sed -E -i '/"iconutil -o/i\
+        )\
+        execute_process(\
+    ' src/CMakeLists.txt
 
-  postFixup = ''
-    wrapProgram $out/bin/flameshot \
-      ${lib.optionalString enableWlrSupport "--prefix PATH : ${lib.makeBinPath [ grim ]}"} \
-      ''${qtWrapperArgs[@]}
+    # Replace unavailable commands
+    sed -E -i \
+        -e 's/"sips -z ([0-9]+) ([0-9]+) +(.+) --out /"magick \3 -resize \1x\2\! /' \
+        -e 's/"iconutil -o (.+) -c icns (.+)"/"png2icns \1 \2\/*{16,32,128,256,512}.png"/' \
+        src/CMakeLists.txt
   '';
 
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    mkdir $out/Applications
+    mv $out/bin/flameshot.app $out/Applications
+
+    ln -s $out/Applications/flameshot.app/Contents/MacOS/flameshot $out/bin/flameshot
+
+    rm -r $out/share/applications
+    rm -r $out/share/dbus*
+    rm -r $out/share/icons
+    rm -r $out/share/metainfo
+  '';
+
+  dontWrapQtApps = true;
+
+  postFixup =
+    let
+      binary =
+        if stdenv.isDarwin then "Applications/flameshot.app/Contents/MacOS/flameshot" else "bin/flameshot";
+    in
+    ''
+      wrapProgram $out/${binary} \
+        ${lib.optionalString enableWlrSupport "--prefix PATH : ${lib.makeBinPath [ grim ]}"} \
+        ''${qtWrapperArgs[@]}
+    '';
+
   passthru = {
     updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
   };
