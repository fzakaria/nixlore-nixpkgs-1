From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] megapixels: migrate to by-name
Date: Mon, 12 Feb 2024 13:31:27 +0000
Message-ID: <288292.patch.5c8b72fd75ef@nixpkgs.nixlore.dev>
In-Reply-To: <288292@nixpkgs.nixlore.dev>
References: <288292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288292/commits/5c8b72fd75ef6db82de00a1f6e53c84ba8ab9271
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/megapixels/default.nix           | 75 -------------------
 pkgs/by-name/me/megapixels/package.nix        | 75 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 75 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/applications/graphics/megapixels/default.nix
 create mode 100644 pkgs/by-name/me/megapixels/package.nix

diff --git a/pkgs/applications/graphics/megapixels/default.nix b/pkgs/applications/graphics/megapixels/default.nix
deleted file mode 100644
index 94061dbda8b5..000000000000
--- a/pkgs/applications/graphics/megapixels/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitLab
-, glib
-, meson
-, ninja
-, pkg-config
-, wrapGAppsHook4
-, feedbackd
-, gtk4
-, libepoxy
-, xorg
-, zbar
-, tiffSupport ? true
-, libraw
-, jpgSupport ? true
-, graphicsmagick
-, exiftool
-}:
-
-assert jpgSupport -> tiffSupport;
-
-let
-  inherit (lib) makeBinPath optional optionals optionalString;
-  runtimePath = makeBinPath (
-    optional tiffSupport libraw
-    ++ optionals jpgSupport [ graphicsmagick exiftool ]
-  );
-in
-stdenv.mkDerivation rec {
-  pname = "megapixels";
-  version = "1.7.0";
-
-  src = fetchFromGitLab {
-    owner = "postmarketOS";
-    repo = "megapixels";
-    rev = version;
-    hash = "sha256-ejTCYZMDkqz8P3vroq8XAl+pUGgcS56cm3tzOTE3rfc=";
-  };
-
-  nativeBuildInputs = [
-    glib
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    feedbackd
-    gtk4
-    libepoxy
-    xorg.libXrandr
-    zbar
-  ];
-
-  postInstall = ''
-    glib-compile-schemas $out/share/glib-2.0/schemas
-  '';
-
-  preFixup = optionalString (tiffSupport || jpgSupport) ''
-    gappsWrapperArgs+=(
-      --prefix PATH : ${lib.escapeShellArg runtimePath}
-    )
-  '';
-
-  meta = with lib; {
-    description = "GTK4 camera application that knows how to deal with the media request api";
-    homepage = "https://gitlab.com/postmarketOS/megapixels";
-    changelog = "https://gitlab.com/postmarketOS/megapixels/-/tags/${version}";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ dotlambda Luflosi ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/me/megapixels/package.nix b/pkgs/by-name/me/megapixels/package.nix
new file mode 100644
index 000000000000..94061dbda8b5
--- /dev/null
+++ b/pkgs/by-name/me/megapixels/package.nix
@@ -0,0 +1,75 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, glib
+, meson
+, ninja
+, pkg-config
+, wrapGAppsHook4
+, feedbackd
+, gtk4
+, libepoxy
+, xorg
+, zbar
+, tiffSupport ? true
+, libraw
+, jpgSupport ? true
+, graphicsmagick
+, exiftool
+}:
+
+assert jpgSupport -> tiffSupport;
+
+let
+  inherit (lib) makeBinPath optional optionals optionalString;
+  runtimePath = makeBinPath (
+    optional tiffSupport libraw
+    ++ optionals jpgSupport [ graphicsmagick exiftool ]
+  );
+in
+stdenv.mkDerivation rec {
+  pname = "megapixels";
+  version = "1.7.0";
+
+  src = fetchFromGitLab {
+    owner = "postmarketOS";
+    repo = "megapixels";
+    rev = version;
+    hash = "sha256-ejTCYZMDkqz8P3vroq8XAl+pUGgcS56cm3tzOTE3rfc=";
+  };
+
+  nativeBuildInputs = [
+    glib
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    feedbackd
+    gtk4
+    libepoxy
+    xorg.libXrandr
+    zbar
+  ];
+
+  postInstall = ''
+    glib-compile-schemas $out/share/glib-2.0/schemas
+  '';
+
+  preFixup = optionalString (tiffSupport || jpgSupport) ''
+    gappsWrapperArgs+=(
+      --prefix PATH : ${lib.escapeShellArg runtimePath}
+    )
+  '';
+
+  meta = with lib; {
+    description = "GTK4 camera application that knows how to deal with the media request api";
+    homepage = "https://gitlab.com/postmarketOS/megapixels";
+    changelog = "https://gitlab.com/postmarketOS/megapixels/-/tags/${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ dotlambda Luflosi ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec9b96b86674..d12236559a93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33404,8 +33404,6 @@ with pkgs;
 
   mediathekview = callPackage ../applications/video/mediathekview { jre = temurin-bin-20; };
 
-  megapixels = callPackage ../applications/graphics/megapixels { };
-
   meteo = callPackage ../applications/networking/weather/meteo { };
 
   meld = callPackage ../applications/version-management/meld { };
