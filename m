From: "Benedikt Broich" <b.broich@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] webfontkitgenerator: move to by-name
Date: Tue, 08 Oct 2024 10:11:07 +0000
Message-ID: <347265.patch.648570884aac@nixpkgs.nixlore.dev>
In-Reply-To: <347265@nixpkgs.nixlore.dev>
References: <347265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347265/commits/648570884aac32825414d797c73743eaf047f1b1
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/webfontkitgenerator/default.nix      | 71 -------------------
 .../we/webfontkitgenerator/package.nix        | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 71 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/misc/webfontkitgenerator/default.nix
 create mode 100644 pkgs/by-name/we/webfontkitgenerator/package.nix

diff --git a/pkgs/applications/misc/webfontkitgenerator/default.nix b/pkgs/applications/misc/webfontkitgenerator/default.nix
deleted file mode 100644
index 22f2e5e77b84..000000000000
--- a/pkgs/applications/misc/webfontkitgenerator/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{ appstream-glib
-, blueprint-compiler
-, desktop-file-utils
-, fetchFromGitHub
-, gettext
-, glib-networking
-, gobject-introspection
-, gtk4
-, gtksourceview5
-, lib
-, libadwaita
-, libsoup_3
-, meson
-, ninja
-, pkg-config
-, python3
-, python3Packages
-, stdenv
-, wrapGAppsHook4
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "webfont-kit-generator";
-  version = "1.2.0";
-
-  src = fetchFromGitHub {
-    owner = "rafaelmardojai";
-    repo = "webfont-kit-generator";
-    rev = finalAttrs.version;
-    hash = "sha256-ZfyF1Didce88/HaLeMNTw0nGzj3EZnC7V9OzsN21L40=";
-  };
-
-  nativeBuildInputs = [
-    appstream-glib
-    blueprint-compiler
-    desktop-file-utils
-    gettext
-    gobject-introspection
-    gtk4 # For gtk4-update-icon-cache
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    glib-networking
-    gtk4
-    gtksourceview5
-    libadwaita
-    libsoup_3
-    (python3.withPackages (ps: with ps; [
-      brotli
-      fonttools
-      pygobject3
-    ]))
-  ];
-
-  propagatedBuildInputs = [
-    python3Packages.pygobject3
-    python3Packages.brotli
-  ];
-
-  meta = with lib; {
-    description = "Webfont Kit Generator is a simple utility that allows you to generate woff, woff2 and the necessary CSS boilerplate from non-web font formats (otf & ttf)";
-    mainProgram = "webfontkitgenerator";
-    homepage = "https://apps.gnome.org/app/com.rafaelmardojai.WebfontKitGenerator";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ benediktbroich ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/we/webfontkitgenerator/package.nix b/pkgs/by-name/we/webfontkitgenerator/package.nix
new file mode 100644
index 000000000000..22f2e5e77b84
--- /dev/null
+++ b/pkgs/by-name/we/webfontkitgenerator/package.nix
@@ -0,0 +1,71 @@
+{ appstream-glib
+, blueprint-compiler
+, desktop-file-utils
+, fetchFromGitHub
+, gettext
+, glib-networking
+, gobject-introspection
+, gtk4
+, gtksourceview5
+, lib
+, libadwaita
+, libsoup_3
+, meson
+, ninja
+, pkg-config
+, python3
+, python3Packages
+, stdenv
+, wrapGAppsHook4
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "webfont-kit-generator";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "rafaelmardojai";
+    repo = "webfont-kit-generator";
+    rev = finalAttrs.version;
+    hash = "sha256-ZfyF1Didce88/HaLeMNTw0nGzj3EZnC7V9OzsN21L40=";
+  };
+
+  nativeBuildInputs = [
+    appstream-glib
+    blueprint-compiler
+    desktop-file-utils
+    gettext
+    gobject-introspection
+    gtk4 # For gtk4-update-icon-cache
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib-networking
+    gtk4
+    gtksourceview5
+    libadwaita
+    libsoup_3
+    (python3.withPackages (ps: with ps; [
+      brotli
+      fonttools
+      pygobject3
+    ]))
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.pygobject3
+    python3Packages.brotli
+  ];
+
+  meta = with lib; {
+    description = "Webfont Kit Generator is a simple utility that allows you to generate woff, woff2 and the necessary CSS boilerplate from non-web font formats (otf & ttf)";
+    mainProgram = "webfontkitgenerator";
+    homepage = "https://apps.gnome.org/app/com.rafaelmardojai.WebfontKitGenerator";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ benediktbroich ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e33d4cbbb665..95f69cb4353a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2498,8 +2498,6 @@ with pkgs;
 
   cen64 = callPackage ../applications/emulators/cen64 { };
 
-  webfontkitgenerator = callPackage ../applications/misc/webfontkitgenerator { };
-
   collapseos-cvm = callPackage ../applications/emulators/collapseos-cvm { };
 
   coltrane = callPackage ../applications/misc/coltrane { };
