From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.hanabi: init at 0-unstable-2024-12-01
Date: Fri, 20 Dec 2024 19:51:29 +0000
Message-ID: <366915.patch.334649c6efc9@nixpkgs.nixlore.dev>
In-Reply-To: <366915@nixpkgs.nixlore.dev>
References: <366915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366915/commits/334649c6efc93f609a725c04720f103869d186fe
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/hanabi/default.nix       | 89 +++++++++++++++++++
 .../gnome/extensions/manuallyPackaged.nix     |  1 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/hanabi/default.nix

diff --git a/pkgs/desktops/gnome/extensions/hanabi/default.nix b/pkgs/desktops/gnome/extensions/hanabi/default.nix
new file mode 100644
index 000000000000..f0b2d36ed78a
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/hanabi/default.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  appstream-glib,
+  clapper,
+  gettext,
+  gjs,
+  glib,
+  gobject-introspection,
+  gst_all_1,
+  gtk4,
+  libadwaita,
+  makeWrapper,
+  meson,
+  ninja,
+  nodePackages,
+  shared-mime-info,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: rec {
+  pname = "gnome-shell-extension-hanabi";
+  version = "0-unstable-2024-12-01";
+
+  src = fetchFromGitHub {
+    owner = "jeffshee";
+    repo = "gnome-ext-hanabi";
+    rev = "3ed1e3c4e6a533d3f8e5bf38fbf994e6d134f473";
+    hash = "sha256-6oW4d2uHl2QfMlZBC2Ih18Hoot3j2g5y0NNc8TCHVpY=";
+  };
+
+  passthru = {
+    extensionUuid = "hanabi-extension@jeffshee.github.io";
+    extensionPortalSlug = "hanabi";
+  };
+
+  dontBuild = false;
+  dontWrapGApps = true;
+
+  nativeBuildInputs = [
+    appstream-glib
+    gettext
+    glib
+    gobject-introspection
+    makeWrapper
+    meson
+    ninja
+    nodePackages.nodejs
+    shared-mime-info
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    clapper
+    gjs
+    glib
+    gst_all_1.gstreamer
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-vaapi
+    gtk4
+    libadwaita
+  ];
+
+  postPatch = ''
+    patchShebangs build-aux/meson-postinstall.sh src/renderer/renderer.js
+    sed -i 's/"45", "46"/"45", "46", "47"/' src/metadata.json.in
+  '';
+
+  postFixup = ''
+    mkdir $out/share/gnome-shell/extensions/hanabi-extension@jeffshee.github.io/schemas/
+    install -m0755 $src/src/schemas/io.github.jeffshee.hanabi-extension.gschema.xml \
+      $out/share/gnome-shell/extensions/hanabi-extension@jeffshee.github.io/schemas/
+    install -m0755 $out/share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas/gschemas.compiled \
+      $out/share/gnome-shell/extensions/hanabi-extension@jeffshee.github.io/schemas/
+    wrapGApp $out/share/gnome-shell/extensions/hanabi-extension@jeffshee.github.io/renderer/renderer.js
+  '';
+
+  meta = with lib; {
+    description = "Live Wallpaper for GNOME";
+    homepage = "https://github.com/jeffshee/gnome-ext-hanabi";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ ratcornu ];
+  };
+})
diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index b1b6e0695b2f..8b1c16444cc3 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -7,6 +7,7 @@
   "EasyScreenCast@iacopodeenosee.gmail.com" = callPackage ./EasyScreenCast { };
   "gsconnect@andyholmes.github.io" = callPackage ./gsconnect { };
   "guillotine@fopdoodle.net" = callPackage ./guillotine { };
+  "hanabi-extension@jeffshee.github.io" = callPackage ./hanabi { };
   "impatience@gfxmonk.net" = callPackage ./impatience { };
   "no-title-bar@jonaspoehler.de" = callPackage ./no-title-bar { };
   "pidgin@muffinmad" = callPackage ./pidgin-im-integration { };
