From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] treewide: add updateScript to gnome circle packages
Date: Tue, 24 Dec 2024 06:24:35 +0000
Message-ID: <367823.patch.b5f4e99e36c2@nixpkgs.nixlore.dev>
In-Reply-To: <367823@nixpkgs.nixlore.dev>
References: <367823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367823/commits/b5f4e99e36c2e654f04230bfa98debaa7ad237a1
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gnome-decoder/default.nix  |  5 +++++
 .../applications/graphics/gnome-obfuscate/default.nix |  5 +++++
 pkgs/by-name/am/amberol/package.nix                   |  5 +++++
 pkgs/by-name/ap/apostrophe/package.nix                |  2 ++
 pkgs/by-name/au/authenticator/package.nix             |  5 +++++
 pkgs/by-name/bi/biblioteca/package.nix                |  5 +++++
 pkgs/by-name/bi/binary/package.nix                    |  5 +++++
 pkgs/by-name/bl/blanket/package.nix                   |  5 +++++
 pkgs/by-name/bo/boatswain/package.nix                 |  5 +++++
 pkgs/by-name/ca/cartridges/package.nix                |  5 +++++
 pkgs/by-name/ch/chess-clock/package.nix               |  5 +++++
 pkgs/by-name/ci/citations/package.nix                 | 11 ++++++++---
 pkgs/by-name/cl/clairvoyant/package.nix               |  5 +++++
 pkgs/by-name/cu/curtail/package.nix                   |  5 +++++
 pkgs/by-name/de/deja-dup/package.nix                  |  5 +++++
 pkgs/by-name/di/diebahn/package.nix                   |  5 +++++
 pkgs/by-name/ea/eartag/package.nix                    |  5 +++++
 pkgs/by-name/el/elastic/package.nix                   |  5 +++++
 pkgs/by-name/em/emblem/package.nix                    |  5 +++++
 pkgs/by-name/er/errands/package.nix                   |  5 +++++
 pkgs/by-name/ey/eyedropper/package.nix                |  5 +++++
 pkgs/by-name/fo/forge-sparks/package.nix              |  5 +++++
 pkgs/by-name/fr/fragments/package.nix                 |  5 +++++
 pkgs/by-name/fr/fretboard/package.nix                 |  5 +++++
 pkgs/by-name/gn/gnome-graphs/package.nix              |  5 +++++
 pkgs/by-name/gn/gnome-podcasts/package.nix            |  5 +++++
 pkgs/by-name/gn/gnome-secrets/package.nix             |  5 +++++
 pkgs/by-name/gn/gnome-solanum/package.nix             |  5 +++++
 pkgs/by-name/he/health/package.nix                    |  5 +++++
 pkgs/by-name/hi/hieroglyphic/package.nix              |  5 +++++
 pkgs/by-name/im/impression/package.nix                |  5 +++++
 pkgs/by-name/ju/junction/package.nix                  |  5 +++++
 pkgs/by-name/le/letterpress/package.nix               |  5 +++++
 pkgs/by-name/lo/lorem/package.nix                     |  5 +++++
 pkgs/by-name/me/metadata-cleaner/package.nix          |  5 +++++
 pkgs/by-name/mo/mousai/package.nix                    |  5 +++++
 pkgs/by-name/pa/paper-clip/package.nix                |  5 +++++
 pkgs/by-name/pi/pika-backup/package.nix               |  5 +++++
 pkgs/by-name/ra/raider/package.nix                    |  5 +++++
 pkgs/by-name/sh/share-preview/package.nix             |  5 +++++
 pkgs/by-name/sh/shortwave/package.nix                 |  5 +++++
 pkgs/by-name/sw/switcheroo/package.nix                |  5 +++++
 pkgs/by-name/ta/tangram/package.nix                   |  5 +++++
 pkgs/by-name/te/textpieces/package.nix                |  5 +++++
 pkgs/by-name/va/valuta/package.nix                    |  5 +++++
 pkgs/by-name/vi/video-trimmer/package.nix             |  5 +++++
 pkgs/by-name/wa/warp/package.nix                      |  5 +++++
 pkgs/by-name/we/webfontkitgenerator/package.nix       |  5 +++++
 pkgs/by-name/wi/wike/package.nix                      |  2 ++
 pkgs/tools/misc/gaphor/default.nix                    |  5 +++++
 50 files changed, 247 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/gnome-decoder/default.nix b/pkgs/applications/graphics/gnome-decoder/default.nix
