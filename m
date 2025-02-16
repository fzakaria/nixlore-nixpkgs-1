From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flatpak: fix static
Date: Sun, 16 Feb 2025 17:34:34 +0000
Message-ID: <382627.patch.750c376688ff@nixpkgs.nixlore.dev>
In-Reply-To: <382627@nixpkgs.nixlore.dev>
References: <382627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382627/commits/750c376688ff0060e8c5daf2d577f7c8eeb4c44b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak/package.nix | 150 +++++++++++++++++-----------
 1 file changed, 91 insertions(+), 59 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 61f16695711d..42620c2c4b7d 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -5,6 +5,7 @@
   appstream,
   bison,
   bubblewrap,
+  buildPackages,
   bzip2,
   coreutils,
   curl,
@@ -13,6 +14,7 @@
   docbook-xsl-nons,
   docbook_xml_dtd_45,
   fetchurl,
+  fetchpatch,
   fuse3,
   gdk-pixbuf,
   gettext,
@@ -58,11 +60,23 @@
   xorg,
   zstd,
   withAutoSideloading ? false,
+  withDconf ? lib.meta.availableOn stdenv.hostPlatform dconf,
   withDocbookDocs ? true,
-  withGtkDoc ? withDocbookDocs && stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  withGlibNetworking ? lib.meta.availableOn stdenv.hostPlatform glib-networking,
+  withGtkDoc ?
+    withDocbookDocs
+    && stdenv.buildPlatform.canExecute stdenv.hostPlatform
+    # https://github.com/mesonbuild/meson/pull/14257
+    && !stdenv.hostPlatform.isStatic,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  withMalcontent ? lib.meta.availableOn stdenv.hostPlatform malcontent,
   withMan ? withDocbookDocs,
+  withP11Kit ? lib.meta.availableOn stdenv.hostPlatform p11-kit,
+  withPolkit ? lib.meta.availableOn stdenv.hostPlatform polkit,
   withSELinuxModule ? false,
-  withSystemd ? true,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -89,43 +103,53 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ywrFZa3LYhJ8bRHtUO5wRNaoNvppw1Sy9LZAoiv6Syo=";
   };
 
-  patches = [
-    # Hardcode paths used by tests and change test runtime generation to use files from Nix store.
-    # https://github.com/flatpak/flatpak/issues/1460
-    (replaceVars ./fix-test-paths.patch {
-      inherit
-        coreutils
-        gettext
-        gtk3
-        socat
-        ;
-      dfu = desktop-file-utils;
-      hicolorIconTheme = hicolor-icon-theme;
-      smi = shared-mime-info;
-    })
-
-    # Hardcode paths used by Flatpak itself.
-    (replaceVars ./fix-paths.patch {
-      p11kit = lib.getExe p11-kit;
-    })
+  patches =
+    [
+      # Use flatpak from PATH to avoid references to `/nix/store` in `/desktop` files.
+      # Applications containing `DBusActivatable` entries should be able to find the flatpak binary.
+      # https://github.com/NixOS/nixpkgs/issues/138956
+      ./binary-path.patch
 
-    # Use flatpak from PATH to avoid references to `/nix/store` in `/desktop` files.
-    # Applications containing `DBusActivatable` entries should be able to find the flatpak binary.
-    # https://github.com/NixOS/nixpkgs/issues/138956
-    ./binary-path.patch
+      # Try mounting fonts and icons from NixOS locations if FHS locations don't exist.
+      # https://github.com/NixOS/nixpkgs/issues/119433
+      ./fix-fonts-icons.patch
 
-    # Try mounting fonts and icons from NixOS locations if FHS locations don't exist.
-    # https://github.com/NixOS/nixpkgs/issues/119433
-    ./fix-fonts-icons.patch
+      # Nix environment hacks should not leak into the apps.
+      # https://github.com/NixOS/nixpkgs/issues/53441
+      ./unset-env-vars.patch
 
-    # Nix environment hacks should not leak into the apps.
-    # https://github.com/NixOS/nixpkgs/issues/53441
-    ./unset-env-vars.patch
+      # The icon validator needs to access the gdk-pixbuf loaders in the Nix store
+      # and cannot bind FHS paths since those are not available on NixOS.
+      finalAttrs.passthru.icon-validator-patch
 
-    # The icon validator needs to access the gdk-pixbuf loaders in the Nix store
-    # and cannot bind FHS paths since those are not available on NixOS.
-    finalAttrs.passthru.icon-validator-patch
-  ];
+      (fetchpatch {
+        name = "static.patch";
+        url = "https://github.com/flatpak/flatpak/commit/114c22e814fc28243585915321b8e943471c377f.patch";
+        hash = "sha256-3JLzG74myBTssXQau0Ei5rpthy93Va7xb2MHRnJ3kaI=";
+      })
+    ]
+    ++ lib.optionals finalAttrs.doCheck [
+      # Hardcode paths used by tests and change test runtime generation to use files from Nix store.
+      # https://github.com/flatpak/flatpak/issues/1460
+      (replaceVars ./fix-test-paths.patch {
+        inherit
+          coreutils
+          gettext
+          gtk3
+          socat
+          ;
+        dfu = desktop-file-utils;
+        hicolorIconTheme = hicolor-icon-theme;
+        smi = shared-mime-info;
+      })
+    ]
+    ++ lib.optionals withP11Kit [
+      # Hardcode p11-kit path used by Flatpak itself.
+      # If disabled, will have to be on PATH.
+      (replaceVars ./fix-paths.patch {
+        p11kit = lib.getExe p11-kit;
+      })
+    ];
 
   # Fixup shebangs in some scripts
   #
