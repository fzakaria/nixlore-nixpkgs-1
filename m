From: "Francesco Zanini" <francesco@zanini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] opentrack: 2022.3.0 -> 2023.3.0
Date: Sun, 20 Oct 2024 08:32:14 +0000
Message-ID: <349971.patch.97b142821aee@nixpkgs.nixlore.dev>
In-Reply-To: <349971@nixpkgs.nixlore.dev>
References: <349971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349971/commits/97b142821aee9766794f6abd20c2edb02b9e761c
X-GitHub-Login: lmeunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentrack/0001-fix-wine-no-wrapper.patch  | 24 +++++++++++++++++++
 pkgs/applications/misc/opentrack/default.nix  | 13 ++++++----
 2 files changed, 33 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/applications/misc/opentrack/0001-fix-wine-no-wrapper.patch

diff --git a/pkgs/applications/misc/opentrack/0001-fix-wine-no-wrapper.patch b/pkgs/applications/misc/opentrack/0001-fix-wine-no-wrapper.patch
new file mode 100644
index 000000000000..2f4dcdf7ec68
--- /dev/null
+++ b/pkgs/applications/misc/opentrack/0001-fix-wine-no-wrapper.patch
@@ -0,0 +1,24 @@
+From d501d7e0b237ed0c305525788b423d842ffa356d Mon Sep 17 00:00:00 2001
+From: Francesco Zanini <francesco@zanini.me>
+Date: Mon, 13 Nov 2023 08:59:42 +0100
+Subject: [PATCH] Fix build for wine without wrapper
+
+`connected_game` is only declared in a specific configuration.
+---
+ proto-wine/ftnoir_protocol_wine.cpp | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/proto-wine/ftnoir_protocol_wine.cpp b/proto-wine/ftnoir_protocol_wine.cpp
+index 75526c54a..c44cfc43b 100644
+--- a/proto-wine/ftnoir_protocol_wine.cpp
++++ b/proto-wine/ftnoir_protocol_wine.cpp
+@@ -137,7 +137,9 @@ module_status wine::initialize()
+         qDebug() << "proto/wine: shm success";
+ 
+         // display "waiting for game message" (overwritten once a game is detected)
++#ifndef OTR_WINE_NO_WRAPPER
+         connected_game = "waiting for game...";
++#endif
+     }
+     else {
+         qDebug() << "proto/wine: shm no success";
diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
index d28a9e52a902..0f08afcafe8d 100644
--- a/pkgs/applications/misc/opentrack/default.nix
+++ b/pkgs/applications/misc/opentrack/default.nix
@@ -18,14 +18,14 @@
   makeDesktopItem,
   fetchurl,
 }: let
-  version = "2022.3.0";
+  version = "2023.3.0";
 
   aruco = callPackage ./aruco.nix {};
 
   # license.txt inside the zip file is MIT
   xplaneSdk = fetchzip {
-    url = "https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sample_templates/XPSDK303.zip";
-    sha256 = "11wqjsr996c5qhiv2djsd55gc373a9qcq30dvc6rhzm0fys42zba";
+    url = "https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sample_templates/XPSDK401.zip";
+    hash = "sha256-tUT9yV1949QVr5VebU/7esg7wwWkyak2TSA/kQSrbeo=";
   };
 in
   mkDerivation {
@@ -36,9 +36,14 @@ in
       owner = "opentrack";
       repo = "opentrack";
       rev = "opentrack-${version}";
-      sha256 = "sha256-8gpNORTJclYUYp57Vw/0YO3XC9Idurt0a79fhqx0+mo=";
+      sha256 = "sha256-C0jLS55DcLJh/e5yM8kLG7fhhKvBNllv5HkfCWRIfc4=";
     };
 
+    patches = [
+      # https://github.com/opentrack/opentrack/pull/1754
+      ./0001-fix-wine-no-wrapper.patch
+    ];
+
     nativeBuildInputs = [cmake pkg-config ninja copyDesktopItems];
     buildInputs = [qtbase qttools opencv4 procps eigen libXdmcp libevdev aruco];
 
