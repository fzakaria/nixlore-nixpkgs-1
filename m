From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nautilus: Expect extensions passed through wrapper
Date: Thu, 13 Jun 2024 09:58:33 +0000
Message-ID: <319535.patch.b896cba908d4@nixpkgs.nixlore.dev>
In-Reply-To: <319535@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535/commits/b896cba908d42ff847a739926dcf9862e1459a74
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No more environment variables pointing to global locations.
This will allow easy creation of self-contained Nautilus installations
with extensions (e.g. for nix-shell or Home manager).

The environment variable will be set by a wrapper configured via `nautilusExtensions`
argument of the derivation, that can be changed using `.override` mechanism.
This is also what to Thunar does. I decided to not create a separate entrypoint
like `gimp-with-plugins` since we Nautilus extension are a more open set
and we can just not wrap when the building with the default empty list of extensions.

For convenience, users should set `programs.nautilus.extensions` NixOS option,
which will do the overriding for them.
---
 .../manual/release-notes/rl-2611.section.md   |   2 +-
 nixos/modules/programs/nautilus.nix           |  13 +-
 pkgs/by-name/na/nautilus/package.nix          | 193 ++++++++++--------
 pkgs/by-name/na/nautilus/wrapper.nix          |  38 ++++
 4 files changed, 152 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/na/nautilus/wrapper.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index aa0d191a3a54..b069c9142b72 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -44,7 +44,7 @@
 
 - [tap](https://github.com/bluesky-social/indigo/tree/main/cmd/tap), an ATProtocol firehose synchronisation utility. Available as [services.tap](#opt-services.tap.enable).
 
-- `nautilus` (GNOME Files) is now expected to be managed through [](#opt-programs.nautilus.enable) NixOS option.
+- `nautilus` (GNOME Files) is now expected to be managed through [](#opt-programs.nautilus.enable) NixOS option. Additionally, binary Nautilus extensions will no longer be picked up from [](#opt-environment.systemPackages), they need to be installed through [](#opt-programs.nautilus.extensions). (This does not apply to `nautilus-python` scripts, which should be installed through as before.)
 
 - [Nezha](https://github.com/nezhahq/nezha), a self-hosted, lightweight server and website monitoring and O&M tool. Available as [services.nezha](#opt-services.nezha.enable).
 
diff --git a/nixos/modules/programs/nautilus.nix b/nixos/modules/programs/nautilus.nix
index bd25422aa1e8..12c4ea71d27b 100644
--- a/nixos/modules/programs/nautilus.nix
+++ b/nixos/modules/programs/nautilus.nix
@@ -7,13 +7,20 @@
 
 let
   cfg = config.programs.nautilus;
-  package = pkgs.nautilus;
+  package = pkgs.nautilus.override { nautilusExtensions = cfg.extensions; };
 in
 
 {
   options = {
     programs.nautilus = {
       enable = lib.mkEnableOption "Nautilus file manager";
+
+      extensions = lib.mkOption {
+        default = [ ];
+        type = lib.types.listOf lib.types.package;
+        description = "List of Nautilus extensions to install.";
+        example = lib.literalExpression "[ pkgs.nautilus-python ]";
+      };
     };
   };
 
@@ -21,10 +28,6 @@ in
     environment.systemPackages = [ package ];
     services.dbus.packages = [ package ];
 
-    # Let nautilus find extensions
-    # TODO: Create nautilus-with-extensions package
-    environment.sessionVariables.NAUTILUS_4_EXTENSION_DIR = "${config.system.path}/lib/nautilus/extensions-4";
-
     environment.pathsToLink = [
       "/share/nautilus-python/extensions"
     ];
diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index d210135a1d87..d33ed24b5b5f 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -12,6 +12,8 @@
   desktop-file-utils,
   wayland-scanner,
   wrapGAppsHook4,
+  symlinkJoin,
+  makeWrapper,
   gtk4,
   libadwaita,
   libportal-gtk4,
@@ -40,105 +42,120 @@
   gsettings-desktop-schemas,
   gnome-user-share,
   gobject-introspection,
+  nautilusExtensions ? [ ],
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nautilus";
-  version = "50.2.2";
+let
+  unwrapped = stdenv.mkDerivation (finalAttrs: {
+    pname = "nautilus";
+    version = "50.2.2";
 
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
+    outputs = [
+      "out"
+      "dev"
+      "devdoc"
+    ];
 
-  src = fetchurl {
-    url = "mirror://gnome/sources/nautilus/${lib.versions.major finalAttrs.version}/nautilus-${finalAttrs.version}.tar.xz";
-    hash = "sha256-4eKF7930LtMN2lsp9/jSQtq0vBQJqQVIY7NnutSzTVo=";
-  };
+    src = fetchurl {
+      url = "mirror://gnome/sources/nautilus/${lib.versions.major finalAttrs.version}/nautilus-${finalAttrs.version}.tar.xz";
+      hash = "sha256-4eKF7930LtMN2lsp9/jSQtq0vBQJqQVIY7NnutSzTVo=";
+    };
 
-  patches = [
-    # Allow changing extension directory using environment variable.
-    ./extension_dir.patch
-  ];
+    patches = [
+      # Allow changing extension directory using environment variable.
+      ./extension_dir.patch
+    ];
 
-  nativeBuildInputs = [
-    blueprint-compiler
-    desktop-file-utils
-    gettext
-    gobject-introspection
-    meson
-    ninja
-    pkg-config
-    gi-docgen
-    docbook-xsl-nons
-    wayland-scanner
-    wrapGAppsHook4
-  ];
+    nativeBuildInputs = [
+      blueprint-compiler
+      desktop-file-utils
+      gettext
+      gobject-introspection
+      meson
+      ninja
+      pkg-config
+      gi-docgen
+      docbook-xsl-nons
+      wayland-scanner
+      wrapGAppsHook4
+    ];
 
-  buildInputs = [
-    gexiv2_0_16
-    glib-networking
-    icu
-    gnome-desktop
-    adwaita-icon-theme
-    gsettings-desktop-schemas
-    gnome-user-share
-    gst_all_1.gst-plugins-base
-    gtk4
-    libadwaita
-    libportal-gtk4
-    libexif
-    libnotify
-    libseccomp
-    libselinux
-    gdk-pixbuf
-    libcloudproviders
-    shared-mime-info
-    tinysparql
-    localsearch
-    gnome-autoar
-    libglycin
-    libglycin-gtk4
-  ];
+    buildInputs = [
+      gexiv2_0_16
+      glib-networking
+      icu
+      gnome-desktop
+      adwaita-icon-theme
+      gsettings-desktop-schemas
+      gnome-user-share
+      gst_all_1.gst-plugins-base
+      gtk4
+      libadwaita
+      libportal-gtk4
+      libexif
+      libnotify
+      libseccomp
+      libselinux
+      gdk-pixbuf
+      libcloudproviders
+      shared-mime-info
+      tinysparql
+      localsearch
+      gnome-autoar
+      libglycin
+      libglycin-gtk4
+    ];
 
-  propagatedBuildInputs = [
-    gtk4
-  ];
+    propagatedBuildInputs = [
+      gtk4
+    ];
 
-  mesonFlags = [
-    "-Ddocs=true"
-    "-Dtests=${if finalAttrs.finalPackage.doCheck then "all" else "none"}"
-  ];
+    mesonFlags = [
+      "-Ddocs=true"
+      "-Dtests=${if finalAttrs.finalPackage.doCheck then "all" else "none"}"
+    ];
 
-  preFixup = ''
-    gappsWrapperArgs+=(
-      # Thumbnailers
-      --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
-      --prefix XDG_DATA_DIRS : "${libjxl}/share"
-      --prefix XDG_DATA_DIRS : "${librsvg}/share"
-      --prefix XDG_DATA_DIRS : "${webp-pixbuf-loader}/share"
-      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
-    )
-  '';
+    preFixup = ''
+      gappsWrapperArgs+=(
+        # Thumbnailers
+        --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
+        --prefix XDG_DATA_DIRS : "${libjxl}/share"
+        --prefix XDG_DATA_DIRS : "${librsvg}/share"
+        --prefix XDG_DATA_DIRS : "${webp-pixbuf-loader}/share"
+        --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
+      )
+    '';
 
-  postFixup = ''
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    moveToOutput "share/doc" "$devdoc"
-  '';
+    postFixup = ''
+      # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+      moveToOutput "share/doc" "$devdoc"
+    '';
 
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "nautilus";
+    passthru = {
+      updateScript = gnome.updateScript {
+        packageName = "nautilus";
+      };
     };
-  };
 
-  meta = {
-    description = "File manager for GNOME";
-    homepage = "https://apps.gnome.org/Nautilus/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.gnome ];
-    mainProgram = "nautilus";
-  };
-})
+    meta = {
+      description = "File manager for GNOME";
+      homepage = "https://apps.gnome.org/Nautilus/";
+      license = lib.licenses.gpl3Plus;
+      platforms = lib.platforms.linux;
+      teams = [ lib.teams.gnome ];
+      mainProgram = "nautilus";
+    };
+  });
+in
+if nautilusExtensions == [ ] then
+  unwrapped
+else
+  import ./wrapper.nix {
+    inherit
+      makeWrapper
+      symlinkJoin
+      nautilusExtensions
+      lib
+      ;
+    nautilus = unwrapped;
+  }
diff --git a/pkgs/by-name/na/nautilus/wrapper.nix b/pkgs/by-name/na/nautilus/wrapper.nix
new file mode 100644
index 000000000000..989a39dd735f
--- /dev/null
+++ b/pkgs/by-name/na/nautilus/wrapper.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  makeWrapper,
+  symlinkJoin,
+  nautilus,
+  nautilusExtensions,
+}:
+
+symlinkJoin {
+  name = "nautilus-with-extensions-${nautilus.version}";
+
+  paths = [ nautilus ] ++ nautilusExtensions;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram "$out/bin/nautilus" \
+      --set "NAUTILUS_4_EXTENSION_DIR" "$out/lib/nautilus/extensions-4"
+
+    # Point to wrapped binary in all service files
+    for file in \
+      "share/dbus-1/services/org.freedesktop.FileManager1.service" \
+      "share/dbus-1/services/org.gnome.Nautilus.service"
+    do
+      rm -f "$out/$file"
+      substitute "${nautilus}/$file" "$out/$file" \
+        --replace-fail "${nautilus}" "$out"
+    done
+  '';
+
+  meta = nautilus.meta // {
+    description =
+      nautilus.meta.description
+      +
+        lib.optionalString (nautilusExtensions != [ ])
+          " (with extensions: ${lib.concatStringsSep ", " (map (x: x.pname) nautilusExtensions)})";
+  };
+}