@@ -146,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       (python3.pythonOnBuildForHost.withPackages (p: [ p.pyparsing ]))
       bison
-      gobject-introspection
+      glib
       meson
       ninja
       pkg-config
@@ -155,6 +179,7 @@ stdenv.mkDerivation (finalAttrs: {
       wrapGAppsNoGuiHook
     ]
     ++ lib.optional withGtkDoc gtk-doc
+    ++ lib.optional withIntrospection gobject-introspection
     ++ lib.optional withMan libxslt
     ++ lib.optional withSELinuxModule bzip2
     ++ lib.optionals withDocbookDocs [
@@ -163,29 +188,31 @@ stdenv.mkDerivation (finalAttrs: {
       xmlto
     ];
 
-  buildInputs = [
-    appstream
-    curl
-    dconf
-    fuse3
-    gdk-pixbuf
-    glib-networking
-    gpgme
-    gsettings-desktop-schemas
-    json-glib
-    libarchive
-    libcap
-    librsvg # for flatpak-validate-icon
-    libseccomp
-    libxml2
-    malcontent
-    polkit
-    python3
-    wayland
-    wayland-protocols
-    xorg.libXau
-    zstd
-  ] ++ lib.optional withSystemd systemd;
+  buildInputs =
+    [
+      appstream
+      curl
+      fuse3
+      gdk-pixbuf
+      gpgme
+      gsettings-desktop-schemas
+      json-glib
+      libarchive
+      libcap
+      librsvg # for flatpak-validate-icon
+      libseccomp
+      libxml2
+      python3
+      wayland
+      wayland-protocols
+      xorg.libXau
+      zstd
+    ]
+    ++ lib.optional withDconf dconf
+    ++ lib.optional withGlibNetworking glib-networking
+    ++ lib.optional withMalcontent malcontent
+    ++ lib.optional withPolkit polkit
+    ++ lib.optional withSystemd systemd;
 
   # Required by flatpak.pc
   propagatedBuildInputs = [
@@ -197,10 +224,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "auto_sideloading" withAutoSideloading)
     (lib.mesonBool "installed_tests" finalAttrs.finalPackage.doCheck)
     (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
+    (lib.mesonEnable "dconf" withDconf)
     (lib.mesonEnable "docbook_docs" withDocbookDocs)
+    (lib.mesonEnable "gir" withIntrospection)
     (lib.mesonEnable "gtkdoc" withGtkDoc)
+    (lib.mesonEnable "malcontent" withMalcontent)
     (lib.mesonEnable "man" withMan)
     (lib.mesonEnable "selinux_module" withSELinuxModule)
+    (lib.mesonEnable "system_helper" withPolkit)
+    (lib.mesonEnable "systemd" withSystemd)
     (lib.mesonOption "dbus_config_dir" (placeholder "out" + "/share/dbus-1/system.d"))
     (lib.mesonOption "profile_dir" (placeholder "out" + "/etc/profile.d"))
     (lib.mesonOption "system_bubblewrap" (lib.getExe bubblewrap))
