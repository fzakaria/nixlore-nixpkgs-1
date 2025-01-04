From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wxSVG: move to pkgs/by-name
Date: Sat, 04 Jan 2025 18:39:26 +0000
Message-ID: <370933.patch.d07d56d514a2@nixpkgs.nixlore.dev>
In-Reply-To: <370933@nixpkgs.nixlore.dev>
References: <370933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370933/commits/d07d56d514a2a7fbf000378d697594cd1b2ab5fa
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxSVG/package.nix            | 60 ++++++++++++++++++++
 pkgs/development/libraries/wxSVG/default.nix | 60 --------------------
 pkgs/top-level/all-packages.nix              |  4 --
 3 files changed, 60 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/wx/wxSVG/package.nix
 delete mode 100644 pkgs/development/libraries/wxSVG/default.nix

diff --git a/pkgs/by-name/wx/wxSVG/package.nix b/pkgs/by-name/wx/wxSVG/package.nix
new file mode 100644
index 000000000000..5bb4c86f434c
--- /dev/null
+++ b/pkgs/by-name/wx/wxSVG/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cairo,
+  expat,
+  ffmpeg,
+  libexif,
+  pango,
+  pkg-config,
+  wxGTK32,
+  darwin,
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks) Cocoa;
+in
+stdenv.mkDerivation rec {
+  pname = "wxSVG";
+  version = "1.5.25";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/wxsvg/wxsvg/${version}/wxsvg-${version}.tar.bz2";
+    hash = "sha256-W/asaDG1S9Ga70jN6PoFctu2PzCu6dUyP2vms/MmU0s=";
+  };
+
+  postPatch = ''
+    # Apply upstream patch for gcc-13 support:
+    #   https://sourceforge.net/p/wxsvg/git/ci/7b17fe365fb522618fb3520d7c5c1109b138358f/
+    sed -i src/cairo/SVGCanvasCairo.cpp -e '1i #include <cstdint>'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    cairo
+    expat
+    ffmpeg
+    libexif
+    pango
+    wxGTK32
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin Cocoa;
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "https://wxsvg.sourceforge.net/";
+    description = "SVG manipulation library built with wxWidgets";
+    mainProgram = "svgview";
+    longDescription = ''
+      wxSVG is C++ library to create, manipulate and render Scalable Vector
+      Graphics (SVG) files with the wxWidgets toolkit.
+    '';
+    license = licenses.gpl2Plus;
+    maintainers = [ ];
+    inherit (wxGTK32.meta) platforms;
+  };
+}
diff --git a/pkgs/development/libraries/wxSVG/default.nix b/pkgs/development/libraries/wxSVG/default.nix
deleted file mode 100644
index 6cccca05c793..000000000000
--- a/pkgs/development/libraries/wxSVG/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cairo,
-  expat,
-  ffmpeg,
-  libexif,
-  pango,
-  pkg-config,
-  wxGTK,
-  darwin,
-}:
-
-let
-  inherit (darwin.apple_sdk.frameworks) Cocoa;
-in
-stdenv.mkDerivation rec {
-  pname = "wxSVG";
-  version = "1.5.25";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/wxsvg/wxsvg/${version}/wxsvg-${version}.tar.bz2";
-    hash = "sha256-W/asaDG1S9Ga70jN6PoFctu2PzCu6dUyP2vms/MmU0s=";
-  };
-
-  postPatch = ''
-    # Apply upstream patch for gcc-13 support:
-    #   https://sourceforge.net/p/wxsvg/git/ci/7b17fe365fb522618fb3520d7c5c1109b138358f/
-    sed -i src/cairo/SVGCanvasCairo.cpp -e '1i #include <cstdint>'
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    cairo
-    expat
-    ffmpeg
-    libexif
-    pango
-    wxGTK
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin Cocoa;
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "https://wxsvg.sourceforge.net/";
-    description = "SVG manipulation library built with wxWidgets";
-    mainProgram = "svgview";
-    longDescription = ''
-      wxSVG is C++ library to create, manipulate and render Scalable Vector
-      Graphics (SVG) files with the wxWidgets toolkit.
-    '';
-    license = licenses.gpl2Plus;
-    maintainers = [ ];
-    inherit (wxGTK.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2adaaccdbd2..610d24071f16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10915,10 +10915,6 @@ with pkgs;
   inherit (libsForQt5.callPackage ../development/libraries/wt { })
     wt4;
 
-  wxSVG = callPackage ../development/libraries/wxSVG {
-    wxGTK = wxGTK32;
-  };
-
   inherit (callPackages ../development/libraries/xapian { })
     xapian_1_4;
   xapian = xapian_1_4;
