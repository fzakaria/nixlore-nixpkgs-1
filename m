From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-decoder: overhaul derivation, move to pkgs/by-name
Date: Fri, 20 Jun 2025 22:27:04 +0000
Message-ID: <418563.patch.106ba85d7120@nixpkgs.nixlore.dev>
In-Reply-To: <418563@nixpkgs.nixlore.dev>
References: <418563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418563/commits/106ba85d7120eb4049b7764088e71fe38e5945d6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/gnome-decoder/default.nix        | 97 -------------------
 pkgs/by-name/gn/gnome-decoder/package.nix     | 90 +++++++++++++++++
 pkgs/top-level/all-packages.nix               | 10 --
 3 files changed, 90 insertions(+), 107 deletions(-)
 delete mode 100644 pkgs/applications/graphics/gnome-decoder/default.nix
 create mode 100644 pkgs/by-name/gn/gnome-decoder/package.nix

diff --git a/pkgs/applications/graphics/gnome-decoder/default.nix b/pkgs/applications/graphics/gnome-decoder/default.nix
deleted file mode 100644
index 39e309b70e5f..000000000000
--- a/pkgs/applications/graphics/gnome-decoder/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  clangStdenv,
-  fetchFromGitLab,
-  rustPlatform,
-  cargo,
-  meson,
-  ninja,
-  pkg-config,
-  rustc,
-  glib,
-  gtk4,
-  libadwaita,
-  zbar,
-  sqlite,
-  openssl,
-  pipewire,
-  gstreamer,
-  gst-plugins-base,
-  gst-plugins-bad,
-  gst-plugins-good,
-  gst-plugins-rs,
-  wrapGAppsHook4,
-  appstream-glib,
-  desktop-file-utils,
-  glycin-loaders,
-  nix-update-script,
-}:
-
-clangStdenv.mkDerivation rec {
-  pname = "gnome-decoder";
-  version = "0.7.1";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "World";
-    repo = "decoder";
-    rev = version;
-    hash = "sha256-lLZ8tll/R9cwk3t/MULmrR1KWZ1e+zneXL93035epPE=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-USfC7HSL1TtjP1SmBRTKkPyKE4DkSn6xeH4mzfIBQWg=";
-  };
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      # vp8enc preset
-      --prefix GST_PRESET_PATH : "${gst-plugins-good}/share/gstreamer-1.0/presets"
-      # See https://gitlab.gnome.org/sophie-h/glycin/-/blob/0.1.beta.2/glycin/src/config.rs#L44
-      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
-    )
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-    appstream-glib
-    desktop-file-utils
-    cargo
-    rustc
-    rustPlatform.bindgenHook
-    rustPlatform.cargoSetupHook
-  ];
-
-  buildInputs = [
-    glib
-    gtk4
-    libadwaita
-    zbar
-    sqlite
-    openssl
-    pipewire
-    gstreamer
-    gst-plugins-base
-    gst-plugins-bad
-    gst-plugins-good
-    gst-plugins-rs # for gtk4paintablesink
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Scan and Generate QR Codes";
-    homepage = "https://gitlab.gnome.org/World/decoder";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    mainProgram = "decoder";
-    maintainers = with maintainers; [ zendo ];
-    teams = [ teams.gnome-circle ];
-  };
-}
diff --git a/pkgs/by-name/gn/gnome-decoder/package.nix b/pkgs/by-name/gn/gnome-decoder/package.nix
new file mode 100644
index 000000000000..3cbe50607d59
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-decoder/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  rustPlatform,
+  cargo,
+  meson,
+  ninja,
+  pkg-config,
+  rustc,
+  glib,
+  gtk4,
+  libadwaita,
+  sqlite,
+  openssl,
+  pipewire,
+  gst_all_1,
+  wrapGAppsHook4,
+  appstream-glib,
+  desktop-file-utils,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-decoder";
+  version = "0.7.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "World";
+    repo = "decoder";
+    tag = finalAttrs.version;
+    hash = "sha256-lLZ8tll/R9cwk3t/MULmrR1KWZ1e+zneXL93035epPE=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-USfC7HSL1TtjP1SmBRTKkPyKE4DkSn6xeH4mzfIBQWg=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    glib
+    gtk4
+    wrapGAppsHook4
+    appstream-glib
+    desktop-file-utils
+    cargo
+    rustc
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    sqlite
+    openssl
+    pipewire
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-rs # for gtk4paintablesink
+  ];
+
+  # Adds vp8enc preset for camera enablement
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
+    )
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Scan and generate QR codes";
+    homepage = "https://gitlab.gnome.org/World/decoder";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ zendo ];
+    mainProgram = "decoder";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.gnome-circle ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a75e8be6dc84..031eb64d5498 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3082,16 +3082,6 @@ with pkgs;
       ;
   };
 
-  gnome-decoder = callPackage ../applications/graphics/gnome-decoder {
-    inherit (gst_all_1)
-      gstreamer
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-rs
-      ;
-    gst-plugins-bad = gst_all_1.gst-plugins-bad.override { enableZbar = true; };
-  };
-
   gnome-panel-with-modules = callPackage ../by-name/gn/gnome-panel/wrapper.nix { };
 
   dapl = callPackage ../development/interpreters/dzaima-apl {