index df8c43f39870..3114262e765f 100644
--- a/pkgs/applications/graphics/gnome-decoder/default.nix
+++ b/pkgs/applications/graphics/gnome-decoder/default.nix
@@ -23,6 +23,7 @@
 , appstream-glib
 , desktop-file-utils
 , glycin-loaders
+, nix-update-script
 }:
 
 clangStdenv.mkDerivation rec {
@@ -80,6 +81,10 @@ clangStdenv.mkDerivation rec {
     gst-plugins-rs # for gtk4paintablesink
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Scan and Generate QR Codes";
     homepage = "https://gitlab.gnome.org/World/decoder";
diff --git a/pkgs/applications/graphics/gnome-obfuscate/default.nix b/pkgs/applications/graphics/gnome-obfuscate/default.nix
index d860605c1232..5c8a61a5d25c 100644
--- a/pkgs/applications/graphics/gnome-obfuscate/default.nix
+++ b/pkgs/applications/graphics/gnome-obfuscate/default.nix
@@ -18,6 +18,7 @@
   gdk-pixbuf,
   libadwaita,
   Foundation,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -70,6 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
       Foundation
     ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Censor private information";
     homepage = "https://gitlab.gnome.org/World/obfuscate";
diff --git a/pkgs/by-name/am/amberol/package.nix b/pkgs/by-name/am/amberol/package.nix
index 6eb7ee24c003..f19812224e0f 100644
--- a/pkgs/by-name/am/amberol/package.nix
+++ b/pkgs/by-name/am/amberol/package.nix
@@ -18,6 +18,7 @@
   gst_all_1,
   libadwaita,
   dbus,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -72,6 +73,10 @@ stdenv.mkDerivation rec {
       gst-libav
     ]);
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     homepage = "https://gitlab.gnome.org/World/amberol";
     description = "Small and simple sound and music player";
diff --git a/pkgs/by-name/ap/apostrophe/package.nix b/pkgs/by-name/ap/apostrophe/package.nix
index c758a8f1bc65..955113945be4 100644
--- a/pkgs/by-name/ap/apostrophe/package.nix
+++ b/pkgs/by-name/ap/apostrophe/package.nix
@@ -16,6 +16,7 @@
   webkitgtk_6_0,
   texliveMedium,
   shared-mime-info,
+  nix-update-script,
 }:
 
 let
