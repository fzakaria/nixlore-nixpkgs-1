From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] audacious-plugins: move to pkgs/by-name
Date: Mon, 25 Nov 2024 17:31:18 +0000
Message-ID: <359063.patch.4637550101bd@nixpkgs.nixlore.dev>
In-Reply-To: <359063@nixpkgs.nixlore.dev>
References: <359063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359063/commits/4637550101bd8b72cd92362ff62829bcc1dfb677
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...et-plugindir-to-PREFIX-lib-audacious.patch |  25 ----
 pkgs/applications/audio/audacious/plugins.nix | 124 ------------------
 ...et-plugindir-to-PREFIX-lib-audacious.patch |  25 ++++
 pkgs/by-name/au/audacious-plugins/package.nix | 122 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   1 -
 5 files changed, 147 insertions(+), 150 deletions(-)
 delete mode 100644 pkgs/applications/audio/audacious/0001-Set-plugindir-to-PREFIX-lib-audacious.patch
 delete mode 100644 pkgs/applications/audio/audacious/plugins.nix
 create mode 100644 pkgs/by-name/au/audacious-plugins/0001-Set-plugindir-to-PREFIX-lib-audacious.patch
 create mode 100644 pkgs/by-name/au/audacious-plugins/package.nix

diff --git a/pkgs/applications/audio/audacious/0001-Set-plugindir-to-PREFIX-lib-audacious.patch b/pkgs/applications/audio/audacious/0001-Set-plugindir-to-PREFIX-lib-audacious.patch
deleted file mode 100644
index 49f1208eb117..000000000000
--- a/pkgs/applications/audio/audacious/0001-Set-plugindir-to-PREFIX-lib-audacious.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From b64b03be9edf23a80fce0c76de61ffff0914ddce Mon Sep 17 00:00:00 2001
-From: Thiago Kenji Okada <thiagokokada@gmail.com>
-Date: Mon, 8 Aug 2022 10:28:33 +0100
-Subject: [PATCH] Set plugindir to $PREFIX/lib/audacious
-
----
- meson.build | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/meson.build b/meson.build
-index 3f7996f72..ab09d6476 100644
---- a/meson.build
-+++ b/meson.build
-@@ -160,7 +160,7 @@ if (cxx.has_header('libintl.h'))
- endif
- 
- 
--install_plugindir = audacious_dep.get_variable(pkgconfig: 'plugin_dir')
-+install_plugindir = join_paths(get_option('prefix'), 'lib/audacious')
- 
- 
- conf.set_quoted('INSTALL_PLUGINDIR', install_plugindir)
--- 
-2.36.0
-
diff --git a/pkgs/applications/audio/audacious/plugins.nix b/pkgs/applications/audio/audacious/plugins.nix
deleted file mode 100644
index 3012ac0d4f60..000000000000
--- a/pkgs/applications/audio/audacious/plugins.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  alsa-lib,
-  audacious-bare,
-  curl,
-  faad2,
-  ffmpeg,
-  flac,
-  fluidsynth,
-  gdk-pixbuf,
-  lame,
-  libbs2b,
-  libcddb,
-  libcdio,
-  libcdio-paranoia,
-  libcue,
-  libjack2,
-  libmad,
-  libmms,
-  libmodplug,
-  libmowgli,
-  libnotify,
-  libogg,
-  libopenmpt,
-  libpulseaudio,
-  libsamplerate,
-  libsidplayfp,
-  libsndfile,
-  libvorbis,
-  libxml2,
-  lirc,
-  meson,
-  mpg123,
-  neon,
-  ninja,
-  pkg-config,
-  opusfile,
-  pipewire,
-  qtbase,
-  qtmultimedia,
-  qtwayland,
-  soxr,
-  vgmstream,
-  wavpack,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "audacious-plugins";
-  version = "4.4.2";
-
-  src = fetchFromGitHub {
-    owner = "audacious-media-player";
-    repo = "audacious-plugins";
-    rev = "${pname}-${version}";
-    hash = "sha256-fA7xB04WLlleLIBDEZOVqDQguKAXtTsJoedQ9A/ZHQg=";
-  };
-
-  patches = [ ./0001-Set-plugindir-to-PREFIX-lib-audacious.patch ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    audacious-bare
-    alsa-lib
-    curl
-    faad2
-    ffmpeg
-    flac
-    fluidsynth
-    gdk-pixbuf
-    lame
-    libbs2b
-    libcddb
-    libcdio
-    libcdio-paranoia
-    libcue
-    libjack2
-    libmad
-    libmms
-    libmodplug
-    libmowgli
-    libnotify
-    libogg
-    libpulseaudio
-    libsamplerate
-    libsidplayfp
-    libsndfile
-    libvorbis
-    libxml2
-    lirc
-    mpg123
-    neon
-    opusfile
-    pipewire
-    qtbase
-    qtmultimedia
-    qtwayland
-    soxr
-    wavpack
-    libopenmpt
-  ];
-
-  mesonFlags = [
-    "-Dgtk=false"
-  ];
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    ln -s ${
-      vgmstream.override { buildAudaciousPlugin = true; }
-    }/lib/audacious/Input/* $out/lib/audacious/Input
-  '';
-
-  meta = audacious-bare.meta // {
-    description = "Plugins for Audacious music player";
-    downloadPage = "https://github.com/audacious-media-player/audacious-plugins";
-  };
-}
diff --git a/pkgs/by-name/au/audacious-plugins/0001-Set-plugindir-to-PREFIX-lib-audacious.patch b/pkgs/by-name/au/audacious-plugins/0001-Set-plugindir-to-PREFIX-lib-audacious.patch
new file mode 100644
index 000000000000..49f1208eb117
--- /dev/null
+++ b/pkgs/by-name/au/audacious-plugins/0001-Set-plugindir-to-PREFIX-lib-audacious.patch
@@ -0,0 +1,25 @@
+From b64b03be9edf23a80fce0c76de61ffff0914ddce Mon Sep 17 00:00:00 2001
+From: Thiago Kenji Okada <thiagokokada@gmail.com>
+Date: Mon, 8 Aug 2022 10:28:33 +0100
+Subject: [PATCH] Set plugindir to $PREFIX/lib/audacious
+
+---
+ meson.build | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index 3f7996f72..ab09d6476 100644
+--- a/meson.build
++++ b/meson.build
+@@ -160,7 +160,7 @@ if (cxx.has_header('libintl.h'))
+ endif
+ 
+ 
+-install_plugindir = audacious_dep.get_variable(pkgconfig: 'plugin_dir')
++install_plugindir = join_paths(get_option('prefix'), 'lib/audacious')
+ 
+ 
+ conf.set_quoted('INSTALL_PLUGINDIR', install_plugindir)
+-- 
+2.36.0
+
diff --git a/pkgs/by-name/au/audacious-plugins/package.nix b/pkgs/by-name/au/audacious-plugins/package.nix
new file mode 100644
index 000000000000..5614a0450e04
--- /dev/null
+++ b/pkgs/by-name/au/audacious-plugins/package.nix
@@ -0,0 +1,122 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  audacious-bare,
+  curl,
+  faad2,
+  ffmpeg,
+  flac,
+  fluidsynth,
+  gdk-pixbuf,
+  lame,
+  libbs2b,
+  libcddb,
+  libcdio,
+  libcdio-paranoia,
+  libcue,
+  libjack2,
+  libmad,
+  libmms,
+  libmodplug,
+  libmowgli,
+  libnotify,
+  libogg,
+  libopenmpt,
+  libpulseaudio,
+  libsamplerate,
+  libsidplayfp,
+  libsndfile,
+  libvorbis,
+  libxml2,
+  lirc,
+  meson,
+  mpg123,
+  neon,
+  ninja,
+  pkg-config,
+  opusfile,
+  pipewire,
+  qt6,
+  soxr,
+  vgmstream,
+  wavpack,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "audacious-plugins";
+  version = "4.4.2";
+
+  src = fetchFromGitHub {
+    owner = "audacious-media-player";
+    repo = "audacious-plugins";
+    rev = "${pname}-${version}";
+    hash = "sha256-fA7xB04WLlleLIBDEZOVqDQguKAXtTsJoedQ9A/ZHQg=";
+  };
+
+  patches = [ ./0001-Set-plugindir-to-PREFIX-lib-audacious.patch ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    audacious-bare
+    alsa-lib
+    curl
+    faad2
+    ffmpeg
+    flac
+    fluidsynth
+    gdk-pixbuf
+    lame
+    libbs2b
+    libcddb
+    libcdio
+    libcdio-paranoia
+    libcue
+    libjack2
+    libmad
+    libmms
+    libmodplug
+    libmowgli
+    libnotify
+    libogg
+    libpulseaudio
+    libsamplerate
+    libsidplayfp
+    libsndfile
+    libvorbis
+    libxml2
+    lirc
+    mpg123
+    neon
+    opusfile
+    pipewire
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qtwayland
+    soxr
+    wavpack
+    libopenmpt
+  ];
+
+  mesonFlags = [
+    "-Dgtk=false"
+  ];
+
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    ln -s ${
+      vgmstream.override { buildAudaciousPlugin = true; }
+    }/lib/audacious/Input/* $out/lib/audacious/Input
+  '';
+
+  meta = audacious-bare.meta // {
+    description = "Plugins for Audacious music player";
+    downloadPage = "https://github.com/audacious-media-player/audacious-plugins";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e924eb7f29c..b8fe79febbf7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13384,7 +13384,6 @@ with pkgs;
 
   audacious-bare = audacious.override { audacious-plugins = null; };
   audacious = qt6Packages.callPackage ../applications/audio/audacious { };
-  audacious-plugins = qt6Packages.callPackage ../applications/audio/audacious/plugins.nix { };
 
   av-98 = callPackage ../applications/networking/browsers/av-98 { };
 
