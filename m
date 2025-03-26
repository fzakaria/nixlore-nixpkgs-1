From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openrgb: cleanup
Date: Wed, 26 Mar 2025 05:24:10 +0000
Message-ID: <393303.patch.a324c70f6148@nixpkgs.nixlore.dev>
In-Reply-To: <393303@nixpkgs.nixlore.dev>
References: <393303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393303/commits/a324c70f6148a50d2a875cc9a471bafbcd1f1ce5
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/op/openrgb/package.nix | 38 +++++++++++++++++------------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
index 86545e2d62f0..e76fe97ac9a3 100644
--- a/pkgs/by-name/op/openrgb/package.nix
+++ b/pkgs/by-name/op/openrgb/package.nix
@@ -22,19 +22,27 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XBLj4EfupyeVHRc0pVI7hrXFoCNJ7ak2yO0QSfhBsGU=";
   };
 
-  nativeBuildInputs = with libsForQt5; [
-    qmake
-    pkg-config
-    wrapQtAppsHook
-  ];
+  nativeBuildInputs =
+    [
+      pkg-config
+    ]
+    ++ (with libsForQt5; [
+      qmake
+      wrapQtAppsHook
+    ]);
 
-  buildInputs = with libsForQt5; [
-    libusb1
-    hidapi
-    mbedtls_2
-    qtbase
-    qttools
-  ];
+  buildInputs =
+    [
+
+      libusb1
+      hidapi
+      mbedtls_2
+    ]
+    ++ (with libsForQt5; [
+      qtbase
+      qttools
+      qtwayland
+    ]);
 
   postPatch = ''
     patchShebangs scripts/build-udev-rules.sh
@@ -75,12 +83,12 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     });
 
-  meta = with lib; {
+  meta = {
     description = "Open source RGB lighting control";
     homepage = "https://gitlab.com/CalcProgrammer1/OpenRGB";
     maintainers = [ ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
     mainProgram = "openrgb";
   };
 })
