From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 1.57.0 -> 1.58.0; add webp support; move to by-name
Date: Wed, 23 Oct 2024 00:16:42 +0000
Message-ID: <350584.patch.a05b26dd032b@nixpkgs.nixlore.dev>
In-Reply-To: <350584@nixpkgs.nixlore.dev>
References: <350584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350584/commits/a05b26dd032bb73f0cd2d632da30105a54c780ef
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/komikku/default.nix |  98 ---------------
 pkgs/by-name/ko/komikku/package.nix           | 118 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 118 insertions(+), 100 deletions(-)
 delete mode 100644 pkgs/applications/graphics/komikku/default.nix
 create mode 100644 pkgs/by-name/ko/komikku/package.nix

diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
deleted file mode 100644
index 53fa2a64350a..000000000000
--- a/pkgs/applications/graphics/komikku/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{ lib
-, fetchFromGitea
-, desktop-file-utils
-, gettext
-, glib
-, gobject-introspection
-, blueprint-compiler
-, gtk4
-, libadwaita
-, libnotify
-, webkitgtk_6_0
-, meson
-, ninja
-, pkg-config
-, python3
-, wrapGAppsHook4
-, nix-update-script
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "komikku";
-  version = "1.57.0";
-
-  format = "other";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "valos";
-    repo = "Komikku";
-    rev = "v${version}";
-    hash = "sha256-b2XoywPnrYnuehR6xHH8BvhbMZFB1AeBN0khFfaLGn0=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-    gettext
-    glib # for glib-compile-resources
-    desktop-file-utils
-    gobject-introspection
-    blueprint-compiler
-  ];
-
-  buildInputs = [
-    glib
-    gtk4
-    libadwaita
-    libnotify
-    webkitgtk_6_0
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    beautifulsoup4
-    brotli
-    colorthief
-    dateparser
-    emoji
-    keyring
-    lxml
-    natsort
-    piexif
-    pillow
-    pillow-heif
-    curl-cffi
-    pygobject3
-    python-magic
-    rarfile
-    requests
-    unidecode
-  ];
-
-  # Tests require network
-  doCheck = false;
-
-  # Prevent double wrapping.
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=(
-      "''${gappsWrapperArgs[@]}"
-    )
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Manga reader for GNOME";
-    mainProgram = "komikku";
-    homepage = "https://apps.gnome.org/Komikku/";
-    license = licenses.gpl3Plus;
-    changelog = "https://codeberg.org/valos/Komikku/releases/tag/v${version}";
-    maintainers = with maintainers; [ chuangzhu infinitivewitch ];
-  };
-}
diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
new file mode 100644
index 000000000000..ab59d052d4c7
--- /dev/null
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  fetchFromGitea,
+  desktop-file-utils,
+  gettext,
+  glib,
+  gobject-introspection,
+  blueprint-compiler,
+  gtk4,
+  libadwaita,
+  libnotify,
+  webkitgtk_6_0,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  wrapGAppsHook4,
+  librsvg,
+  gnome,
+  webp-pixbuf-loader,
+  nix-update-script,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "komikku";
+  version = "1.58.0";
+
+  format = "other";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "valos";
+    repo = "Komikku";
+    rev = "v${version}";
+    hash = "sha256-21ZtzWjyUC+/iPv+R1DUzCHITR8GVhN+6iepcTIRy0Y=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    gettext
+    glib # for glib-compile-resources
+    desktop-file-utils
+    gobject-introspection
+    blueprint-compiler
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    libnotify
+    webkitgtk_6_0
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    beautifulsoup4
+    brotli
+    colorthief
+    dateparser
+    emoji
+    keyring
+    lxml
+    natsort
+    piexif
+    pillow
+    pillow-heif
+    curl-cffi
+    pygobject3
+    python-magic
+    rarfile
+    requests
+    unidecode
+  ];
+
+  # Tests require network
+  doCheck = false;
+
+  # Pull in WebP support for manga pics of some servers.
+  # In postInstall to run before gappsWrapperArgsHook.
+  postInstall = ''
+    export GDK_PIXBUF_MODULE_FILE="${
+      gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+        extraLoaders = [
+          librsvg
+          webp-pixbuf-loader
+        ];
+      }
+    }"
+  '';
+
+  # Prevent double wrapping.
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+    )
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Manga reader for GNOME";
+    mainProgram = "komikku";
+    homepage = "https://apps.gnome.org/Komikku/";
+    license = lib.licenses.gpl3Plus;
+    changelog = "https://codeberg.org/valos/Komikku/releases/tag/v${version}";
+    maintainers = with lib.maintainers; [
+      chuangzhu
+      infinitivewitch
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e23aed3be66..260385dbcd82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28987,8 +28987,6 @@ with pkgs;
 
   kerbrute = callPackage ../tools/security/kerbrute { };
 
-  komikku = callPackage ../applications/graphics/komikku { };
-
   kvmtool = callPackage ../applications/virtualization/kvmtool { };
 
   exrtools = callPackage ../applications/graphics/exrtools { };
