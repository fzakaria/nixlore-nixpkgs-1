From: "Nydragon" <contact@ccnlc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lollypop: move to by-name
Date: Wed, 17 Jul 2024 18:16:18 +0000
Message-ID: <327988.patch.dab6632ebedb@nixpkgs.nixlore.dev>
In-Reply-To: <327988@nixpkgs.nixlore.dev>
References: <327988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327988/commits/dab6632ebedb8fd38fdf97ccaa3e79142f44867a
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/lollypop/default.nix | 120 -------------------
 pkgs/by-name/lo/lollypop/package.nix         | 120 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 -
 3 files changed, 120 insertions(+), 122 deletions(-)
 delete mode 100644 pkgs/applications/audio/lollypop/default.nix
 create mode 100644 pkgs/by-name/lo/lollypop/package.nix

diff --git a/pkgs/applications/audio/lollypop/default.nix b/pkgs/applications/audio/lollypop/default.nix
deleted file mode 100644
index 9a07d38e6bf2..000000000000
--- a/pkgs/applications/audio/lollypop/default.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  nix-update-script,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  gtk3,
-  gst_all_1,
-  libhandy,
-  libsecret,
-  libsoup_3,
-  appstream-glib,
-  desktop-file-utils,
-  totem-pl-parser,
-  gobject-introspection,
-  glib-networking,
-  gdk-pixbuf,
-  glib,
-  pango,
-  kid3,
-  wrapGAppsHook3,
-  lastFMSupport ? true,
-  youtubeSupport ? true,
-  kid3Support ? true,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "lollypop";
-  version = "1.4.40";
-
-  format = "other";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "World";
-    repo = pname;
-    rev = version;
-    fetchSubmodules = true;
-    hash = "sha256-hdReviNgcigXuNqJns6aPW+kixlpmRXtqrLlm/LGHBo=";
-  };
-
-  nativeBuildInputs = [
-    appstream-glib
-    desktop-file-utils
-    gobject-introspection
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs =
-    (with gst_all_1; [
-      gst-libav
-      gst-plugins-bad
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-ugly
-      gstreamer
-
-    ])
-    ++ [
-      gdk-pixbuf
-      glib
-      glib-networking
-      gtk3
-      libhandy
-      libsoup_3
-      pango
-      totem-pl-parser
-    ]
-    ++ lib.optional lastFMSupport libsecret;
-
-  propagatedBuildInputs =
-    (with python3.pkgs; [
-      beautifulsoup4
-      pillow
-      pycairo
-      pygobject3
-    ])
-    ++ lib.optional lastFMSupport python3.pkgs.pylast
-    ++ lib.optional youtubeSupport python3.pkgs.yt-dlp
-    ++ lib.optional kid3Support kid3;
-
-  postPatch = ''
-    chmod +x meson_post_install.py
-    patchShebangs meson_post_install.py
-  '';
-
-  postFixup = ''
-    wrapPythonProgramsIn $out/libexec "$out $propagatedBuildInputs"
-  '';
-
-  strictDeps = false;
-
-  # Produce only one wrapper using wrap-python passing
-  # gappsWrapperArgs to wrap-python additional wrapper
-  # argument
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    changelog = "https://gitlab.gnome.org/World/lollypop/tags/${version}";
-    description = "Modern music player for GNOME";
-    homepage = "https://gitlab.gnome.org/World/lollypop";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ lovesegfault ];
-    platforms = lib.platforms.linux;
-    mainProgram = "lollypop";
-  };
-}
diff --git a/pkgs/by-name/lo/lollypop/package.nix b/pkgs/by-name/lo/lollypop/package.nix
new file mode 100644
index 000000000000..9a07d38e6bf2
--- /dev/null
+++ b/pkgs/by-name/lo/lollypop/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  fetchFromGitLab,
+  nix-update-script,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  gtk3,
+  gst_all_1,
+  libhandy,
+  libsecret,
+  libsoup_3,
+  appstream-glib,
+  desktop-file-utils,
+  totem-pl-parser,
+  gobject-introspection,
+  glib-networking,
+  gdk-pixbuf,
+  glib,
+  pango,
+  kid3,
+  wrapGAppsHook3,
+  lastFMSupport ? true,
+  youtubeSupport ? true,
+  kid3Support ? true,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "lollypop";
+  version = "1.4.40";
+
+  format = "other";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "World";
+    repo = pname;
+    rev = version;
+    fetchSubmodules = true;
+    hash = "sha256-hdReviNgcigXuNqJns6aPW+kixlpmRXtqrLlm/LGHBo=";
+  };
+
+  nativeBuildInputs = [
+    appstream-glib
+    desktop-file-utils
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs =
+    (with gst_all_1; [
+      gst-libav
+      gst-plugins-bad
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-ugly
+      gstreamer
+
+    ])
+    ++ [
+      gdk-pixbuf
+      glib
+      glib-networking
+      gtk3
+      libhandy
+      libsoup_3
+      pango
+      totem-pl-parser
+    ]
+    ++ lib.optional lastFMSupport libsecret;
+
+  propagatedBuildInputs =
+    (with python3.pkgs; [
+      beautifulsoup4
+      pillow
+      pycairo
+      pygobject3
+    ])
+    ++ lib.optional lastFMSupport python3.pkgs.pylast
+    ++ lib.optional youtubeSupport python3.pkgs.yt-dlp
+    ++ lib.optional kid3Support kid3;
+
+  postPatch = ''
+    chmod +x meson_post_install.py
+    patchShebangs meson_post_install.py
+  '';
+
+  postFixup = ''
+    wrapPythonProgramsIn $out/libexec "$out $propagatedBuildInputs"
+  '';
+
+  strictDeps = false;
+
+  # Produce only one wrapper using wrap-python passing
+  # gappsWrapperArgs to wrap-python additional wrapper
+  # argument
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    changelog = "https://gitlab.gnome.org/World/lollypop/tags/${version}";
+    description = "Modern music player for GNOME";
+    homepage = "https://gitlab.gnome.org/World/lollypop";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ lovesegfault ];
+    platforms = lib.platforms.linux;
+    mainProgram = "lollypop";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4255edf3c912..254487ce397e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30916,8 +30916,6 @@ with pkgs;
 
   deadd-notification-center = haskell.lib.compose.justStaticExecutables (haskellPackages.callPackage ../applications/misc/deadd-notification-center { });
 
-  lollypop = callPackage ../applications/audio/lollypop { };
-
   losslessaudiochecker = callPackage ../applications/audio/losslessaudiochecker { };
 
   m32edit = callPackage ../applications/audio/midas/m32edit.nix { };
