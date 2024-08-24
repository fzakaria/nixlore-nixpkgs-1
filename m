From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] footage: init at 1.3.2
Date: Sat, 24 Aug 2024 08:46:58 +0000
Message-ID: <336976.patch.3a6bef705854@nixpkgs.nixlore.dev>
In-Reply-To: <336976@nixpkgs.nixlore.dev>
References: <336976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336976/commits/3a6bef705854067fa2acb12bba42731576ae880d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/footage/package.nix | 100 ++++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/fo/footage/package.nix

diff --git a/pkgs/by-name/fo/footage/package.nix b/pkgs/by-name/fo/footage/package.nix
new file mode 100644
index 000000000000..595603530e86
--- /dev/null
+++ b/pkgs/by-name/fo/footage/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  rustPlatform,
+  cargo,
+  rustc,
+  appstream-glib,
+  blueprint-compiler,
+  desktop-file-utils,
+  gettext,
+  glib,
+  gst_all_1,
+  gtk4,
+  libadwaita,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  a52dec,
+  fdk_aac,
+  ffmpeg,
+  x264,
+  x265,
+  vo-aacenc,
+  svt-av1,
+  libmpeg2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "footage";
+  version = "1.3.2";
+
+  src = fetchFromGitLab {
+    owner = "adhami3310";
+    repo = "Footage";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-VEL96JrJ5eJEoX2miiB4dqGUXizNlYWCUZkkYkh09B8=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-RWMNeMrctIlcA4MiRx9t7OfzKeHtw3phrYsYFZH7z4c=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    rustc
+    appstream-glib
+    blueprint-compiler
+    desktop-file-utils
+    gettext
+    gtk4 # for gtk-update-icon-cache
+    glib # for glib-compile-schemas
+    meson
+    ninja
+    pkg-config
+    rustPlatform.cargoSetupHook
+    wrapGAppsHook4
+  ];
+
+  buildInputs =
+    [
+      glib
+      gtk4
+      libadwaita
+      a52dec
+      fdk_aac
+      ffmpeg
+      x264
+      x265
+      vo-aacenc
+      svt-av1
+      libmpeg2
+    ]
+    ++ (with gst_all_1; [
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-rs
+      gst-plugins-good
+      gst-plugins-bad
+      gst-plugins-ugly
+      gstreamer
+      gst-editing-services
+    ]);
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ gst_all_1.gstreamer ]}"
+    )
+  '';
+
+  meta = {
+    description = "Video editing tool that allows you to trim, flip, rotate, and crop clips";
+    homepage = "https://gitlab.com/adhami3310/Footage";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ onny ];
+  };
+}
