From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clapper: add clapper-enhancers
Date: Sat, 12 Apr 2025 22:20:56 +0000
Message-ID: <398226.patch.81ed162c70e0@nixpkgs.nixlore.dev>
In-Reply-To: <398226@nixpkgs.nixlore.dev>
References: <398226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398226/commits/81ed162c70e037a9d0029d74f8a06e573ad46dba
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clapper/package.nix | 165 ++++++++++++++++++----------
 1 file changed, 109 insertions(+), 56 deletions(-)

diff --git a/pkgs/by-name/cl/clapper/package.nix b/pkgs/by-name/cl/clapper/package.nix
index b1219422261a..34fa0d766334 100644
--- a/pkgs/by-name/cl/clapper/package.nix
+++ b/pkgs/by-name/cl/clapper/package.nix
@@ -18,71 +18,124 @@
   vala,
   cmake,
   libmicrodns,
-  gtuber,
   glib-networking,
   libpeas2,
+  json-glib,
+  glib,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "clapper";
-  version = "0.8.0";
+let
+  clapper = stdenv.mkDerivation (finalAttrs: {
+    pname = "clapper";
+    version = "0.8.0";
 
-  src = fetchFromGitHub {
-    owner = "Rafostar";
-    repo = "clapper";
-    tag = finalAttrs.version;
-    hash = "sha256-Yb2fWsdd8jhxkGWKanLn7CAuF4MjyQ27XTrO8ja3hfs=";
-  };
+    src = fetchFromGitHub {
+      owner = "Rafostar";
+      repo = "clapper";
+      tag = finalAttrs.version;
+      hash = "sha256-Yb2fWsdd8jhxkGWKanLn7CAuF4MjyQ27XTrO8ja3hfs=";
+    };
 
-  nativeBuildInputs = [
-    gobject-introspection
-    meson
-    cmake
-    ninja
-    makeWrapper
-    pkg-config
-    wrapGAppsHook4 # for gsettings
-    desktop-file-utils # for update-desktop-database
-    shared-mime-info # for update-mime-database
-    vala
-  ];
+    nativeBuildInputs = [
+      gobject-introspection
+      meson
+      cmake
+      ninja
+      makeWrapper
+      pkg-config
+      wrapGAppsHook4 # for gsettings
+      desktop-file-utils # for update-desktop-database
+      shared-mime-info # for update-mime-database
+      vala
+    ];
 
-  buildInputs = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gtuber
-    glib-networking # for TLS support
-    gtk4
-    libGL
-    libadwaita
-    libsoup_3
-    libmicrodns
-    libpeas2
-  ];
+    buildInputs = [
+      gst_all_1.gstreamer
+      gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-good
+      gst_all_1.gst-plugins-bad
+      gst_all_1.gst-plugins-ugly
+      glib-networking # for TLS support
+      gtk4
+      libGL
+      libadwaita
+      libsoup_3
+      libmicrodns
+      libpeas2
+    ];
 
-  postPatch = ''
-    patchShebangs --build build-aux/meson/postinstall.py
-  '';
+    postPatch = ''
+      patchShebangs --build build-aux/meson/postinstall.py
+    '';
+
+    # The package uses "clappersink" provided by itself
+    preFixup = ''
+      gappsWrapperArgs+=(
+        --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : $out/lib/gstreamer-1.0
+      )
+    '';
+
+    meta = {
+      description = "GNOME media player built using GTK4 toolkit and powered by GStreamer with OpenGL rendering";
+      longDescription = ''
+        Clapper is a GNOME media player built using the GTK4 toolkit.
+        The media player is using GStreamer as a media backend.
+      '';
+      homepage = "https://github.com/Rafostar/clapper";
+      license = lib.licenses.gpl3Plus;
+      maintainers = with lib.maintainers; [ aleksana ];
+      platforms = lib.platforms.linux;
+    };
+  });
+
+  clapper-enhancers = stdenv.mkDerivation (finalAttrs: {
+    pname = "clapper-enhancers";
+    version = "0.8.2";
+
+    src = fetchFromGitHub {
+      owner = "Rafostar";
+      repo = "clapper-enhancers";
+      tag = finalAttrs.version;
+      hash = "sha256-CUfTz+YvliJXiv/nsdrpDVFSblqoSW7js8vAtJ9u5vM=";
+    };
+
+    nativeBuildInputs = [
+      meson
+      cmake
+      ninja
+      pkg-config
+      gobject-introspection
+    ];
+
+    buildInputs = [
+      libpeas2
+      json-glib
+      gst_all_1.gstreamer
+      gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-good
+      gst_all_1.gst-plugins-bad
+      gst_all_1.gst-plugins-ugly
+      libsoup_3
+      glib
+      clapper
+    ];
 
-  # The package uses "clappersink" provided by itself
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : $out/lib/gstreamer-1.0
-    )
-  '';
+    mesonFlags = [ "-Denhancersdir=${placeholder "out"}/lib/clapper-enhancers/plugins" ];
 
-  meta = {
-    description = "GNOME media player built using GTK4 toolkit and powered by GStreamer with OpenGL rendering";
-    longDescription = ''
-      Clapper is a GNOME media player built using the GTK4 toolkit.
-      The media player is using GStreamer as a media backend.
+    meta = {
+      description = "Plugins enhancing Clapper library capabilities";
+      homepage = "https://github.com/Rafostar/clapper-enhancers";
+      license = lib.licenses.lgpl21Only;
+      platforms = lib.platforms.linux;
+    };
+  });
+in
+clapper.overrideAttrs (oldAttrs: {
+  preFixup =
+    oldAttrs.preFixup
+    + ''
+      gappsWrapperArgs+=(
+        --set-default CLAPPER_ENHANCERS_PATH "${clapper-enhancers}/lib/clapper-enhancers/plugins"
+      )
     '';
-    homepage = "https://github.com/Rafostar/clapper";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ aleksana ];
-    platforms = lib.platforms.linux;
-  };
 })
