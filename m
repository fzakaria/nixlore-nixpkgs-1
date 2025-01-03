From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtwayland: backport fix for qtwayland compositor
Date: Fri, 03 Jan 2025 06:48:34 +0000
Message-ID: <370520.patch.98cca0e02c9f@nixpkgs.nixlore.dev>
In-Reply-To: <370520@nixpkgs.nixlore.dev>
References: <370520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370520/commits/98cca0e02c9f1804d8ad86ddd6005c6b90055127
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtwayland.nix      | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index d9da2026079c..02e897b7efda 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -35,13 +35,20 @@ qtModule {
       url = "https://invent.kde.org/qt/qt/qtwayland/-/commit/24002ac6cbd01dbde4944b63c1f7c87ed2bd72b5.patch";
       hash = "sha256-Lz4Gv6FLhFGv7dVpqqcss6/w5jsGA8SKaNeWMHT0A/A=";
     })
-  ];
 
-  # Replace vendored wayland.xml with our matching version
-  # FIXME: remove when upstream updates past 1.23
-  postPatch = ''
-    cp ${wayland-scanner}/share/wayland/wayland.xml src/3rdparty/protocol/wayland/wayland.xml
-  '';
+    # run waylandscanner with private-code to avoid conflict with symbols from libwayland
+    # better solution for https://github.com/NixOS/nixpkgs/pull/337913
+    (fetchpatch2 {
+      url = "https://invent.kde.org/qt/qt/qtwayland/-/commit/67f121cc4c3865aa3a93cf563caa1d9da3c92695.patch";
+      hash = "sha256-uh5lecHlHCWyO1/EU5kQ00VS7eti3PEvPA2HBCL9K0k=";
+    })
+
+    # fix crash when attach differ shellsurface to the same shellsurfaceitem
+    (fetchpatch2 {
+      url = "https://invent.kde.org/qt/qt/qtwayland/-/commit/070414dd4155e13583e5e8b16bed1a5b68d32910.patch";
+      hash = "sha256-JLTdSEbqM6OSijk0cgC419AdLE+PF5KbFh3ypgYUKz8=";
+    })
+  ];
 
   meta = {
     platforms = lib.platforms.unix;
