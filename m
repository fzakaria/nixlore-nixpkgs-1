From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrythm: move to by-name
Date: Thu, 26 Jun 2025 18:45:13 +0000
Message-ID: <420311.patch.f6234d273bc4@nixpkgs.nixlore.dev>
In-Reply-To: <420311@nixpkgs.nixlore.dev>
References: <420311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420311/commits/f6234d273bc4dd32b6286cad0deeaab73dbebfc0
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zrythm/default.nix | 219 ---------------------
 pkgs/by-name/zr/zrythm/package.nix         | 219 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |   4 -
 3 files changed, 219 insertions(+), 223 deletions(-)
 delete mode 100644 pkgs/applications/audio/zrythm/default.nix
 create mode 100644 pkgs/by-name/zr/zrythm/package.nix

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
deleted file mode 100644
index 91389dd07254..000000000000
--- a/pkgs/applications/audio/zrythm/default.nix
+++ /dev/null
@@ -1,219 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchzip,
-  alsa-lib,
-  appstream,
-  bash-completion,
-  boost,
-  breeze-icons,
-  carla,
-  chromaprint,
-  cmake,
-  curl,
-  dbus,
-  dconf,
-  fftw,
-  fftwFloat,
-  flex,
-  glib,
-  graphviz,
-  gtk4,
-  gtksourceview5,
-  guile,
-  help2man,
-  jq,
-  kissfft,
-  libadwaita,
-  libbacktrace,
-  libcyaml,
-  libepoxy,
-  libjack2,
-  libpanel,
-  libpulseaudio,
-  libsamplerate,
-  libsndfile,
-  libxml2,
-  libyaml,
-  lilv,
-  lv2,
-  meson,
-  ninja,
-  pcre2,
-  pkg-config,
-  python3,
-  rtaudio_6,
-  rtmidi,
-  rubberband,
-  sassc,
-  serd,
-  sord,
-  sox,
-  soxr,
-  sratom,
-  texi2html,
-  vamp-plugin-sdk,
-  wrapGAppsHook4,
-  writeScript,
-  xdg-utils,
-  xxHash,
-  yyjson,
-  zix,
-  zstd,
-}:
-
-let
-  # Error: Dependency carla-host-plugin found: NO found 2.5.6 but need: '>=2.6.0'
-  # So we need Carla unstable
-  carla-unstable = carla.overrideAttrs (oldAttrs: {
-    pname = "carla";
-    version = "unstable-2024-04-26";
-
-    src = fetchFromGitHub {
-      owner = "falkTX";
-      repo = "carla";
-      rev = "948991d7b5104280c03960925908e589c77b169a";
-      hash = "sha256-uGAuKheoMfP9hZXsw29ec+58dJM8wMuowe95QutzKBY=";
-    };
-  });
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zrythm";
-  version = "1.0.0";
-
-  src = fetchzip {
-    url = "https://www.zrythm.org/releases/zrythm-${finalAttrs.version}.tar.xz";
-    hash = "sha256-qI1UEIeIJdYQcOWMjJa55DaWjDIabx56dSwjhm64ROM=";
-  };
-
-  passthru.updateScript = writeScript "update-zrythm" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl common-updater-scripts
-
-    version="$(curl -s https://www.zrythm.org/releases/ | grep -o -m 1 'href="zrythm-[^"]*\.tar\.xz"' | head -1 | sed 's/href="zrythm-\(.*\)\.tar\.xz"/\1/')"
-    update-source-version zrythm "$version"
-  '';
-
-  nativeBuildInputs = [
-    chromaprint
-    cmake
-    flex
-    guile
-    help2man
-    jq
-    libxml2
-    lilv
-    meson
-    ninja
-    pkg-config
-    python3
-    python3.pkgs.sphinx
-    sassc
-    serd
-    sord
-    sratom
-    texi2html
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    alsa-lib
-    appstream
-    bash-completion
-    boost
-    carla-unstable
-    curl
-    dbus
-    dconf
-    fftw
-    fftwFloat
-    glib
-    graphviz
-    gtk4
-    gtksourceview5
-    kissfft
-    libadwaita
-    libbacktrace
-    libcyaml
-    libepoxy
-    libjack2
-    libpanel
-    libpulseaudio
-    libsamplerate
-    libsndfile
-    libyaml
-    lv2
-    pcre2
-    rtaudio_6
-    rtmidi
-    rubberband
-    sox
-    soxr
-    vamp-plugin-sdk
-    xdg-utils
-    xxHash
-    yyjson
-    zix
-    zstd
-  ];
-
-  # Zrythm uses meson to build, but requires cmake for dependency detection.
-  dontUseCmakeConfigure = true;
-
-  dontWrapQtApps = true;
-
-  mesonFlags = [
-    "-Db_lto=false"
-    "-Dcarla=enabled"
-    "-Dcarla_binaries_dir=${carla-unstable}/lib/carla"
-    "-Ddebug=true"
-    "-Dfftw3_threads_separate=false"
-    "-Dfftw3_threads_separate_type=library"
-    "-Dfftw3f_separate=false"
-    "-Dlsp_dsp=disabled"
-    "-Dmanpage=true"
-    "-Drtaudio=enabled"
-    "-Drtmidi=enabled"
-    # "-Duser_manual=true" # needs sphinx-intl
-  ];
-
-  NIX_LDFLAGS = ''
-    -lfftw3_threads -lfftw3f_threads
-  '';
-
-  GUILE_AUTO_COMPILE = 0;
-
-  dontStrip = true;
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "'/usr/lib', '/usr/local/lib', '/opt/homebrew/lib'" "'${fftw}/lib'"
-
-    chmod +x scripts/meson-post-install.sh
-    patchShebangs ext/sh-manpage-completions/run.sh scripts/generic_guile_wrap.sh \
-      scripts/meson-post-install.sh tools/check_have_unlimited_memlock.sh
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix GSETTINGS_SCHEMA_DIR : "$out/share/gsettings-schemas/${finalAttrs.pname}-${finalAttrs.version}/glib-2.0/schemas/"
-      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${breeze-icons}/share"
-    )
-  '';
-
-  meta = {
-    homepage = "https://www.zrythm.org";
-    description = "Automated and intuitive digital audio workstation";
-    maintainers = with lib.maintainers; [
-      tshaynik
-      magnetophon
-      yuu
-      astavie
-      PowerUser64
-    ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
-    license = lib.licenses.agpl3Plus;
-  };
-})
diff --git a/pkgs/by-name/zr/zrythm/package.nix b/pkgs/by-name/zr/zrythm/package.nix
new file mode 100644
index 000000000000..a61eef83bc09
--- /dev/null
+++ b/pkgs/by-name/zr/zrythm/package.nix
@@ -0,0 +1,219 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchzip,
+  alsa-lib,
+  appstream,
+  bash-completion,
+  boost,
+  carla,
+  chromaprint,
+  cmake,
+  curl,
+  dbus,
+  dconf,
+  fftw,
+  fftwFloat,
+  flex,
+  glib,
+  graphviz,
+  gtk4,
+  gtksourceview5,
+  guile,
+  help2man,
+  jq,
+  kissfft,
+  libadwaita,
+  libbacktrace,
+  libcyaml,
+  libepoxy,
+  libjack2,
+  libpanel,
+  libpulseaudio,
+  libsamplerate,
+  libsndfile,
+  libxml2,
+  libyaml,
+  lilv,
+  lv2,
+  meson,
+  ninja,
+  pcre2,
+  pkg-config,
+  plasma5Packages,
+  python3,
+  rtaudio_6,
+  rtmidi,
+  rubberband,
+  sassc,
+  serd,
+  sord,
+  sox,
+  soxr,
+  sratom,
+  texi2html,
+  vamp-plugin-sdk,
+  wrapGAppsHook4,
+  writeScript,
+  xdg-utils,
+  xxHash,
+  yyjson,
+  zix,
+  zstd,
+}:
+
+let
+  # Error: Dependency carla-host-plugin found: NO found 2.5.6 but need: '>=2.6.0'
+  # So we need Carla unstable
+  carla-unstable = carla.overrideAttrs (oldAttrs: {
+    pname = "carla";
+    version = "unstable-2024-04-26";
+
+    src = fetchFromGitHub {
+      owner = "falkTX";
+      repo = "carla";
+      rev = "948991d7b5104280c03960925908e589c77b169a";
+      hash = "sha256-uGAuKheoMfP9hZXsw29ec+58dJM8wMuowe95QutzKBY=";
+    };
+  });
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zrythm";
+  version = "1.0.0";
+
+  src = fetchzip {
+    url = "https://www.zrythm.org/releases/zrythm-${finalAttrs.version}.tar.xz";
+    hash = "sha256-qI1UEIeIJdYQcOWMjJa55DaWjDIabx56dSwjhm64ROM=";
+  };
+
+  passthru.updateScript = writeScript "update-zrythm" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl common-updater-scripts
+
+    version="$(curl -s https://www.zrythm.org/releases/ | grep -o -m 1 'href="zrythm-[^"]*\.tar\.xz"' | head -1 | sed 's/href="zrythm-\(.*\)\.tar\.xz"/\1/')"
+    update-source-version zrythm "$version"
+  '';
+
+  nativeBuildInputs = [
+    chromaprint
+    cmake
+    flex
+    guile
+    help2man
+    jq
+    libxml2
+    lilv
+    meson
+    ninja
+    pkg-config
+    python3
+    python3.pkgs.sphinx
+    sassc
+    serd
+    sord
+    sratom
+    texi2html
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    alsa-lib
+    appstream
+    bash-completion
+    boost
+    carla-unstable
+    curl
+    dbus
+    dconf
+    fftw
+    fftwFloat
+    glib
+    graphviz
+    gtk4
+    gtksourceview5
+    kissfft
+    libadwaita
+    libbacktrace
+    libcyaml
+    libepoxy
+    libjack2
+    libpanel
+    libpulseaudio
+    libsamplerate
+    libsndfile
+    libyaml
+    lv2
+    pcre2
+    rtaudio_6
+    rtmidi
+    rubberband
+    sox
+    soxr
+    vamp-plugin-sdk
+    xdg-utils
+    xxHash
+    yyjson
+    zix
+    zstd
+  ];
+
+  # Zrythm uses meson to build, but requires cmake for dependency detection.
+  dontUseCmakeConfigure = true;
+
+  dontWrapQtApps = true;
+
+  mesonFlags = [
+    "-Db_lto=false"
+    "-Dcarla=enabled"
+    "-Dcarla_binaries_dir=${carla-unstable}/lib/carla"
+    "-Ddebug=true"
+    "-Dfftw3_threads_separate=false"
+    "-Dfftw3_threads_separate_type=library"
+    "-Dfftw3f_separate=false"
+    "-Dlsp_dsp=disabled"
+    "-Dmanpage=true"
+    "-Drtaudio=enabled"
+    "-Drtmidi=enabled"
+    # "-Duser_manual=true" # needs sphinx-intl
+  ];
+
+  NIX_LDFLAGS = ''
+    -lfftw3_threads -lfftw3f_threads
+  '';
+
+  GUILE_AUTO_COMPILE = 0;
+
+  dontStrip = true;
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "'/usr/lib', '/usr/local/lib', '/opt/homebrew/lib'" "'${fftw}/lib'"
+
+    chmod +x scripts/meson-post-install.sh
+    patchShebangs ext/sh-manpage-completions/run.sh scripts/generic_guile_wrap.sh \
+      scripts/meson-post-install.sh tools/check_have_unlimited_memlock.sh
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix GSETTINGS_SCHEMA_DIR : "$out/share/gsettings-schemas/${finalAttrs.pname}-${finalAttrs.version}/glib-2.0/schemas/"
+      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${plasma5Packages.breeze-icons}/share"
+    )
+  '';
+
+  meta = {
+    homepage = "https://www.zrythm.org";
+    description = "Automated and intuitive digital audio workstation";
+    maintainers = with lib.maintainers; [
+      tshaynik
+      magnetophon
+      yuu
+      astavie
+      PowerUser64
+    ];
+    platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
+    license = lib.licenses.agpl3Plus;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09a5540fec3f..85ab5158b34b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16636,10 +16636,6 @@ with pkgs;
 
   inherit (callPackage ../applications/misc/zettlr { }) zettlr;
 
-  zrythm = callPackage ../applications/audio/zrythm {
-    inherit (plasma5Packages) breeze-icons;
-  };
-
   swift-corelibs-libdispatch = swiftPackages.Dispatch;
 
   aitrack = libsForQt5.callPackage ../applications/misc/aitrack { };