@@ -98,6 +99,7 @@ python3Packages.buildPythonApplication {
 
   passthru = {
     inherit reveal-js;
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/au/authenticator/package.nix b/pkgs/by-name/au/authenticator/package.nix
index 6a293cfff79c..472c604d0ec3 100644
--- a/pkgs/by-name/au/authenticator/package.nix
+++ b/pkgs/by-name/au/authenticator/package.nix
@@ -21,6 +21,7 @@
 , wayland
 , zbar
 , glycin-loaders
+, nix-update-script
 }:
 
 stdenv.mkDerivation rec {
@@ -80,6 +81,10 @@ stdenv.mkDerivation rec {
     zbar
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Two-factor authentication code generator for GNOME";
     mainProgram = "authenticator";
diff --git a/pkgs/by-name/bi/biblioteca/package.nix b/pkgs/by-name/bi/biblioteca/package.nix
index 178b31f2ddb3..f857d8f7a723 100644
--- a/pkgs/by-name/bi/biblioteca/package.nix
+++ b/pkgs/by-name/bi/biblioteca/package.nix
@@ -18,6 +18,7 @@
   wrapGAppsHook4,
   glib-networking,
   symlinkJoin,
+  nix-update-script,
   extraDocsPackage ? [ ],
 }:
 
@@ -93,6 +94,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     homepage = "https://apps.gnome.org/Biblioteca/";
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/bi/binary/package.nix b/pkgs/by-name/bi/binary/package.nix
index 0dc39f3a428c..615408de74fe 100644
--- a/pkgs/by-name/bi/binary/package.nix
+++ b/pkgs/by-name/bi/binary/package.nix
@@ -10,6 +10,7 @@
   libadwaita,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   python3Packages,
   wrapGAppsHook4,
@@ -56,6 +57,10 @@ python3Packages.buildPythonApplication rec {
     mesonCheckPhase
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Small and simple app to convert numbers to a different base";
     homepage = "https://github.com/fizzyizzy05/binary";
diff --git a/pkgs/by-name/bl/blanket/package.nix b/pkgs/by-name/bl/blanket/package.nix
index e2ae6ee25aad..631bc5062921 100644
--- a/pkgs/by-name/bl/blanket/package.nix
+++ b/pkgs/by-name/bl/blanket/package.nix
@@ -13,6 +13,7 @@
   libadwaita,
   gobject-introspection,
   gst_all_1,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -62,6 +63,10 @@ python3Packages.buildPythonApplication rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Listen to different sounds";
     homepage = "https://github.com/rafaelmardojai/blanket";
diff --git a/pkgs/by-name/bo/boatswain/package.nix b/pkgs/by-name/bo/boatswain/package.nix
index 7481330831bf..4dbdaa3e462c 100644
--- a/pkgs/by-name/bo/boatswain/package.nix
+++ b/pkgs/by-name/bo/boatswain/package.nix
@@ -19,6 +19,7 @@
   libsecret,
   libsoup_3,
   libpeas2,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -56,6 +57,10 @@ stdenv.mkDerivation rec {
     libpeas2
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Control Elgato Stream Deck devices";
     homepage = "https://gitlab.gnome.org/World/boatswain";
diff --git a/pkgs/by-name/ca/cartridges/package.nix b/pkgs/by-name/ca/cartridges/package.nix
index 679e2e0750c7..3edfca864c12 100644
--- a/pkgs/by-name/ca/cartridges/package.nix
+++ b/pkgs/by-name/ca/cartridges/package.nix
@@ -11,6 +11,7 @@
   libadwaita,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   python3Packages,
   wrapGAppsHook4,
@@ -69,6 +70,10 @@ python3Packages.buildPythonApplication rec {
     mesonCheckPhase
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "GTK4 + Libadwaita game launcher";
     longDescription = ''
diff --git a/pkgs/by-name/ch/chess-clock/package.nix b/pkgs/by-name/ch/chess-clock/package.nix
index f4ed3ce57709..232b59c1bdba 100644
--- a/pkgs/by-name/ch/chess-clock/package.nix
+++ b/pkgs/by-name/ch/chess-clock/package.nix
@@ -8,6 +8,7 @@
   libadwaita,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   python3,
   stdenv,
@@ -46,6 +47,10 @@ stdenv.mkDerivation rec {
     ))
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Time games of over-the-board chess";
     homepage = "https://gitlab.gnome.org/World/chess-clock";
diff --git a/pkgs/by-name/ci/citations/package.nix b/pkgs/by-name/ci/citations/package.nix
index 1168a6bab8fc..b030947b0238 100644
--- a/pkgs/by-name/ci/citations/package.nix
+++ b/pkgs/by-name/ci/citations/package.nix
@@ -19,6 +19,7 @@
   testers,
   wrapGAppsHook4,
   clippy,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -80,9 +81,13 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i -e '/PATH=/d' ../src/meson.build
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "citations --help";
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "citations --help";
+    };
+
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/cl/clairvoyant/package.nix b/pkgs/by-name/cl/clairvoyant/package.nix
index 854d98794cd4..b6f6ae3ddb19 100644
--- a/pkgs/by-name/cl/clairvoyant/package.nix
+++ b/pkgs/by-name/cl/clairvoyant/package.nix
@@ -10,6 +10,7 @@
   stdenv,
   vala,
   wrapGAppsHook4,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,6 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
     libportal
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     changelog = "https://github.com/cassidyjames/clairvoyant/releases/tag/${finalAttrs.version}";
     description = "Ask questions, get psychic answers";
diff --git a/pkgs/by-name/cu/curtail/package.nix b/pkgs/by-name/cu/curtail/package.nix
index 38230841c462..dbe74dee24eb 100644
--- a/pkgs/by-name/cu/curtail/package.nix
+++ b/pkgs/by-name/cu/curtail/package.nix
@@ -17,6 +17,7 @@
   optipng,
   pngquant,
   oxipng,
+  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -76,6 +77,10 @@ python3.pkgs.buildPythonApplication rec {
     )
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Simple & useful image compressor";
     mainProgram = "curtail";
diff --git a/pkgs/by-name/de/deja-dup/package.nix b/pkgs/by-name/de/deja-dup/package.nix
index 607b4ec144f8..b45c605a9d92 100644
--- a/pkgs/by-name/de/deja-dup/package.nix
+++ b/pkgs/by-name/de/deja-dup/package.nix
@@ -21,6 +21,7 @@
   json-glib,
   duplicity,
   rclone,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -74,6 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Simple backup tool";
     longDescription = ''
diff --git a/pkgs/by-name/di/diebahn/package.nix b/pkgs/by-name/di/diebahn/package.nix
index 305029b34022..158879695c4b 100644
--- a/pkgs/by-name/di/diebahn/package.nix
+++ b/pkgs/by-name/di/diebahn/package.nix
@@ -19,6 +19,7 @@
   gettext,
   darwin,
   blueprint-compiler,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -76,6 +77,10 @@ stdenv.mkDerivation rec {
     GETTEXT_LIB_DIR = "${lib.getLib gettext}/lib";
   };
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     changelog = "https://gitlab.com/schmiddi-on-mobile/railway/-/blob/${src.rev}/CHANGELOG.md";
     description = "Travel with all your train information in one place. Also known as Railway";
diff --git a/pkgs/by-name/ea/eartag/package.nix b/pkgs/by-name/ea/eartag/package.nix
index b57938796c2f..d55be4b866e2 100644
--- a/pkgs/by-name/ea/eartag/package.nix
+++ b/pkgs/by-name/ea/eartag/package.nix
@@ -17,6 +17,7 @@
   librsvg,
   python3Packages,
   blueprint-compiler,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -73,6 +74,10 @@ python3Packages.buildPythonApplication rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     homepage = "https://gitlab.gnome.org/World/eartag";
     description = "Simple music tag editor";
diff --git a/pkgs/by-name/el/elastic/package.nix b/pkgs/by-name/el/elastic/package.nix
index fb59c6a86c32..f8b981bf33ce 100644
--- a/pkgs/by-name/el/elastic/package.nix
+++ b/pkgs/by-name/el/elastic/package.nix
@@ -13,6 +13,7 @@
 , wrapGAppsHook4
 , desktop-file-utils
 , template-glib
+, nix-update-script
 }:
 
 stdenv.mkDerivation rec {
@@ -45,6 +46,10 @@ stdenv.mkDerivation rec {
     template-glib
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Design spring animations";
     homepage = "https://gitlab.gnome.org/World/elastic/";
diff --git a/pkgs/by-name/em/emblem/package.nix b/pkgs/by-name/em/emblem/package.nix
index 5cf592125649..439d8368a3c3 100644
--- a/pkgs/by-name/em/emblem/package.nix
+++ b/pkgs/by-name/em/emblem/package.nix
@@ -14,6 +14,7 @@
   libadwaita,
   libxml2,
   darwin,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -62,6 +63,10 @@ stdenv.mkDerivation rec {
     ]
   );
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Generate project icons and avatars from a symbolic icon";
     mainProgram = "emblem";
diff --git a/pkgs/by-name/er/errands/package.nix b/pkgs/by-name/er/errands/package.nix
index 0b3c2a4439e8..7448804c3696 100644
--- a/pkgs/by-name/er/errands/package.nix
+++ b/pkgs/by-name/er/errands/package.nix
@@ -14,6 +14,7 @@
   libportal,
   gtk4,
   gtksourceview5,
+  nix-update-script,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "errands";
@@ -59,6 +60,10 @@ python3Packages.buildPythonApplication rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Manage your tasks";
     changelog = "https://github.com/mrvladus/Errands/releases/tag/${version}";
diff --git a/pkgs/by-name/ey/eyedropper/package.nix b/pkgs/by-name/ey/eyedropper/package.nix
index 8f7be44128c7..5c30bd814332 100644
--- a/pkgs/by-name/ey/eyedropper/package.nix
+++ b/pkgs/by-name/ey/eyedropper/package.nix
@@ -15,6 +15,7 @@
   wrapGAppsHook4,
   appstream-glib,
   desktop-file-utils,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -53,6 +54,10 @@ stdenv.mkDerivation rec {
     libadwaita
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Pick and format colors";
     homepage = "https://github.com/FineFindus/eyedropper";
diff --git a/pkgs/by-name/fo/forge-sparks/package.nix b/pkgs/by-name/fo/forge-sparks/package.nix
index 6d1e022e83d7..64f78c60b953 100644
--- a/pkgs/by-name/fo/forge-sparks/package.nix
+++ b/pkgs/by-name/fo/forge-sparks/package.nix
@@ -13,6 +13,7 @@
   libsoup_3,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   stdenv,
   wrapGAppsHook4,
@@ -59,6 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
     libsoup_3
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     changelog = "https://github.com/rafaelmardojai/forge-sparks/releases/tag/${finalAttrs.version}";
     description = "Get Git forges notifications";
diff --git a/pkgs/by-name/fr/fragments/package.nix b/pkgs/by-name/fr/fragments/package.nix
index 52e6914e1486..2107dd0c6631 100644
--- a/pkgs/by-name/fr/fragments/package.nix
+++ b/pkgs/by-name/fr/fragments/package.nix
@@ -12,6 +12,7 @@
   libadwaita,
   meson,
   ninja,
+  nix-update-script,
   openssl,
   pkg-config,
   rustPlatform,
@@ -67,6 +68,10 @@ stdenv.mkDerivation rec {
     )
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     homepage = "https://gitlab.gnome.org/World/Fragments";
     description = "Easy to use BitTorrent client for the GNOME desktop environment";
diff --git a/pkgs/by-name/fr/fretboard/package.nix b/pkgs/by-name/fr/fretboard/package.nix
index 5f10d06ff112..d9debb71f9f6 100644
--- a/pkgs/by-name/fr/fretboard/package.nix
+++ b/pkgs/by-name/fr/fretboard/package.nix
@@ -10,6 +10,7 @@
   libadwaita,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   rustPlatform,
   rustc,
@@ -62,6 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     changelog = "https://github.com/bragefuglseth/fretboard/releases/tag/v${finalAttrs.version}";
     description = "Look up guitar chords";
diff --git a/pkgs/by-name/gn/gnome-graphs/package.nix b/pkgs/by-name/gn/gnome-graphs/package.nix
index 16850b503157..522302e22524 100644
--- a/pkgs/by-name/gn/gnome-graphs/package.nix
+++ b/pkgs/by-name/gn/gnome-graphs/package.nix
@@ -14,6 +14,7 @@
   shared-mime-info,
   libadwaita,
   libgee,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -65,6 +66,10 @@ python3Packages.buildPythonApplication rec {
     )
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Simple, yet powerful tool that allows you to plot and manipulate your data with ease";
     homepage = "https://apps.gnome.org/Graphs";
diff --git a/pkgs/by-name/gn/gnome-podcasts/package.nix b/pkgs/by-name/gn/gnome-podcasts/package.nix
index 15c9bddf4b55..94504c6e2324 100644
--- a/pkgs/by-name/gn/gnome-podcasts/package.nix
+++ b/pkgs/by-name/gn/gnome-podcasts/package.nix
@@ -20,6 +20,7 @@
   sqlite,
   gst_all_1,
   wrapGAppsHook4,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -69,6 +70,10 @@ stdenv.mkDerivation rec {
   # tests require network
   doCheck = false;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Listen to your favorite podcasts";
     mainProgram = "gnome-podcasts";
diff --git a/pkgs/by-name/gn/gnome-secrets/package.nix b/pkgs/by-name/gn/gnome-secrets/package.nix
index d0bcb758b254..5e5fe23166ec 100644
--- a/pkgs/by-name/gn/gnome-secrets/package.nix
+++ b/pkgs/by-name/gn/gnome-secrets/package.nix
@@ -14,6 +14,7 @@
   desktop-file-utils,
   appstream-glib,
   libadwaita,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -65,6 +66,10 @@ python3Packages.buildPythonApplication rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Password manager for GNOME which makes use of the KeePass v.4 format";
     homepage = "https://gitlab.gnome.org/World/secrets";
diff --git a/pkgs/by-name/gn/gnome-solanum/package.nix b/pkgs/by-name/gn/gnome-solanum/package.nix
index ace79bc35ce1..2b22d1bf2d43 100644
--- a/pkgs/by-name/gn/gnome-solanum/package.nix
+++ b/pkgs/by-name/gn/gnome-solanum/package.nix
@@ -18,6 +18,7 @@
   gtk4,
   gst_all_1,
   libadwaita,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -66,6 +67,10 @@ stdenv.mkDerivation rec {
     gst_all_1.gst-plugins-bad
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     homepage = "https://gitlab.gnome.org/World/Solanum";
     description = "Pomodoro timer for the GNOME desktop";
diff --git a/pkgs/by-name/he/health/package.nix b/pkgs/by-name/he/health/package.nix
index 121a81a3c383..e87cda81e63f 100644
--- a/pkgs/by-name/he/health/package.nix
+++ b/pkgs/by-name/he/health/package.nix
@@ -14,6 +14,7 @@
   libsecret,
   tinysparql,
   darwin,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -62,6 +63,10 @@ stdenv.mkDerivation rec {
     ]
   );
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Health tracking app for the GNOME desktop";
     homepage = "https://apps.gnome.org/app/dev.Cogitri.Health";
diff --git a/pkgs/by-name/hi/hieroglyphic/package.nix b/pkgs/by-name/hi/hieroglyphic/package.nix
index 25201e78b117..4e276e185d63 100644
--- a/pkgs/by-name/hi/hieroglyphic/package.nix
+++ b/pkgs/by-name/hi/hieroglyphic/package.nix
@@ -15,6 +15,7 @@
   libadwaita,
   gettext,
   appstream,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -54,6 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
   # needed for darwin
   env.GETTEXT_DIR = "${gettext}";
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     changelog = "https://github.com/FineFindus/Hieroglyphic/releases/tag/v${finalAttrs.version}";
     description = "Tool based on detexify for finding LaTeX symbols from drawings";
diff --git a/pkgs/by-name/im/impression/package.nix b/pkgs/by-name/im/impression/package.nix
index d9aad2aed2c7..22b359200ff3 100644
--- a/pkgs/by-name/im/impression/package.nix
+++ b/pkgs/by-name/im/impression/package.nix
@@ -19,6 +19,7 @@
   libadwaita,
   openssl,
   pango,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,6 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
     pango
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Straight-forward and modern application to create bootable drives";
     homepage = "https://gitlab.com/adhami3310/Impression";
diff --git a/pkgs/by-name/ju/junction/package.nix b/pkgs/by-name/ju/junction/package.nix
index 1ac6acd796cc..23f0887f7c23 100644
--- a/pkgs/by-name/ju/junction/package.nix
+++ b/pkgs/by-name/ju/junction/package.nix
@@ -14,6 +14,7 @@
   gtk4,
   libadwaita,
   libportal-gtk4,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -63,6 +64,10 @@ stdenv.mkDerivation rec {
     sed -i "1s|.*|#!/usr/bin/gjs -m|" $out/bin/re.sonny.Junction
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     mainProgram = "re.sonny.Junction";
     description = "Choose the application to open files and links";
diff --git a/pkgs/by-name/le/letterpress/package.nix b/pkgs/by-name/le/letterpress/package.nix
index 4f125c4abbcc..d477cf87ae0b 100644
--- a/pkgs/by-name/le/letterpress/package.nix
+++ b/pkgs/by-name/le/letterpress/package.nix
@@ -14,6 +14,7 @@
   ninja,
   pkg-config,
   python3Packages,
+  nix-update-script,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "letterpress";
@@ -68,6 +69,10 @@ python3Packages.buildPythonApplication rec {
     makeWrapperArgs+=(''${gappsWrapperArgs[@]} --prefix PATH : ${lib.makeBinPath runtimeDeps})
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Create beautiful ASCII art";
     longDescription = ''
diff --git a/pkgs/by-name/lo/lorem/package.nix b/pkgs/by-name/lo/lorem/package.nix
index 41efde9e8980..0ac17840129b 100644
--- a/pkgs/by-name/lo/lorem/package.nix
+++ b/pkgs/by-name/lo/lorem/package.nix
@@ -8,6 +8,7 @@
   libadwaita,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   rustPlatform,
   rustc,
@@ -50,6 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     changelog = "https://gitlab.gnome.org/World/design/lorem/-/releases/${finalAttrs.version}";
     description = "Generate placeholder text";
diff --git a/pkgs/by-name/me/metadata-cleaner/package.nix b/pkgs/by-name/me/metadata-cleaner/package.nix
index efe4c1f05325..1f42f6b474f3 100644
--- a/pkgs/by-name/me/metadata-cleaner/package.nix
+++ b/pkgs/by-name/me/metadata-cleaner/package.nix
@@ -12,6 +12,7 @@
   librsvg,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   poppler_gi,
   wrapGAppsHook4,
@@ -56,6 +57,10 @@ python3.pkgs.buildPythonApplication rec {
     pygobject3
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Python GTK application to view and clean metadata in files, using mat2";
     mainProgram = "metadata-cleaner";
diff --git a/pkgs/by-name/mo/mousai/package.nix b/pkgs/by-name/mo/mousai/package.nix
index a90be468bc20..5bbee8e4ac02 100644
--- a/pkgs/by-name/mo/mousai/package.nix
+++ b/pkgs/by-name/mo/mousai/package.nix
@@ -15,6 +15,7 @@
   libsoup_3,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   rustPlatform,
   rustc,
@@ -63,6 +64,10 @@ stdenv.mkDerivation rec {
     libsoup_3
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Identify any songs in seconds";
     mainProgram = "mousai";
diff --git a/pkgs/by-name/pa/paper-clip/package.nix b/pkgs/by-name/pa/paper-clip/package.nix
index 36e6c8b9c246..36be5f4c7bb1 100644
--- a/pkgs/by-name/pa/paper-clip/package.nix
+++ b/pkgs/by-name/pa/paper-clip/package.nix
@@ -8,6 +8,7 @@
   libadwaita,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   poppler,
   stdenv,
@@ -43,6 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     poppler
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     changelog = "https://github.com/Diego-Ivan/Paper-Clip/releases/tag/v${finalAttrs.version}";
     description = "Edit PDF document metadata";
diff --git a/pkgs/by-name/pi/pika-backup/package.nix b/pkgs/by-name/pi/pika-backup/package.nix
index c12fa42c692b..760fdc069c24 100644
--- a/pkgs/by-name/pi/pika-backup/package.nix
+++ b/pkgs/by-name/pi/pika-backup/package.nix
@@ -18,6 +18,7 @@
   gtk4,
   libadwaita,
   libsecret,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -68,6 +69,10 @@ stdenv.mkDerivation rec {
     libsecret
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Simple backups based on borg";
     homepage = "https://apps.gnome.org/app/org.gnome.World.PikaBackup";
diff --git a/pkgs/by-name/ra/raider/package.nix b/pkgs/by-name/ra/raider/package.nix
index 81bff79d3c09..9283c6b443ae 100644
--- a/pkgs/by-name/ra/raider/package.nix
+++ b/pkgs/by-name/ra/raider/package.nix
@@ -9,6 +9,7 @@
   meson,
   mesonEmulatorHook,
   ninja,
+  nix-update-script,
   pkg-config,
   stdenv,
   wrapGAppsHook4,
@@ -44,6 +45,10 @@ stdenv.mkDerivation rec {
     libadwaita
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Permanently delete your files (also named File Shredder)";
     longDescription = ''
diff --git a/pkgs/by-name/sh/share-preview/package.nix b/pkgs/by-name/sh/share-preview/package.nix
index 94244a5b2ce1..2945bd6582fe 100644
--- a/pkgs/by-name/sh/share-preview/package.nix
+++ b/pkgs/by-name/sh/share-preview/package.nix
@@ -13,6 +13,7 @@
   libadwaita,
   openssl,
   darwin,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -57,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionals stdenv.hostPlatform.isDarwin [ "-Wno-error=incompatible-function-pointer-types" ]
   );
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Preview and debug websites metadata tags for social media share";
     homepage = "https://apps.gnome.org/SharePreview";
diff --git a/pkgs/by-name/sh/shortwave/package.nix b/pkgs/by-name/sh/shortwave/package.nix
index 7bca94ab44dd..e4344f093437 100644
--- a/pkgs/by-name/sh/shortwave/package.nix
+++ b/pkgs/by-name/sh/shortwave/package.nix
@@ -23,6 +23,7 @@
   libshumate,
   libseccomp,
   lcms2,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -77,6 +78,10 @@ stdenv.mkDerivation rec {
       gst-plugins-bad
     ]);
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     homepage = "https://gitlab.gnome.org/World/Shortwave";
     description = "Find and listen to internet radio stations";
diff --git a/pkgs/by-name/sw/switcheroo/package.nix b/pkgs/by-name/sw/switcheroo/package.nix
index 2f9b5f4979af..796a84638ad5 100644
--- a/pkgs/by-name/sw/switcheroo/package.nix
+++ b/pkgs/by-name/sw/switcheroo/package.nix
@@ -11,6 +11,7 @@
   libadwaita,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   rustPlatform,
   rustc,
@@ -69,6 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "16"
   ) "-Wno-error=incompatible-function-pointer-types";
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     changelog = "https://gitlab.com/adhami3310/Switcheroo/-/releases/v${finalAttrs.version}";
     description = "App for converting images between different formats";
diff --git a/pkgs/by-name/ta/tangram/package.nix b/pkgs/by-name/ta/tangram/package.nix
index a6a34feacc86..28875a45c51f 100644
--- a/pkgs/by-name/ta/tangram/package.nix
+++ b/pkgs/by-name/ta/tangram/package.nix
@@ -17,6 +17,7 @@
   hicolor-icon-theme,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   python3,
   webkitgtk_6_0,
@@ -83,6 +84,10 @@ stdenv.mkDerivation rec {
       -i $out/bin/re.sonny.Tangram
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Run web apps on your desktop";
     mainProgram = "re.sonny.Tangram";
diff --git a/pkgs/by-name/te/textpieces/package.nix b/pkgs/by-name/te/textpieces/package.nix
index 830b8fc4d44a..2dfb547531ce 100644
--- a/pkgs/by-name/te/textpieces/package.nix
+++ b/pkgs/by-name/te/textpieces/package.nix
@@ -15,6 +15,7 @@
   gtksourceview5,
   wrapGAppsHook4,
   desktop-file-utils,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -52,6 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
     gtksourceview5
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Swiss knife of text processing";
     longDescription = ''
diff --git a/pkgs/by-name/va/valuta/package.nix b/pkgs/by-name/va/valuta/package.nix
index aeed29f268e1..05a2a0ff7ba8 100644
--- a/pkgs/by-name/va/valuta/package.nix
+++ b/pkgs/by-name/va/valuta/package.nix
@@ -12,6 +12,7 @@
   libsoup_3,
   libadwaita,
   wrapGAppsHook4,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -56,6 +57,10 @@ python3Packages.buildPythonApplication rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Simple application for converting currencies, with support for various APIs";
     homepage = "https://github.com/ideveCore/Valuta";
diff --git a/pkgs/by-name/vi/video-trimmer/package.nix b/pkgs/by-name/vi/video-trimmer/package.nix
index bc04fa63c924..766d59a4f72c 100644
--- a/pkgs/by-name/vi/video-trimmer/package.nix
+++ b/pkgs/by-name/vi/video-trimmer/package.nix
@@ -15,6 +15,7 @@
   libadwaita,
   gst_all_1,
   ffmpeg-headless,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -69,6 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     homepage = "https://gitlab.gnome.org/YaLTeR/video-trimmer";
     description = "Trim videos quickly";
diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
index d9080b08326b..785bc4408504 100644
--- a/pkgs/by-name/wa/warp/package.nix
+++ b/pkgs/by-name/wa/warp/package.nix
@@ -19,6 +19,7 @@
   libadwaita,
   zbar,
   gst_all_1,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -70,6 +71,10 @@ stdenv.mkDerivation rec {
       gst-plugins-bad
     ]);
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Fast and secure file transfer";
     homepage = "https://apps.gnome.org/Warp/";
diff --git a/pkgs/by-name/we/webfontkitgenerator/package.nix b/pkgs/by-name/we/webfontkitgenerator/package.nix
index 3913fd85eb01..9359c11fdcda 100644
--- a/pkgs/by-name/we/webfontkitgenerator/package.nix
+++ b/pkgs/by-name/we/webfontkitgenerator/package.nix
@@ -13,6 +13,7 @@
   libsoup_3,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   python3,
   python3Packages,
@@ -63,6 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.brotli
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Webfont Kit Generator is a simple utility that allows you to generate woff, woff2 and the necessary CSS boilerplate from non-web font formats (otf & ttf)";
     mainProgram = "webfontkitgenerator";
diff --git a/pkgs/by-name/wi/wike/package.nix b/pkgs/by-name/wi/wike/package.nix
index c6738cf75c52..45546a31ded6 100644
--- a/pkgs/by-name/wi/wike/package.nix
+++ b/pkgs/by-name/wi/wike/package.nix
@@ -16,6 +16,7 @@
   libadwaita,
   glib-networking,
   webkitgtk_6_0,
+  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -64,6 +65,7 @@ python3.pkgs.buildPythonApplication rec {
 
   passthru = {
     tests.cross = pkgsCross.aarch64-multiplatform.wike;
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
index 09d6e4fdaa70..c19cb78cecf7 100644
--- a/pkgs/tools/misc/gaphor/default.nix
+++ b/pkgs/tools/misc/gaphor/default.nix
@@ -25,6 +25,7 @@
   librsvg,
   makeDesktopItem,
   python,
+  nix-update-script,
 }:
 
 buildPythonApplication rec {
@@ -93,6 +94,10 @@ buildPythonApplication rec {
     )
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Simple modeling tool written in Python";
     maintainers = [ ] ++ lib.teams.gnome-circle.members;
