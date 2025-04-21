From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: move to by-name
Date: Mon, 21 Apr 2025 15:56:15 +0000
Message-ID: <400547.patch.fd8bf4519b29@nixpkgs.nixlore.dev>
In-Reply-To: <400547@nixpkgs.nixlore.dev>
References: <400547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400547/commits/fd8bf4519b296f16a4fa1b34a768643fc7b1d047
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/easyabc/default.nix   |  76 ------
 .../audio/easyabc/hardcoded-paths.patch       |  43 ---
 pkgs/applications/audio/tunefish/default.nix  |  83 ------
 .../display-managers/ly/default.nix           |  51 ----
 .../applications/display-managers/ly/deps.nix | 115 --------
 pkgs/applications/misc/cardpeek/default.nix   |  57 ----
 .../misc/databricks-sql-cli/default.nix       |  53 ----
 .../misc/html5validator/default.nix           |  45 ----
 pkgs/applications/misc/nimbo/default.nix      |  66 -----
 pkgs/applications/misc/snagboot/default.nix   |  80 ------
 .../networking/cloudflared/default.nix        |  96 -------
 .../networking/cloudflared/tests.nix          |  62 -----
 .../networking/cluster/tftui/default.nix      |  55 ----
 .../applications/networking/twtxt/default.nix |  46 ----
 .../science/misc/nextinspace/default.nix      |  46 ----
 .../version-management/gitmux/default.nix     |  46 ----
 pkgs/by-name/al/alembic/package.nix           |  79 ++++++
 pkgs/by-name/ar/arrayfire/no-assets.patch     |  35 +++
 pkgs/by-name/ar/arrayfire/no-download.patch   |  31 +++
 pkgs/by-name/ar/arrayfire/package.nix         | 250 ++++++++++++++++++
 pkgs/by-name/ca/cardpeek/package.nix          |  57 ++++
 pkgs/by-name/ca/cargo-vet/package.nix         |  38 +++
 pkgs/by-name/ca/catcli/package.nix            |  44 +++
 pkgs/by-name/cl/cloudflared/package.nix       |  96 +++++++
 pkgs/by-name/cl/cloudflared/tests.nix         |  62 +++++
 .../by-name/da/databricks-sql-cli/package.nix |  53 ++++
 pkgs/by-name/de/devpi-client/package.nix      |  83 ++++++
 pkgs/by-name/ea/easyabc/hardcoded-paths.patch |  43 +++
 pkgs/by-name/ea/easyabc/package.nix           |  76 ++++++
 pkgs/by-name/ec/ecryptfs/package.nix          | 107 ++++++++
 pkgs/by-name/gi/gitmux/package.nix            |  46 ++++
 pkgs/by-name/gs/gshogi/package.nix            |  51 ++++
 pkgs/by-name/ht/html5validator/package.nix    |  45 ++++
 pkgs/by-name/li/libepoxy/libgl-path.patch     |  24 ++
 pkgs/by-name/li/libepoxy/package.nix          |  93 +++++++
 pkgs/by-name/ly/ly/deps.nix                   | 115 ++++++++
 pkgs/by-name/ly/ly/package.nix                |  51 ++++
 pkgs/by-name/my/mymcplus/package.nix          |  35 +++
 pkgs/by-name/ne/nextinspace/package.nix       |  46 ++++
 pkgs/by-name/ni/nimbo/package.nix             |  66 +++++
 .../op/opentimestamps-client/package.nix      |  41 +++
 pkgs/by-name/pi/pingu/package.nix             |  30 +++
 pkgs/by-name/py/pysolfc/package.nix           | 107 ++++++++
 pkgs/by-name/py/pysolfc/pysolfc-datadir.patch |  19 ++
 pkgs/by-name/sn/snagboot/package.nix          |  80 ++++++
 pkgs/by-name/ta/tarmac/package.nix            |  41 +++
 pkgs/by-name/tf/tftui/package.nix             |  55 ++++
 pkgs/by-name/tu/tunefish/package.nix          |  83 ++++++
 pkgs/by-name/tw/twtxt/package.nix             |  46 ++++
 pkgs/by-name/ub/ubidump/package.nix           |  34 +++
 .../development/libraries/alembic/default.nix |  79 ------
 .../libraries/arrayfire/default.nix           | 250 ------------------
 .../libraries/arrayfire/no-assets.patch       |  35 ---
 .../libraries/arrayfire/no-download.patch     |  31 ---
 .../libraries/libepoxy/default.nix            |  93 -------
 .../libraries/libepoxy/libgl-path.patch       |  24 --
 .../tools/devpi-client/default.nix            |  83 ------
 .../tools/rust/cargo-vet/default.nix          |  38 ---
 pkgs/development/tools/tarmac/default.nix     |  41 ---
 pkgs/games/gshogi/default.nix                 |  51 ----
 pkgs/games/pysolfc/default.nix                | 107 --------
 pkgs/games/pysolfc/pysolfc-datadir.patch      |  19 --
 pkgs/tools/filesystems/catcli/default.nix     |  44 ---
 pkgs/tools/filesystems/ubidump/default.nix    |  34 ---
 pkgs/tools/games/mymcplus/default.nix         |  35 ---
 .../misc/opentimestamps-client/default.nix    |  41 ---
 pkgs/tools/networking/pingu/default.nix       |  30 ---
 pkgs/tools/security/ecryptfs/default.nix      | 107 --------
 pkgs/top-level/all-packages.nix               |  53 ----
 69 files changed, 2162 insertions(+), 2215 deletions(-)
 delete mode 100644 pkgs/applications/audio/easyabc/default.nix
 delete mode 100644 pkgs/applications/audio/easyabc/hardcoded-paths.patch
 delete mode 100644 pkgs/applications/audio/tunefish/default.nix
 delete mode 100644 pkgs/applications/display-managers/ly/default.nix
 delete mode 100644 pkgs/applications/display-managers/ly/deps.nix
 delete mode 100644 pkgs/applications/misc/cardpeek/default.nix
 delete mode 100644 pkgs/applications/misc/databricks-sql-cli/default.nix
 delete mode 100644 pkgs/applications/misc/html5validator/default.nix
 delete mode 100644 pkgs/applications/misc/nimbo/default.nix
 delete mode 100644 pkgs/applications/misc/snagboot/default.nix
 delete mode 100644 pkgs/applications/networking/cloudflared/default.nix
 delete mode 100644 pkgs/applications/networking/cloudflared/tests.nix
 delete mode 100644 pkgs/applications/networking/cluster/tftui/default.nix
 delete mode 100644 pkgs/applications/networking/twtxt/default.nix
 delete mode 100644 pkgs/applications/science/misc/nextinspace/default.nix
 delete mode 100644 pkgs/applications/version-management/gitmux/default.nix
 create mode 100644 pkgs/by-name/al/alembic/package.nix
 create mode 100644 pkgs/by-name/ar/arrayfire/no-assets.patch
 create mode 100644 pkgs/by-name/ar/arrayfire/no-download.patch
 create mode 100644 pkgs/by-name/ar/arrayfire/package.nix
 create mode 100644 pkgs/by-name/ca/cardpeek/package.nix
 create mode 100644 pkgs/by-name/ca/cargo-vet/package.nix
 create mode 100644 pkgs/by-name/ca/catcli/package.nix
 create mode 100644 pkgs/by-name/cl/cloudflared/package.nix
 create mode 100644 pkgs/by-name/cl/cloudflared/tests.nix
 create mode 100644 pkgs/by-name/da/databricks-sql-cli/package.nix
 create mode 100644 pkgs/by-name/de/devpi-client/package.nix
 create mode 100644 pkgs/by-name/ea/easyabc/hardcoded-paths.patch
 create mode 100644 pkgs/by-name/ea/easyabc/package.nix
 create mode 100644 pkgs/by-name/ec/ecryptfs/package.nix
 create mode 100644 pkgs/by-name/gi/gitmux/package.nix
 create mode 100644 pkgs/by-name/gs/gshogi/package.nix
 create mode 100644 pkgs/by-name/ht/html5validator/package.nix
 create mode 100644 pkgs/by-name/li/libepoxy/libgl-path.patch
 create mode 100644 pkgs/by-name/li/libepoxy/package.nix
 create mode 100644 pkgs/by-name/ly/ly/deps.nix
 create mode 100644 pkgs/by-name/ly/ly/package.nix
 create mode 100644 pkgs/by-name/my/mymcplus/package.nix
 create mode 100644 pkgs/by-name/ne/nextinspace/package.nix
 create mode 100644 pkgs/by-name/ni/nimbo/package.nix
 create mode 100644 pkgs/by-name/op/opentimestamps-client/package.nix
 create mode 100644 pkgs/by-name/pi/pingu/package.nix
 create mode 100644 pkgs/by-name/py/pysolfc/package.nix
 create mode 100644 pkgs/by-name/py/pysolfc/pysolfc-datadir.patch
 create mode 100644 pkgs/by-name/sn/snagboot/package.nix
 create mode 100644 pkgs/by-name/ta/tarmac/package.nix
 create mode 100644 pkgs/by-name/tf/tftui/package.nix
 create mode 100644 pkgs/by-name/tu/tunefish/package.nix
 create mode 100644 pkgs/by-name/tw/twtxt/package.nix
 create mode 100644 pkgs/by-name/ub/ubidump/package.nix
 delete mode 100644 pkgs/development/libraries/alembic/default.nix
 delete mode 100644 pkgs/development/libraries/arrayfire/default.nix
 delete mode 100644 pkgs/development/libraries/arrayfire/no-assets.patch
 delete mode 100644 pkgs/development/libraries/arrayfire/no-download.patch
 delete mode 100644 pkgs/development/libraries/libepoxy/default.nix
 delete mode 100644 pkgs/development/libraries/libepoxy/libgl-path.patch
 delete mode 100644 pkgs/development/tools/devpi-client/default.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-vet/default.nix
 delete mode 100644 pkgs/development/tools/tarmac/default.nix
 delete mode 100644 pkgs/games/gshogi/default.nix
 delete mode 100644 pkgs/games/pysolfc/default.nix
 delete mode 100644 pkgs/games/pysolfc/pysolfc-datadir.patch
 delete mode 100644 pkgs/tools/filesystems/catcli/default.nix
 delete mode 100644 pkgs/tools/filesystems/ubidump/default.nix
 delete mode 100644 pkgs/tools/games/mymcplus/default.nix
 delete mode 100644 pkgs/tools/misc/opentimestamps-client/default.nix
 delete mode 100644 pkgs/tools/networking/pingu/default.nix
 delete mode 100644 pkgs/tools/security/ecryptfs/default.nix

diff --git a/pkgs/applications/audio/easyabc/default.nix b/pkgs/applications/audio/easyabc/default.nix
deleted file mode 100644
index c04a26d20483..000000000000
--- a/pkgs/applications/audio/easyabc/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  replaceVars,
-  python3,
-  fluidsynth,
-  soundfont-fluid,
-  wrapGAppsHook3,
-  abcmidi,
-  abcm2ps,
-  ghostscript,
-}:
-
-python3.pkgs.buildPythonApplication {
-  pname = "easyabc";
-  version = "1.3.8.7-unstable-2025-01-12";
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "jwdj";
-    repo = "easyabc";
-    rev = "2cfa74d138d485523cae9b889186add3a249f2e4";
-    hash = "sha256-96Rh7hFWITIC62vs0bUtatDDgJ27UdZYhku8uqJBJew=";
-  };
-
-  patches = [
-    (replaceVars ./hardcoded-paths.patch {
-      fluidsynth = "${fluidsynth}/lib/libfluidsynth.so";
-      soundfont = "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2";
-      ghostscript = "${ghostscript}/bin/gs";
-    })
-  ];
-
-  nativeBuildInputs = [ wrapGAppsHook3 ];
-
-  dependencies = with python3.pkgs; [
-    cx-freeze
-    wxpython
-    pygame
-    pyparsing
-  ];
-
-  # apparently setup.py only supports Windows and Darwin
-  # everything is very non-standard in this project
-  dontBuild = true;
-
-  # https://discourse.nixos.org/t/packaging-mcomix3-python-gtk-missing-gsettings-schemas-issue/10190/2
-  strictDeps = false;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/easyabc
-    mv * $out/share/easyabc
-
-    ln -s ${abcmidi}/bin/abc2midi $out/share/easyabc/bin/abc2midi
-    ln -s ${abcmidi}/bin/midi2abc $out/share/easyabc/bin/midi2abc
-    ln -s ${abcmidi}/bin/abc2abc $out/share/easyabc/bin/abc2abc
-    ln -s ${abcm2ps}/bin/abcm2ps $out/share/easyabc/bin/abcm2ps
-
-    makeWrapper ${python3.interpreter} $out/bin/easyabc \
-      --set PYTHONPATH "$PYTHONPATH:$out/share/easyabc" \
-      --add-flags "-O $out/share/easyabc/easy_abc.py"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "ABC music notation editor";
-    mainProgram = "easyabc";
-    homepage = "https://easyabc.sourceforge.net/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ mausch ];
-  };
-}
diff --git a/pkgs/applications/audio/easyabc/hardcoded-paths.patch b/pkgs/applications/audio/easyabc/hardcoded-paths.patch
deleted file mode 100644
index e3ac1e58d7a9..000000000000
--- a/pkgs/applications/audio/easyabc/hardcoded-paths.patch
+++ /dev/null
@@ -1,43 +0,0 @@
----
- easy_abc.py   | 4 ++++
- fluidsynth.py | 2 ++
- 2 files changed, 6 insertions(+)
-
-diff --git a/easy_abc.py b/easy_abc.py
-index 5be3e6a..40c999a 100644
---- a/easy_abc.py
-+++ b/easy_abc.py
-@@ -3960,6 +3960,8 @@ class MainFrame(wx.Frame):
-         else:
-             default_soundfont_path = '/usr/share/sounds/sf2/FluidR3_GM.sf2'
-
-+        default_soundfont_path = '@soundfont@'
-+
-         soundfont_path = settings.get('soundfont_path', default_soundfont_path)
-         self.uses_fluidsynth = False
-         if fluidsynth_available and soundfont_path and os.path.exists(soundfont_path):
-@@ -8367,6 +8369,8 @@ class MainFrame(wx.Frame):
-                 gs_path = '/usr/bin/pstopdf'
-                 settings['gs_path'] = gs_path
-
-+            settings['gs_path'] = '@ghostscript@'
-+
-         # 1.3.6.1 [SS] 2015-01-12 2015-01-22
-         gs_path = settings['gs_path'] #eliminate trailing \n
-         if gs_path and (os.path.exists(gs_path) == False):
-diff --git a/fluidsynth.py b/fluidsynth.py
-index 529ebbf..b5d9377 100644
---- a/fluidsynth.py
-+++ b/fluidsynth.py
-@@ -44,6 +44,8 @@ if platform.system() == 'Windows':
- else:
-     lib_locations = ['./libfluidsynth.so.3', 'libfluidsynth.so.3', './libfluidsynth.so.2', 'libfluidsynth.so.2']
-
-+lib_locations = ['@fluidsynth@']
-+
- i = 0
- while i < len(lib_locations):
-     try:
---
-2.38.5
-
diff --git a/pkgs/applications/audio/tunefish/default.nix b/pkgs/applications/audio/tunefish/default.nix
deleted file mode 100644
index 9f5772e5d8e1..000000000000
--- a/pkgs/applications/audio/tunefish/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  python3,
-  alsa-lib,
-  curl,
-  freetype,
-  gtk3,
-  libGL,
-  libX11,
-  libXext,
-  libXinerama,
-  webkitgtk_4_0,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tunefish";
-  version = "0-unstable-2021-12-19";
-
-  src = fetchFromGitHub {
-    owner = "jpcima";
-    repo = "tunefish";
-    rev = "c801c6cab63bb9e78e38ed69bd92024f2c667f00";
-    hash = "sha256-ZH2VD0IydEFdbB3Ht5D6/lbcWLQHBuu9GyasVP7VefI=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    alsa-lib
-    curl
-    freetype
-    gtk3
-    libGL
-    libX11
-    libXext
-    libXinerama
-    webkitgtk_4_0
-  ];
-
-  makeFlags = [
-    "-C"
-    "src/tunefish4/Builds/LinuxMakefile"
-    "CONFIG=Release"
-  ];
-
-  # silences build warnings
-  HOME = "/build";
-
-  postPatch = ''
-    patchShebangs src/tunefish4/generate-lv2-ttl.py
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/{lv2,vst,vst3/Tunefish4.vst3}
-
-    pushd src/tunefish4/Builds/LinuxMakefile/build
-    cp -r "Tunefish4.lv2" $out/lib/lv2
-    cp -r "Tunefish4.vst3/Contents/x86_64-linux"/* $out/lib/vst3/Tunefish4.vst3
-    cp "Tunefish4.so" $out/lib/vst
-    popd
-
-    runHook postInstall
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://tunefish-synth.com/";
-    description = "Virtual analog synthesizer LV2 plugin";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ orivej ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
deleted file mode 100644
index dcd17d426390..000000000000
--- a/pkgs/applications/display-managers/ly/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  linux-pam,
-  libxcb,
-  makeBinaryWrapper,
-  zig_0_13,
-  callPackage,
-  nixosTests,
-}:
-
-stdenv.mkDerivation {
-  pname = "ly";
-  version = "1.0.3";
-
-  src = fetchFromGitHub {
-    owner = "fairyglade";
-    repo = "ly";
-    rev = "v1.0.3";
-    hash = "sha256-TsEn0kH7j4myjjgwHnbOUmIZjHn8A1d/7IjamoWxpXQ=";
-  };
-
-  nativeBuildInputs = [
-    makeBinaryWrapper
-    zig_0_13.hook
-  ];
-  buildInputs = [
-    libxcb
-    linux-pam
-  ];
-
-  postPatch = ''
-    ln -s ${
-      callPackage ./deps.nix {
-        zig = zig_0_13;
-      }
-    } $ZIG_GLOBAL_CACHE_DIR/p
-  '';
-
-  passthru.tests = { inherit (nixosTests) ly; };
-
-  meta = with lib; {
-    description = "TUI display manager";
-    license = licenses.wtfpl;
-    homepage = "https://github.com/fairyglade/ly";
-    maintainers = [ maintainers.vidister ];
-    platforms = platforms.linux;
-    mainProgram = "ly";
-  };
-}
diff --git a/pkgs/applications/display-managers/ly/deps.nix b/pkgs/applications/display-managers/ly/deps.nix
deleted file mode 100644
index 17a9803b92f2..000000000000
--- a/pkgs/applications/display-managers/ly/deps.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-# generated by zon2nix (https://github.com/Cloudef/zig2nix)
-
-{
-  lib,
-  linkFarm,
-  fetchurl,
-  fetchgit,
-  runCommandLocal,
-  zig,
-  name ? "zig-packages",
-}:
-
-with builtins;
-with lib;
-
-let
-  unpackZigArtifact =
-    { name, artifact }:
-    runCommandLocal name { nativeBuildInputs = [ zig ]; } ''
-      hash="$(zig fetch --global-cache-dir "$TMPDIR" ${artifact})"
-      mv "$TMPDIR/p/$hash" "$out"
-      chmod 755 "$out"
-    '';
-
-  fetchZig =
-    {
-      name,
-      url,
-      hash,
-    }:
-    let
-      artifact = fetchurl { inherit url hash; };
-    in
-    unpackZigArtifact { inherit name artifact; };
-
-  fetchGitZig =
-    {
-      name,
-      url,
-      hash,
-      rev ? throw "rev is required, remove and regenerate the zon2json-lock file",
-    }:
-    let
-      parts = splitString "#" url;
-      url_base = elemAt parts 0;
-      url_without_query = elemAt (splitString "?" url_base) 0;
-    in
-    fetchgit {
-      inherit name rev hash;
-      url = url_without_query;
-      deepClone = false;
-    };
-
-  fetchZigArtifact =
-    {
-      name,
-      url,
-      hash,
-      ...
-    }@args:
-    let
-      parts = splitString "://" url;
-      proto = elemAt parts 0;
-      path = elemAt parts 1;
-      fetcher = {
-        "git+http" = fetchGitZig (
-          args
-          // {
-            url = "http://${path}";
-          }
-        );
-        "git+https" = fetchGitZig (
-          args
-          // {
-            url = "https://${path}";
-          }
-        );
-        http = fetchZig {
-          inherit name hash;
-          url = "http://${path}";
-        };
-        https = fetchZig {
-          inherit name hash;
-          url = "https://${path}";
-        };
-      };
-    in
-    fetcher.${proto};
-in
-linkFarm name [
-  {
-    name = "122062d301a203d003547b414237229b09a7980095061697349f8bef41be9c30266b";
-    path = fetchZigArtifact {
-      name = "clap";
-      url = "https://github.com/Hejsil/zig-clap/archive/refs/tags/0.9.1.tar.gz";
-      hash = "sha256-7qxm/4xb+58MGG+iUzssUtR97OG2dRjAqyS0BAet4HY=";
-    };
-  }
-  {
-    name = "12209b971367b4066d40ecad4728e6fdffc4cc4f19356d424c2de57f5b69ac7a619a";
-    path = fetchZigArtifact {
-      name = "zigini";
-      url = "https://github.com/Kawaii-Ash/zigini/archive/0bba97a12582928e097f4074cc746c43351ba4c8.tar.gz";
-      hash = "sha256-OdaJ5tqmk2MPwaAbpK4HRD/CcQCN+Cjj8U63BqUcFMs=";
-    };
-  }
-  {
-    name = "1220b0979ea9891fa4aeb85748fc42bc4b24039d9c99a4d65d893fb1c83e921efad8";
-    path = fetchZigArtifact {
-      name = "ini";
-      url = "https://github.com/ziglibs/ini/archive/e18d36665905c1e7ba0c1ce3e8780076b33e3002.tar.gz";
-      hash = "sha256-RQ6OPJBqqH7PCL+xiI58JT7vnIo6zbwpLWn+byZO5iM=";
-    };
-  }
-]
diff --git a/pkgs/applications/misc/cardpeek/default.nix b/pkgs/applications/misc/cardpeek/default.nix
deleted file mode 100644
index 84c2f283d035..000000000000
--- a/pkgs/applications/misc/cardpeek/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  autoreconfHook,
-  glib,
-  gtk3,
-  pcsclite,
-  lua5_2,
-  curl,
-  readline,
-}:
-let
-  version = "0.8.4";
-in
-stdenv.mkDerivation {
-  pname = "cardpeek";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "L1L1";
-    repo = "cardpeek";
-    rev = "cardpeek-${version}";
-    sha256 = "1ighpl7nvcvwnsd6r5h5n9p95kclwrq99hq7bry7s53yr57l6588";
-  };
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # replace xcode check and hard-coded PCSC framework path
-    substituteInPlace configure.ac \
-      --replace-fail 'if test ! -e "/Applications/Xcode.app/"; then' 'if test yes != yes; then' \
-      --replace-fail 'PCSC_HEADERS=`ls -d /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/*.sdk/System/Library/Frameworks/PCSC.framework/Versions/Current/Headers/ | sort | head -1`' 'PCSC_HEADERS=$SDKROOT/System/Library/Frameworks/PCSC.framework/Versions/Current/Headers'
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-  ];
-  buildInputs = [
-    glib
-    gtk3
-    lua5_2
-    curl
-    readline
-  ] ++ lib.optional stdenv.hostPlatform.isLinux pcsclite;
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://github.com/L1L1/cardpeek";
-    description = "Tool to read the contents of ISO7816 smart cards";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ embr ];
-    mainProgram = "cardpeek";
-  };
-}
diff --git a/pkgs/applications/misc/databricks-sql-cli/default.nix b/pkgs/applications/misc/databricks-sql-cli/default.nix
deleted file mode 100644
index 8393de6e9999..000000000000
--- a/pkgs/applications/misc/databricks-sql-cli/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "databricks-sql-cli";
-  version = "0.3.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "databricks";
-    repo = "databricks-sql-cli";
-    tag = "v${version}";
-    hash = "sha256-wmwXw1o+pRsRjA7ai9x5o1el7mNBqM6xlGrvw0IqfMo=";
-  };
-
-  nativeBuildInputs = with python3.pkgs; [
-    poetry-core
-  ];
-
-  pythonRelaxDeps = [
-    "pandas"
-    "databricks-sql-connector"
-    "sqlparse"
-    "numpy"
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    cli-helpers
-    click
-    configobj
-    databricks-sql-connector
-    pandas
-    prompt-toolkit
-    pygments
-    sqlparse
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
-
-  meta = with lib; {
-    description = "CLI for querying Databricks SQL";
-    mainProgram = "dbsqlcli";
-    homepage = "https://github.com/databricks/databricks-sql-cli";
-    changelog = "https://github.com/databricks/databricks-sql-cli/releases/tag/v${version}";
-    license = licenses.databricks;
-    maintainers = with maintainers; [ kfollesdal ];
-  };
-}
diff --git a/pkgs/applications/misc/html5validator/default.nix b/pkgs/applications/misc/html5validator/default.nix
deleted file mode 100644
index 8692e4ad735b..000000000000
--- a/pkgs/applications/misc/html5validator/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  openjdk,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "html5validator";
-  version = "0.4.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "svenkreiss";
-    repo = "html5validator";
-    tag = "v${version}";
-    hash = "sha256-yvclqE4+2R9q/UJU9W95U1/xVJeNj+5eKvT6VQel9k8=";
-  };
-
-  propagatedBuildInputs =
-    [
-      openjdk
-    ]
-    ++ (with python3.pkgs; [
-      pyyaml
-    ]);
-
-  nativeCheckInputs = with python3.pkgs; [
-    hacking
-    pytestCheckHook
-  ];
-
-  preCheck = ''
-    export PATH="$PATH:$out/bin";
-  '';
-
-  meta = with lib; {
-    description = "Command line tool that tests files for HTML5 validity";
-    mainProgram = "html5validator";
-    homepage = "https://github.com/svenkreiss/html5validator";
-    changelog = "https://github.com/svenkreiss/html5validator/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ phunehehe ];
-  };
-}
diff --git a/pkgs/applications/misc/nimbo/default.nix b/pkgs/applications/misc/nimbo/default.nix
deleted file mode 100644
index 151393c804b4..000000000000
--- a/pkgs/applications/misc/nimbo/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  installShellFiles,
-  awscli,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "nimbo";
-  version = "0.3.0";
-  disabled = python3.pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    owner = "nimbo-sh";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "YC5T02Sw22Uczufbyts8l99oCQW4lPq0gPMRXCoKsvw=";
-  };
-
-  # Rich + Colorama are added in `propagatedBuildInputs`
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "awscli>=1.19<2.0" "" \
-      --replace "colorama==0.4.3" "" \
-      --replace "rich>=10.1.0" ""
-  '';
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    setuptools
-    boto3
-    requests
-    click
-    pyyaml
-    pydantic
-    rich
-    colorama
-  ];
-
-  # nimbo tests require an AWS instance
-  doCheck = false;
-  pythonImportsCheck = [ "nimbo" ];
-
-  makeWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ awscli ])
-  ];
-
-  postInstall = ''
-    installShellCompletion --cmd nimbo \
-      --zsh <(_NIMBO_COMPLETE=source_zsh $out/bin/nimbo) \
-      --bash <(_NIMBO_COMPLETE=source_bash $out/bin/nimbo) \
-      --fish  <(_NIMBO_COMPLETE=source_fish $out/bin/nimbo)
-  '';
-
-  meta = with lib; {
-    description = "Run machine learning jobs on AWS with a single command";
-    homepage = "https://github.com/nimbo-sh/nimbo";
-    license = licenses.bsl11;
-    maintainers = with maintainers; [ noreferences ];
-  };
-}
diff --git a/pkgs/applications/misc/snagboot/default.nix b/pkgs/applications/misc/snagboot/default.nix
deleted file mode 100644
index 62ee94c756b0..000000000000
--- a/pkgs/applications/misc/snagboot/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3Packages,
-  snagboot,
-  testers,
-  gitUpdater,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "snagboot";
-  version = "2.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "bootlin";
-    repo = "snagboot";
-    tag = "v${version}";
-    hash = "sha256-JXhh+Ed/ZwytNrMwvGw7jaDBvwDQiUKe+gBDezOCHO4=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  pythonRemoveDeps = [
-    "pylibfdt"
-    "swig"
-  ];
-
-  dependencies = with python3Packages; [
-    pyyaml
-    pyusb
-    pyserial
-    tftpy
-    crccheck
-    # pylibfdt
-    # swig
-    packaging
-  ];
-
-  optional-dependencies = with python3Packages; {
-    gui = [ kivy ];
-  };
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    rules="src/snagrecover/50-snagboot.rules"
-    if [ ! -f "$rules" ]; then
-        echo "$rules is missing, must update the Nix file."
-        exit 1
-    fi
-
-    mkdir -p "$out/lib/udev/rules.d"
-    cp "$rules" "$out/lib/udev/rules.d/50-snagboot.rules"
-  '';
-
-  # There are no tests
-  doCheck = false;
-
-  passthru = {
-    updateScript = gitUpdater {
-      rev-prefix = "v";
-      ignoredVersions = ".(rc|beta).*";
-    };
-
-    tests.version = testers.testVersion {
-      package = snagboot;
-      command = "snagrecover --version";
-      version = "v${version}";
-    };
-  };
-
-  meta = {
-    homepage = "https://github.com/bootlin/snagboot";
-    description = "Generic recovery and reflashing tool for embedded platforms";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ otavio ];
-  };
-}
diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
deleted file mode 100644
index 6099d7ac2d46..000000000000
--- a/pkgs/applications/networking/cloudflared/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  callPackage,
-  gitUpdater,
-}:
-
-buildGoModule rec {
-  pname = "cloudflared";
-  version = "2025.4.0";
-
-  src = fetchFromGitHub {
-    owner = "cloudflare";
-    repo = "cloudflared";
-    tag = version;
-    hash = "sha256-PKF7wP/ueLLhV8k3nMUm/c5fkg+7CwRf1oLnx0qbcA0=";
-  };
-
-  vendorHash = null;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.Version=${version}"
-    "-X github.com/cloudflare/cloudflared/cmd/cloudflared/updater.BuiltForPackageManager=nixpkgs"
-  ];
-
-  preCheck = ''
-    # Workaround for: sshgen_test.go:74: mkdir /homeless-shelter/.cloudflared: no such file or directory
-    export HOME="$(mktemp -d)"
-
-    # Workaround for: protocol_test.go:11:
-    #   lookup protocol-v2.argotunnel.com on [::1]:53: read udp [::1]:51876->[::1]:53: read: connection refused
-    substituteInPlace "edgediscovery/protocol_test.go" \
-      --replace "TestProtocolPercentage" "SkipProtocolPercentage"
-
-    # Workaround for: origin_icmp_proxy_test.go:46:
-    #   cannot create ICMPv4 proxy: socket: permission denied nor ICMPv6 proxy: socket: permission denied
-    substituteInPlace "ingress/origin_icmp_proxy_test.go" \
-      --replace "TestICMPRouterEcho" "SkipICMPRouterEcho"
-
-    # Workaround for: origin_icmp_proxy_test.go:110:
-    #   cannot create ICMPv4 proxy: socket: permission denied nor ICMPv6 proxy: socket: permission denied
-    substituteInPlace "ingress/origin_icmp_proxy_test.go" \
-      --replace "TestConcurrentRequestsToSameDst" "SkipConcurrentRequestsToSameDst"
-
-    # Workaround for: origin_icmp_proxy_test.go:242:
-    #   cannot create ICMPv4 proxy: socket: permission denied nor ICMPv6 proxy: socket: permission denied
-    substituteInPlace "ingress/origin_icmp_proxy_test.go" \
-      --replace "TestICMPRouterRejectNotEcho" "SkipICMPRouterRejectNotEcho"
-
-    # Workaround for: origin_icmp_proxy_test.go:108:
-    #   Received unexpected error: cannot create ICMPv4 proxy: Group ID 100 is not between ping group 65534 to 65534 nor ICMPv6 proxy: socket: permission denied
-    substituteInPlace "ingress/origin_icmp_proxy_test.go" \
-      --replace "TestTraceICMPRouterEcho" "SkipTraceICMPRouterEcho"
-
-    # Workaround for: icmp_posix_test.go:28: socket: permission denied
-    substituteInPlace "ingress/icmp_posix_test.go" \
-      --replace "TestFunnelIdleTimeout" "SkipFunnelIdleTimeout"
-
-    # Workaround for: icmp_posix_test.go:88: Received unexpected error: Group ID 100 is not between ping group 65534 to 65534
-    substituteInPlace "ingress/icmp_posix_test.go" \
-      --replace "TestReuseFunnel" "SkipReuseFunnel"
-
-    # Workaround for: manager_test.go:197:
-    #   Should be false
-    substituteInPlace "datagramsession/manager_test.go" \
-      --replace "TestManagerCtxDoneCloseSessions" "SkipManagerCtxDoneCloseSessions"
-  '';
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  passthru = {
-    tests.simple = callPackage ./tests.nix { inherit version; };
-    updateScript = gitUpdater { };
-  };
-
-  meta = with lib; {
-    description = "Cloudflare Tunnel daemon, Cloudflare Access toolkit, and DNS-over-HTTPS client";
-    homepage = "https://www.cloudflare.com/products/tunnel";
-    changelog = "https://github.com/cloudflare/cloudflared/releases/tag/${version}";
-    license = licenses.asl20;
-    platforms = platforms.unix ++ platforms.windows;
-    maintainers = with maintainers; [
-      bbigras
-      enorris
-      thoughtpolice
-      piperswe
-      qjoly
-      wrbbz
-    ];
-    mainProgram = "cloudflared";
-  };
-}
diff --git a/pkgs/applications/networking/cloudflared/tests.nix b/pkgs/applications/networking/cloudflared/tests.nix
deleted file mode 100644
index c1c081c0a503..000000000000
--- a/pkgs/applications/networking/cloudflared/tests.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  version,
-  lib,
-  stdenv,
-  pkgsCross,
-  testers,
-  cloudflared,
-  runCommand,
-  wine,
-  wine64,
-}:
-
-let
-  inherit (stdenv) buildPlatform;
-in
-{
-  version = testers.testVersion {
-    package = cloudflared;
-    command = "cloudflared help";
-  };
-  refuses-to-autoupdate =
-    runCommand "cloudflared-${version}-refuses-to-autoupdate"
-      {
-        nativeBuildInputs = [ cloudflared ];
-      }
-      ''
-        set -e
-        cloudflared update 2>&1 | tee output.txt
-        if ! grep "cloudflared was installed by nixpkgs" output.txt
-        then
-          echo "cloudflared's output didn't contain the package manager name"
-          exit 1
-        fi
-        mkdir $out
-      '';
-}
-// lib.optionalAttrs (buildPlatform.isLinux && (buildPlatform.isi686 || buildPlatform.isx86_64)) {
-  runs-through-wine =
-    runCommand "cloudflared-${version}-runs-through-wine"
-      {
-        nativeBuildInputs = [ wine ];
-        exe = "${pkgsCross.mingw32.cloudflared}/bin/cloudflared.exe";
-      }
-      ''
-        export HOME="$(mktemp -d)"
-        wine $exe help
-        mkdir $out
-      '';
-}
-// lib.optionalAttrs (buildPlatform.isLinux && buildPlatform.isx86_64) {
-  runs-through-wine64 =
-    runCommand "cloudflared-${version}-runs-through-wine64"
-      {
-        nativeBuildInputs = [ wine64 ];
-        exe = "${pkgsCross.mingwW64.cloudflared}/bin/cloudflared.exe";
-      }
-      ''
-        export HOME="$(mktemp -d)"
-        wine64 $exe help
-        mkdir $out
-      '';
-}
diff --git a/pkgs/applications/networking/cluster/tftui/default.nix b/pkgs/applications/networking/cluster/tftui/default.nix
deleted file mode 100644
index dcdc0128c1be..000000000000
--- a/pkgs/applications/networking/cluster/tftui/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  makeWrapper,
-  python3,
-  enableUsageTracking ? false,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "tftui";
-  version = "0.13.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "idoavrah";
-    repo = "terraform-tui";
-    tag = "v${version}";
-    hash = "sha256-xOlPuPVwfVT7jfBJPqZ5FbOs80HE0k2ZqcA+Jcxh9p4=";
-  };
-
-  pythonRelaxDeps = [
-    "textual"
-  ];
-
-  nativeBuildInputs = with python3.pkgs; [
-    makeWrapper
-    poetry-core
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    posthog
-    pyperclip
-    requests
-    rich
-    textual
-  ];
-
-  pythonImportsCheck = [
-    "tftui"
-  ];
-
-  postInstall = lib.optionalString (!enableUsageTracking) ''
-    wrapProgram $out/bin/tftui \
-      --add-flags "--disable-usage-tracking"
-  '';
-
-  meta = with lib; {
-    description = "Textual UI to view and interact with Terraform state";
-    homepage = "https://github.com/idoavrah/terraform-tui";
-    changelog = "https://github.com/idoavrah/terraform-tui/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; teams.bitnomial.members;
-    mainProgram = "tftui";
-  };
-}
diff --git a/pkgs/applications/networking/twtxt/default.nix b/pkgs/applications/networking/twtxt/default.nix
deleted file mode 100644
index 0725ae0b53db..000000000000
--- a/pkgs/applications/networking/twtxt/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "twtxt";
-  version = "1.3.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "buckket";
-    repo = "twtxt";
-    tag = "v${version}";
-    sha256 = "sha256-CbFh1o2Ijinfb8X+h1GP3Tp+8D0D3/Czt/Uatd1B4cw=";
-  };
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  dependencies = with python3.pkgs; [
-    aiohttp
-    click
-    humanize
-    python-dateutil
-    setuptools
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "twtxt" ];
-
-  disabledTests = [
-    # Disable test using relative date and time
-    "test_tweet_relative_datetime"
-  ];
-
-  meta = with lib; {
-    description = "Decentralised, minimalist microblogging service for hackers";
-    homepage = "https://github.com/buckket/twtxt";
-    changelog = "https://github.com/buckket/twtxt/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ siraben ];
-    mainProgram = "twtxt";
-  };
-}
diff --git a/pkgs/applications/science/misc/nextinspace/default.nix b/pkgs/applications/science/misc/nextinspace/default.nix
deleted file mode 100644
index b6e27482ee59..000000000000
--- a/pkgs/applications/science/misc/nextinspace/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "nextinspace";
-  version = "2.0.5";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "not-stirred";
-    repo = pname;
-    tag = "v${version}";
-    hash = "sha256-CrhzCvIA3YAFsWvdemvK1RLMacsM5RtgMjLeiqz5MwY=";
-  };
-
-  nativeBuildInputs = with python3.pkgs; [
-    poetry-core
-  ];
-
-  pythonPath = with python3.pkgs; [
-    requests
-    tzlocal
-    colorama
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytest-lazy-fixture
-    pytestCheckHook
-    requests-mock
-  ];
-
-  pythonImportsCheck = [
-    "nextinspace"
-  ];
-
-  meta = with lib; {
-    description = "Print upcoming space-related events in your terminal";
-    mainProgram = "nextinspace";
-    homepage = "https://github.com/The-Kid-Gid/nextinspace";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ penguwin ];
-  };
-}
diff --git a/pkgs/applications/version-management/gitmux/default.nix b/pkgs/applications/version-management/gitmux/default.nix
deleted file mode 100644
index 4a74e082ca86..000000000000
--- a/pkgs/applications/version-management/gitmux/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  fetchFromGitHub,
-  buildGoModule,
-  lib,
-  testers,
-  git,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "gitmux";
-  version = "0.11.2";
-
-  src = fetchFromGitHub {
-    owner = "arl";
-    repo = "gitmux";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-0Cw98hTg8qPu7BUTBDEgFBOpoCxstPW9HeNXQUUjgGA=";
-  };
-
-  vendorHash = "sha256-PHY020MIuLlC1LqNGyBJRNd7J+SzoHbNMPAil7CKP/M=";
-
-  nativeCheckInputs = [ git ];
-
-  # After bump of Go toolchain to version >1.22, tests fail with:
-  #   vendor/github.com/rogpeppe/go-internal/testscript/exe_go118.go:14:27:
-  #   cannot use nopTestDeps{} (value of struct type nopTestDeps) as testing.testDeps value in argument to testing.MainStart:
-  #   nopTestDeps does not implement testing.testDeps (missing method InitRuntimeCoverage)'.
-  doCheck = false;
-
-  ldflags = [ "-X main.version=${finalAttrs.version}" ];
-
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "gitmux -V";
-  };
-
-  subPackages = [ "." ];
-
-  meta = with lib; {
-    description = "Git in your tmux status bar";
-    homepage = "https://github.com/arl/gitmux";
-    license = licenses.mit;
-    maintainers = with maintainers; [ nialov ];
-    mainProgram = "gitmux";
-  };
-})
diff --git a/pkgs/by-name/al/alembic/package.nix b/pkgs/by-name/al/alembic/package.nix
new file mode 100644
index 000000000000..091edf349412
--- /dev/null
+++ b/pkgs/by-name/al/alembic/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  openexr,
+  hdf5-threadsafe,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "alembic";
+  version = "1.8.8";
+
+  src = fetchFromGitHub {
+    owner = "alembic";
+    repo = "alembic";
+    rev = version;
+    hash = "sha256-R69UYyvLnMwv1JzEQ6S6elvR83Rmvc8acBJwSV/+hCk=";
+  };
+
+  # note: out is unused (but required for outputDoc anyway)
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+    "lib"
+  ];
+
+  # Prevent cycle between bin and dev (only occurs on Darwin for some reason)
+  propagatedBuildOutputs = [ "lib" ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    openexr
+    hdf5-threadsafe
+  ];
+
+  # These flags along with the postPatch step ensure that all artifacts end up
+  # in the correct output without needing to move anything
+  #
+  # - bin: Uses CMAKE_INSTALL_BINDIR (set via CMake setup hooK)
+  # - lib (contains shared libraries): Uses ALEMBIC_LIB_INSTALL_DIR
+  # - dev (headers): Uses CMAKE_INSTALL_PREFIX
+  #   (this works because every other install rule uses an absolute DESTINATION)
+  # - dev (CMake files): Uses ConfigPackageLocation
+
+  cmakeFlags = [
+    "-DUSE_HDF5=ON"
+    "-DUSE_TESTS=ON"
+    "-DALEMBIC_LIB_INSTALL_DIR=${placeholder "lib"}/lib"
+    "-DConfigPackageLocation=${placeholder "dev"}/lib/cmake/Alembic"
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "dev"}"
+    "-DQUIET=ON"
+  ];
+
+  postPatch = ''
+    find bin/ -type f -name CMakeLists.txt -print -exec \
+      sed -i 's/INSTALL(TARGETS \([a-zA-Z ]*\) DESTINATION bin)/INSTALL(TARGETS \1)/' {} \;
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    ctest -j 1
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "Open framework for storing and sharing scene data";
+    homepage = "http://alembic.io/";
+    license = licenses.bsd3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [
+      guibou
+      tmarkus
+    ];
+  };
+}
diff --git a/pkgs/by-name/ar/arrayfire/no-assets.patch b/pkgs/by-name/ar/arrayfire/no-assets.patch
new file mode 100644
index 000000000000..b8820f8aa55b
--- /dev/null
+++ b/pkgs/by-name/ar/arrayfire/no-assets.patch
@@ -0,0 +1,35 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 12d6e557c..cc004555d 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -321,11 +321,6 @@ if(NOT TARGET nonstd::span-lite)
+ 
+ endif()
+ 
+-af_dep_check_and_populate(${assets_prefix}
+-  URI https://github.com/arrayfire/assets.git
+-  REF master
+-)
+-set(ASSETS_DIR ${${assets_prefix}_SOURCE_DIR})
+ 
+ # when crosscompiling use the bin2cpp file from the native bin directory
+ if(CMAKE_CROSSCOMPILING)
+@@ -473,18 +468,6 @@ install(FILES ${ArrayFire_BINARY_DIR}/include/af/version.h
+         DESTINATION "${AF_INSTALL_INC_DIR}/af/"
+         COMPONENT headers)
+ 
+-# install the examples irrespective of the AF_BUILD_EXAMPLES value
+-# only the examples source files are installed, so the installation of these
+-# source files does not depend on AF_BUILD_EXAMPLES
+-# when AF_BUILD_EXAMPLES is OFF, the examples source is installed without
+-# building the example executables
+-install(DIRECTORY examples/ #NOTE The slash at the end is important
+-    DESTINATION ${AF_INSTALL_EXAMPLE_DIR}
+-    COMPONENT examples)
+-
+-install(DIRECTORY ${ASSETS_DIR}/examples/ #NOTE The slash at the end is important
+-    DESTINATION ${AF_INSTALL_EXAMPLE_DIR}
+-    COMPONENT examples)
+ 
+ install(DIRECTORY "${ArrayFire_SOURCE_DIR}/LICENSES/"
+     DESTINATION LICENSES
diff --git a/pkgs/by-name/ar/arrayfire/no-download.patch b/pkgs/by-name/ar/arrayfire/no-download.patch
new file mode 100644
index 000000000000..f7903e74112d
--- /dev/null
+++ b/pkgs/by-name/ar/arrayfire/no-download.patch
@@ -0,0 +1,31 @@
+diff --git a/CMakeModules/AFconfigure_deps_vars.cmake b/CMakeModules/AFconfigure_deps_vars.cmake
+index aac332f5a..e9e711159 100644
+--- a/CMakeModules/AFconfigure_deps_vars.cmake
++++ b/CMakeModules/AFconfigure_deps_vars.cmake
+@@ -94,7 +94,7 @@ macro(af_dep_check_and_populate dep_prefix)
+         URL            ${adcp_args_URI}
+         URL_HASH       ${adcp_args_REF}
+         DOWNLOAD_COMMAND \"\"
+-        UPDATE_DISCONNECTED ON
++        UPDATE_COMMAND \"\"
+         SOURCE_DIR     "${ArrayFire_SOURCE_DIR}/extern/${dep_prefix}-src"
+         BINARY_DIR     "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-build"
+         SUBBUILD_DIR   "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-subbuild"
+@@ -104,7 +104,7 @@ macro(af_dep_check_and_populate dep_prefix)
+         QUIET
+         URL            ${adcp_args_URI}
+         DOWNLOAD_COMMAND \"\"
+-        UPDATE_DISCONNECTED ON
++        UPDATE_COMMAND \"\"
+         SOURCE_DIR     "${ArrayFire_SOURCE_DIR}/extern/${dep_prefix}-src"
+         BINARY_DIR     "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-build"
+         SUBBUILD_DIR   "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-subbuild"
+@@ -116,7 +116,7 @@ macro(af_dep_check_and_populate dep_prefix)
+         GIT_REPOSITORY ${adcp_args_URI}
+         GIT_TAG        ${adcp_args_REF}
+         DOWNLOAD_COMMAND \"\"
+-        UPDATE_DISCONNECTED ON
++        UPDATE_COMMAND \"\"
+         SOURCE_DIR     "${ArrayFire_SOURCE_DIR}/extern/${dep_prefix}-src"
+         BINARY_DIR     "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-build"
+         SUBBUILD_DIR   "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-subbuild"
diff --git a/pkgs/by-name/ar/arrayfire/package.nix b/pkgs/by-name/ar/arrayfire/package.nix
new file mode 100644
index 000000000000..d0259c6016b2
--- /dev/null
+++ b/pkgs/by-name/ar/arrayfire/package.nix
@@ -0,0 +1,250 @@
+{
+  blas,
+  boost,
+  clblast,
+  cmake,
+  config,
+  cudaPackages,
+  fetchFromGitHub,
+  fftw,
+  fftwFloat,
+  fmt_9,
+  forge,
+  freeimage,
+  gtest,
+  lapack,
+  lib,
+  libGL,
+  mesa,
+  ocl-icd,
+  opencl-clhpp,
+  pkg-config,
+  python3,
+  span-lite,
+  stdenv,
+  # NOTE: We disable tests by default, because they cannot be run easily on
+  # non-NixOS systems when either CUDA or OpenCL support is enabled (CUDA and
+  # OpenCL need access to drivers that are installed outside of Nix on
+  # non-NixOS systems).
+  doCheck ? false,
+  cpuSupport ? true,
+  cudaSupport ? config.cudaSupport,
+  # OpenCL needs mesa which is broken on Darwin
+  openclSupport ? !stdenv.hostPlatform.isDarwin,
+  # This argument lets one run CUDA & OpenCL tests on non-NixOS systems by
+  # telling Nix where to find the drivers. If you know the version of the
+  # Nvidia driver that is installed on your system, you can do:
+  #
+  # arrayfire.override {
+  #   nvidiaComputeDrivers =
+  #     callPackage
+  #       (prev.linuxPackages.nvidiaPackages.mkDriver {
+  #         version = cudaVersion; # our driver version
+  #         sha256_64bit = cudaHash; # sha256 of the .run binary
+  #         useGLVND = false;
+  #         useProfiles = false;
+  #         useSettings = false;
+  #         usePersistenced = false;
+  #         ...
+  #       })
+  #       { libsOnly = true; };
+  # }
+  nvidiaComputeDrivers ? null,
+  fetchpatch,
+}:
+
+# ArrayFire compiles with 64-bit BLAS, but some tests segfault or throw
+# exceptions, which means that it isn't really supported yet...
+assert blas.isILP64 == false;
+
+stdenv.mkDerivation rec {
+  pname = "arrayfire";
+  version = "3.9.0";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v3.9.0";
+    hash = "sha256-80fxdkaeAQ5u0X/UGPaI/900cdkZ/vXNcOn5tkZ+C3Y=";
+  };
+
+  # We cannot use the clfft from Nixpkgs because ArrayFire maintain a fork
+  # of clfft where they've modified the CMake build system, and the
+  # CMakeLists.txt of ArrayFire assumes that we're using that fork.
+  #
+  # This can be removed once ArrayFire upstream their changes.
+  clfft = fetchFromGitHub {
+    owner = pname;
+    repo = "clfft";
+    rev = "760096b37dcc4f18ccd1aac53f3501a83b83449c";
+    sha256 = "sha256-vJo1YfC2AJIbbRj/zTfcOUmi0Oj9v64NfA9MfK8ecoY=";
+  };
+  glad = fetchFromGitHub {
+    owner = pname;
+    repo = "glad";
+    rev = "ef8c5508e72456b714820c98e034d9a55b970650";
+    sha256 = "sha256-u9Vec7XLhE3xW9vzM7uuf+b18wZsh/VMtGbB6nMVlno=";
+  };
+  threads = fetchFromGitHub {
+    owner = pname;
+    repo = "threads";
+    rev = "4d4a4f0384d1ac2f25b2c4fc1d57b9e25f4d6818";
+    sha256 = "sha256-qqsT9woJDtQvzuV323OYXm68pExygYs/+zZNmg2sN34=";
+  };
+  test-data = fetchFromGitHub {
+    owner = pname;
+    repo = "arrayfire-data";
+    rev = "a5f533d7b864a4d8f0dd7c9aaad5ff06018c4867";
+    sha256 = "sha256-AWzhsrDXyZrQN2bd0Ng/XlE8v02x7QWTiFTyaAuRXSw=";
+  };
+  # ArrayFire fails to compile with newer versions of spdlog, so we can't use
+  # the one in Nixpkgs. Once they upgrade, we can switch to using spdlog from
+  # Nixpkgs.
+  spdlog = fetchFromGitHub {
+    owner = "gabime";
+    repo = "spdlog";
+    rev = "v1.9.2";
+    hash = "sha256-GSUdHtvV/97RyDKy8i+ticnSlQCubGGWHg4Oo+YAr8Y=";
+  };
+
+  cmakeFlags =
+    [
+      "-DBUILD_TESTING=ON"
+      # We do not build examples, because building tests already takes long enough...
+      "-DAF_BUILD_EXAMPLES=OFF"
+      # No need to build forge, because it's a separate package
+      "-DAF_BUILD_FORGE=OFF"
+      "-DAF_COMPUTE_LIBRARY='FFTW/LAPACK/BLAS'"
+      # Prevent ArrayFire from trying to download some matrices from the Internet
+      "-DAF_TEST_WITH_MTX_FILES=OFF"
+      # Have to use the header-only version, because we're not using the version
+      # from Nixpkgs. Otherwise, libaf.so won't be able to find the shared
+      # library, because ArrayFire's CMake files do not run the install step of
+      # spdlog.
+      "-DAF_WITH_SPDLOG_HEADER_ONLY=ON"
+      (if cpuSupport then "-DAF_BUILD_CPU=ON" else "-DAF_BUILD_CPU=OFF")
+      (if openclSupport then "-DAF_BUILD_OPENCL=ON" else "-DAF_BUILD_OPENCL=OFF")
+      (if cudaSupport then "-DAF_BUILD_CUDA=ON" else "-DAF_BUILD_CUDA=OFF")
+    ]
+    ++ lib.optionals cudaSupport [
+      # ArrayFire use deprecated FindCUDA in their CMake files, so we help CMake
+      # locate cudatoolkit.
+      "-DCUDA_LIBRARIES_PATH=${cudaPackages.cudatoolkit}/lib"
+    ];
+
+  # ArrayFire have a repo with assets for the examples. Since we don't build
+  # the examples anyway, remove the dependency on assets.
+  patches = [
+    ./no-assets.patch
+    ./no-download.patch
+    # Fix for newer opencl-clhpp. Remove with the next release.
+    (fetchpatch {
+      url = "https://github.com/arrayfire/arrayfire/pull/3562.patch";
+      hash = "sha256-AdWlpcRTn9waNAaVpZfK6sJ/xBQLiBC4nBeEYiGNN50";
+    })
+  ];
+
+  postPatch = ''
+    mkdir -p ./extern/af_glad-src
+    mkdir -p ./extern/af_threads-src
+    mkdir -p ./extern/af_test_data-src
+    mkdir -p ./extern/ocl_clfft-src
+    mkdir -p ./extern/spdlog-src
+    cp -R --no-preserve=mode,ownership ${glad}/* ./extern/af_glad-src/
+    cp -R --no-preserve=mode,ownership ${threads}/* ./extern/af_threads-src/
+    cp -R --no-preserve=mode,ownership ${test-data}/* ./extern/af_test_data-src/
+    cp -R --no-preserve=mode,ownership ${clfft}/* ./extern/ocl_clfft-src/
+    cp -R --no-preserve=mode,ownership ${spdlog}/* ./extern/spdlog-src/
+
+    # libaf.so (the unified backend) tries to load the right shared library at
+    # runtime, and the search paths are hard-coded... We tweak them to point to
+    # the installation directory in the Nix store.
+    substituteInPlace src/api/unified/symbol_manager.cpp \
+      --replace '"/opt/arrayfire-3/lib/",' \
+                "\"$out/lib/\", \"/opt/arrayfire-3/lib/\","
+  '';
+
+  inherit doCheck;
+  checkPhase =
+    let
+      LD_LIBRARY_PATH = builtins.concatStringsSep ":" (
+        [
+          "${forge}/lib"
+          "${freeimage}/lib"
+        ]
+        ++ lib.optional cudaSupport "${cudaPackages.cudatoolkit}/lib64"
+        # On non-NixOS systems, help the tests find Nvidia drivers
+        ++ lib.optional (nvidiaComputeDrivers != null) "${nvidiaComputeDrivers}/lib"
+      );
+      ctestFlags = builtins.concatStringsSep " " (
+        # We have to run with "-j1" otherwise various segfaults occur on non-NixOS systems.
+        [
+          "--output-on-errors"
+          "-j1"
+        ]
+        # See https://github.com/arrayfire/arrayfire/issues/3484
+        ++ lib.optional openclSupport "-E '(inverse_dense|cholesky_dense)'"
+      );
+    in
+    ''
+      export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}
+    ''
+    +
+      # On non-NixOS systems, help the tests find Nvidia drivers
+      lib.optionalString (openclSupport && nvidiaComputeDrivers != null) ''
+        export OCL_ICD_VENDORS=${nvidiaComputeDrivers}/etc/OpenCL/vendors
+      ''
+    + ''
+      # Note: for debugging, enable AF_TRACE=all
+      AF_PRINT_ERRORS=1 ctest ${ctestFlags}
+    '';
+
+  buildInputs =
+    [
+      blas
+      boost.dev
+      boost.out
+      clblast
+      fftw
+      fftwFloat
+      # We need fmt_9 because ArrayFire fails to compile with newer versions.
+      fmt_9
+      forge
+      freeimage
+      gtest
+      lapack
+      libGL
+      ocl-icd
+      opencl-clhpp
+      span-lite
+    ]
+    ++ lib.optionals cudaSupport [
+      cudaPackages.cudatoolkit
+      cudaPackages.cudnn
+      cudaPackages.cuda_cccl
+    ]
+    ++ lib.optionals openclSupport [
+      mesa
+    ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+  ];
+
+  meta = with lib; {
+    description = "General-purpose library for parallel and massively-parallel computations";
+    longDescription = ''
+      A general-purpose library that simplifies the process of developing software that targets parallel and massively-parallel architectures including CPUs, GPUs, and other hardware acceleration devices.";
+    '';
+    license = licenses.bsd3;
+    homepage = "https://arrayfire.com/";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      chessai
+      twesterhout
+    ];
+    broken = true;
+  };
+}
diff --git a/pkgs/by-name/ca/cardpeek/package.nix b/pkgs/by-name/ca/cardpeek/package.nix
new file mode 100644
index 000000000000..84c2f283d035
--- /dev/null
+++ b/pkgs/by-name/ca/cardpeek/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  autoreconfHook,
+  glib,
+  gtk3,
+  pcsclite,
+  lua5_2,
+  curl,
+  readline,
+}:
+let
+  version = "0.8.4";
+in
+stdenv.mkDerivation {
+  pname = "cardpeek";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "L1L1";
+    repo = "cardpeek";
+    rev = "cardpeek-${version}";
+    sha256 = "1ighpl7nvcvwnsd6r5h5n9p95kclwrq99hq7bry7s53yr57l6588";
+  };
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # replace xcode check and hard-coded PCSC framework path
+    substituteInPlace configure.ac \
+      --replace-fail 'if test ! -e "/Applications/Xcode.app/"; then' 'if test yes != yes; then' \
+      --replace-fail 'PCSC_HEADERS=`ls -d /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/*.sdk/System/Library/Frameworks/PCSC.framework/Versions/Current/Headers/ | sort | head -1`' 'PCSC_HEADERS=$SDKROOT/System/Library/Frameworks/PCSC.framework/Versions/Current/Headers'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+  buildInputs = [
+    glib
+    gtk3
+    lua5_2
+    curl
+    readline
+  ] ++ lib.optional stdenv.hostPlatform.isLinux pcsclite;
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://github.com/L1L1/cardpeek";
+    description = "Tool to read the contents of ISO7816 smart cards";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ embr ];
+    mainProgram = "cardpeek";
+  };
+}
diff --git a/pkgs/by-name/ca/cargo-vet/package.nix b/pkgs/by-name/ca/cargo-vet/package.nix
new file mode 100644
index 000000000000..25bde7e2bbd2
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-vet/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-vet";
+  version = "0.10.1";
+
+  src = fetchFromGitHub {
+    owner = "mozilla";
+    repo = "cargo-vet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HSEhFCcdC79OA8MP73De+iLIjcr1XMHxfJ9a1Q3JJYI=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-+X6DLxWPWMcGzJMVZAj3C5P5MyywIb4ml0Jsyo9/uAE=";
+
+  # the test_project tests require internet access
+  checkFlags = [ "--skip=test_project" ];
+
+  meta = {
+    description = "Tool to help projects ensure that third-party Rust dependencies have been audited by a trusted source";
+    mainProgram = "cargo-vet";
+    homepage = "https://mozilla.github.io/cargo-vet";
+    license = with lib.licenses; [
+      asl20 # or
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      figsoda
+      jk
+      matthiasbeyer
+    ];
+  };
+})
diff --git a/pkgs/by-name/ca/catcli/package.nix b/pkgs/by-name/ca/catcli/package.nix
new file mode 100644
index 000000000000..2e330b671508
--- /dev/null
+++ b/pkgs/by-name/ca/catcli/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "catcli";
+  version = "1.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "deadc0de6";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-dAt9NysH3q5YC+vO9XTnapBxFZmC4vWwJ8SxT9CzCQE=";
+  };
+
+  postPatch = "patchShebangs . ";
+
+  propagatedBuildInputs = with python3.pkgs; [
+    anytree
+    docopt
+    fusepy
+    pyfzf
+    types-docopt
+    cmd2
+    natsort
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Command line catalog tool for your offline data";
+    mainProgram = "catcli";
+    homepage = "https://github.com/deadc0de6/catcli";
+    changelog = "https://github.com/deadc0de6/catcli/releases/tag/v${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ petersjt014 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/cl/cloudflared/package.nix b/pkgs/by-name/cl/cloudflared/package.nix
new file mode 100644
index 000000000000..6099d7ac2d46
--- /dev/null
+++ b/pkgs/by-name/cl/cloudflared/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  callPackage,
+  gitUpdater,
+}:
+
+buildGoModule rec {
+  pname = "cloudflared";
+  version = "2025.4.0";
+
+  src = fetchFromGitHub {
+    owner = "cloudflare";
+    repo = "cloudflared";
+    tag = version;
+    hash = "sha256-PKF7wP/ueLLhV8k3nMUm/c5fkg+7CwRf1oLnx0qbcA0=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${version}"
+    "-X github.com/cloudflare/cloudflared/cmd/cloudflared/updater.BuiltForPackageManager=nixpkgs"
+  ];
+
+  preCheck = ''
+    # Workaround for: sshgen_test.go:74: mkdir /homeless-shelter/.cloudflared: no such file or directory
+    export HOME="$(mktemp -d)"
+
+    # Workaround for: protocol_test.go:11:
+    #   lookup protocol-v2.argotunnel.com on [::1]:53: read udp [::1]:51876->[::1]:53: read: connection refused
+    substituteInPlace "edgediscovery/protocol_test.go" \
+      --replace "TestProtocolPercentage" "SkipProtocolPercentage"
+
+    # Workaround for: origin_icmp_proxy_test.go:46:
+    #   cannot create ICMPv4 proxy: socket: permission denied nor ICMPv6 proxy: socket: permission denied
+    substituteInPlace "ingress/origin_icmp_proxy_test.go" \
+      --replace "TestICMPRouterEcho" "SkipICMPRouterEcho"
+
+    # Workaround for: origin_icmp_proxy_test.go:110:
+    #   cannot create ICMPv4 proxy: socket: permission denied nor ICMPv6 proxy: socket: permission denied
+    substituteInPlace "ingress/origin_icmp_proxy_test.go" \
+      --replace "TestConcurrentRequestsToSameDst" "SkipConcurrentRequestsToSameDst"
+
+    # Workaround for: origin_icmp_proxy_test.go:242:
+    #   cannot create ICMPv4 proxy: socket: permission denied nor ICMPv6 proxy: socket: permission denied
+    substituteInPlace "ingress/origin_icmp_proxy_test.go" \
+      --replace "TestICMPRouterRejectNotEcho" "SkipICMPRouterRejectNotEcho"
+
+    # Workaround for: origin_icmp_proxy_test.go:108:
+    #   Received unexpected error: cannot create ICMPv4 proxy: Group ID 100 is not between ping group 65534 to 65534 nor ICMPv6 proxy: socket: permission denied
+    substituteInPlace "ingress/origin_icmp_proxy_test.go" \
+      --replace "TestTraceICMPRouterEcho" "SkipTraceICMPRouterEcho"
+
+    # Workaround for: icmp_posix_test.go:28: socket: permission denied
+    substituteInPlace "ingress/icmp_posix_test.go" \
+      --replace "TestFunnelIdleTimeout" "SkipFunnelIdleTimeout"
+
+    # Workaround for: icmp_posix_test.go:88: Received unexpected error: Group ID 100 is not between ping group 65534 to 65534
+    substituteInPlace "ingress/icmp_posix_test.go" \
+      --replace "TestReuseFunnel" "SkipReuseFunnel"
+
+    # Workaround for: manager_test.go:197:
+    #   Should be false
+    substituteInPlace "datagramsession/manager_test.go" \
+      --replace "TestManagerCtxDoneCloseSessions" "SkipManagerCtxDoneCloseSessions"
+  '';
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  passthru = {
+    tests.simple = callPackage ./tests.nix { inherit version; };
+    updateScript = gitUpdater { };
+  };
+
+  meta = with lib; {
+    description = "Cloudflare Tunnel daemon, Cloudflare Access toolkit, and DNS-over-HTTPS client";
+    homepage = "https://www.cloudflare.com/products/tunnel";
+    changelog = "https://github.com/cloudflare/cloudflared/releases/tag/${version}";
+    license = licenses.asl20;
+    platforms = platforms.unix ++ platforms.windows;
+    maintainers = with maintainers; [
+      bbigras
+      enorris
+      thoughtpolice
+      piperswe
+      qjoly
+      wrbbz
+    ];
+    mainProgram = "cloudflared";
+  };
+}
diff --git a/pkgs/by-name/cl/cloudflared/tests.nix b/pkgs/by-name/cl/cloudflared/tests.nix
new file mode 100644
index 000000000000..c1c081c0a503
--- /dev/null
+++ b/pkgs/by-name/cl/cloudflared/tests.nix
@@ -0,0 +1,62 @@
+{
+  version,
+  lib,
+  stdenv,
+  pkgsCross,
+  testers,
+  cloudflared,
+  runCommand,
+  wine,
+  wine64,
+}:
+
+let
+  inherit (stdenv) buildPlatform;
+in
+{
+  version = testers.testVersion {
+    package = cloudflared;
+    command = "cloudflared help";
+  };
+  refuses-to-autoupdate =
+    runCommand "cloudflared-${version}-refuses-to-autoupdate"
+      {
+        nativeBuildInputs = [ cloudflared ];
+      }
+      ''
+        set -e
+        cloudflared update 2>&1 | tee output.txt
+        if ! grep "cloudflared was installed by nixpkgs" output.txt
+        then
+          echo "cloudflared's output didn't contain the package manager name"
+          exit 1
+        fi
+        mkdir $out
+      '';
+}
+// lib.optionalAttrs (buildPlatform.isLinux && (buildPlatform.isi686 || buildPlatform.isx86_64)) {
+  runs-through-wine =
+    runCommand "cloudflared-${version}-runs-through-wine"
+      {
+        nativeBuildInputs = [ wine ];
+        exe = "${pkgsCross.mingw32.cloudflared}/bin/cloudflared.exe";
+      }
+      ''
+        export HOME="$(mktemp -d)"
+        wine $exe help
+        mkdir $out
+      '';
+}
+// lib.optionalAttrs (buildPlatform.isLinux && buildPlatform.isx86_64) {
+  runs-through-wine64 =
+    runCommand "cloudflared-${version}-runs-through-wine64"
+      {
+        nativeBuildInputs = [ wine64 ];
+        exe = "${pkgsCross.mingwW64.cloudflared}/bin/cloudflared.exe";
+      }
+      ''
+        export HOME="$(mktemp -d)"
+        wine64 $exe help
+        mkdir $out
+      '';
+}
diff --git a/pkgs/by-name/da/databricks-sql-cli/package.nix b/pkgs/by-name/da/databricks-sql-cli/package.nix
new file mode 100644
index 000000000000..8393de6e9999
--- /dev/null
+++ b/pkgs/by-name/da/databricks-sql-cli/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "databricks-sql-cli";
+  version = "0.3.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "databricks";
+    repo = "databricks-sql-cli";
+    tag = "v${version}";
+    hash = "sha256-wmwXw1o+pRsRjA7ai9x5o1el7mNBqM6xlGrvw0IqfMo=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [
+    poetry-core
+  ];
+
+  pythonRelaxDeps = [
+    "pandas"
+    "databricks-sql-connector"
+    "sqlparse"
+    "numpy"
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    cli-helpers
+    click
+    configobj
+    databricks-sql-connector
+    pandas
+    prompt-toolkit
+    pygments
+    sqlparse
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "CLI for querying Databricks SQL";
+    mainProgram = "dbsqlcli";
+    homepage = "https://github.com/databricks/databricks-sql-cli";
+    changelog = "https://github.com/databricks/databricks-sql-cli/releases/tag/v${version}";
+    license = licenses.databricks;
+    maintainers = with maintainers; [ kfollesdal ];
+  };
+}
diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix
new file mode 100644
index 000000000000..ef2584ab99e9
--- /dev/null
+++ b/pkgs/by-name/de/devpi-client/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  devpi-server,
+  git,
+  glibcLocales,
+  python3,
+  fetchPypi,
+  nix-update-script,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "devpi-client";
+  version = "7.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "devpi-client";
+    inherit version;
+    hash = "sha256-wUM2hFjDh4unvuah2bQY4uZZVxo4VmFPWNdriigmnXs=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+    setuptools-changelog-shortener
+  ];
+
+  buildInputs = [ glibcLocales ];
+
+  dependencies = with python3.pkgs; [
+    build
+    check-manifest
+    devpi-common
+    iniconfig
+    pkginfo
+    pluggy
+    platformdirs
+  ];
+
+  nativeCheckInputs =
+    [
+      devpi-server
+      git
+    ]
+    ++ (with python3.pkgs; [
+      mercurial
+      mock
+      pypitoken
+      pytestCheckHook
+      sphinx
+      virtualenv
+      webtest
+      wheel
+    ]);
+
+  preCheck = ''
+    export HOME=$(mktemp -d);
+  '';
+
+  pytestFlagsArray = [
+    # --fast skips tests which try to start a devpi-server improperly
+    "--fast"
+  ];
+
+  LC_ALL = "en_US.UTF-8";
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "devpi" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Client for devpi, a pypi index server and packaging meta tool";
+    homepage = "http://doc.devpi.net";
+    changelog = "https://github.com/devpi/devpi/blob/client-${version}/client/CHANGELOG";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      lewo
+      makefu
+    ];
+    mainProgram = "devpi";
+  };
+}
diff --git a/pkgs/by-name/ea/easyabc/hardcoded-paths.patch b/pkgs/by-name/ea/easyabc/hardcoded-paths.patch
new file mode 100644
index 000000000000..e3ac1e58d7a9
--- /dev/null
+++ b/pkgs/by-name/ea/easyabc/hardcoded-paths.patch
@@ -0,0 +1,43 @@
+---
+ easy_abc.py   | 4 ++++
+ fluidsynth.py | 2 ++
+ 2 files changed, 6 insertions(+)
+
+diff --git a/easy_abc.py b/easy_abc.py
+index 5be3e6a..40c999a 100644
+--- a/easy_abc.py
++++ b/easy_abc.py
+@@ -3960,6 +3960,8 @@ class MainFrame(wx.Frame):
+         else:
+             default_soundfont_path = '/usr/share/sounds/sf2/FluidR3_GM.sf2'
+
++        default_soundfont_path = '@soundfont@'
++
+         soundfont_path = settings.get('soundfont_path', default_soundfont_path)
+         self.uses_fluidsynth = False
+         if fluidsynth_available and soundfont_path and os.path.exists(soundfont_path):
+@@ -8367,6 +8369,8 @@ class MainFrame(wx.Frame):
+                 gs_path = '/usr/bin/pstopdf'
+                 settings['gs_path'] = gs_path
+
++            settings['gs_path'] = '@ghostscript@'
++
+         # 1.3.6.1 [SS] 2015-01-12 2015-01-22
+         gs_path = settings['gs_path'] #eliminate trailing \n
+         if gs_path and (os.path.exists(gs_path) == False):
+diff --git a/fluidsynth.py b/fluidsynth.py
+index 529ebbf..b5d9377 100644
+--- a/fluidsynth.py
++++ b/fluidsynth.py
+@@ -44,6 +44,8 @@ if platform.system() == 'Windows':
+ else:
+     lib_locations = ['./libfluidsynth.so.3', 'libfluidsynth.so.3', './libfluidsynth.so.2', 'libfluidsynth.so.2']
+
++lib_locations = ['@fluidsynth@']
++
+ i = 0
+ while i < len(lib_locations):
+     try:
+--
+2.38.5
+
diff --git a/pkgs/by-name/ea/easyabc/package.nix b/pkgs/by-name/ea/easyabc/package.nix
new file mode 100644
index 000000000000..c04a26d20483
--- /dev/null
+++ b/pkgs/by-name/ea/easyabc/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  fetchFromGitHub,
+  replaceVars,
+  python3,
+  fluidsynth,
+  soundfont-fluid,
+  wrapGAppsHook3,
+  abcmidi,
+  abcm2ps,
+  ghostscript,
+}:
+
+python3.pkgs.buildPythonApplication {
+  pname = "easyabc";
+  version = "1.3.8.7-unstable-2025-01-12";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "jwdj";
+    repo = "easyabc";
+    rev = "2cfa74d138d485523cae9b889186add3a249f2e4";
+    hash = "sha256-96Rh7hFWITIC62vs0bUtatDDgJ27UdZYhku8uqJBJew=";
+  };
+
+  patches = [
+    (replaceVars ./hardcoded-paths.patch {
+      fluidsynth = "${fluidsynth}/lib/libfluidsynth.so";
+      soundfont = "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2";
+      ghostscript = "${ghostscript}/bin/gs";
+    })
+  ];
+
+  nativeBuildInputs = [ wrapGAppsHook3 ];
+
+  dependencies = with python3.pkgs; [
+    cx-freeze
+    wxpython
+    pygame
+    pyparsing
+  ];
+
+  # apparently setup.py only supports Windows and Darwin
+  # everything is very non-standard in this project
+  dontBuild = true;
+
+  # https://discourse.nixos.org/t/packaging-mcomix3-python-gtk-missing-gsettings-schemas-issue/10190/2
+  strictDeps = false;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/easyabc
+    mv * $out/share/easyabc
+
+    ln -s ${abcmidi}/bin/abc2midi $out/share/easyabc/bin/abc2midi
+    ln -s ${abcmidi}/bin/midi2abc $out/share/easyabc/bin/midi2abc
+    ln -s ${abcmidi}/bin/abc2abc $out/share/easyabc/bin/abc2abc
+    ln -s ${abcm2ps}/bin/abcm2ps $out/share/easyabc/bin/abcm2ps
+
+    makeWrapper ${python3.interpreter} $out/bin/easyabc \
+      --set PYTHONPATH "$PYTHONPATH:$out/share/easyabc" \
+      --add-flags "-O $out/share/easyabc/easy_abc.py"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "ABC music notation editor";
+    mainProgram = "easyabc";
+    homepage = "https://easyabc.sourceforge.net/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ mausch ];
+  };
+}
diff --git a/pkgs/by-name/ec/ecryptfs/package.nix b/pkgs/by-name/ec/ecryptfs/package.nix
new file mode 100644
index 000000000000..2d94a4a27ba3
--- /dev/null
+++ b/pkgs/by-name/ec/ecryptfs/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  perl,
+  util-linux,
+  keyutils,
+  nss,
+  nspr,
+  python2,
+  pam,
+  enablePython ? false,
+  intltool,
+  makeWrapper,
+  coreutils,
+  bash,
+  gettext,
+  cryptsetup,
+  lvm2,
+  rsync,
+  which,
+  lsof,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ecryptfs";
+  version = "111";
+
+  src = fetchurl {
+    url = "https://launchpad.net/ecryptfs/trunk/${version}/+download/ecryptfs-utils_${version}.orig.tar.gz";
+    sha256 = "0zwq19siiwf09h7lwa7n7mgmrr8cxifp45lmwgcfr8c1gviv6b0i";
+  };
+
+  # TODO: replace wrapperDir below with from <nixos> config.security.wrapperDir;
+  wrapperDir = "/run/wrappers/bin";
+
+  postPatch = ''
+    FILES="$(grep -r '/bin/sh' src/utils -l; find src -name \*.c)"
+    for file in $FILES; do
+      substituteInPlace "$file" \
+        --replace /bin/mount ${util-linux}/bin/mount \
+        --replace /bin/umount ${util-linux}/bin/umount \
+        --replace /sbin/mount.ecryptfs_private ${wrapperDir}/mount.ecryptfs_private \
+        --replace /sbin/umount.ecryptfs_private ${wrapperDir}/umount.ecryptfs_private \
+        --replace /sbin/mount.ecryptfs $out/sbin/mount.ecryptfs \
+        --replace /sbin/umount.ecryptfs $out/sbin/umount.ecryptfs \
+        --replace /usr/bin/ecryptfs-rewrite-file $out/bin/ecryptfs-rewrite-file \
+        --replace /usr/bin/ecryptfs-mount-private $out/bin/ecryptfs-mount-private \
+        --replace /usr/bin/ecryptfs-setup-private $out/bin/ecryptfs-setup-private \
+        --replace /sbin/cryptsetup ${cryptsetup}/sbin/cryptsetup \
+        --replace /sbin/dmsetup ${lvm2}/sbin/dmsetup \
+        --replace /sbin/unix_chkpwd ${wrapperDir}/unix_chkpwd \
+        --replace /bin/bash ${bash}/bin/bash
+    done
+  '';
+
+  configureFlags = [ " --disable-openssl" ] ++ lib.optionals (!enablePython) [ "--disable-pywrap" ];
+
+  nativeBuildInputs =
+    [
+      pkg-config
+      makeWrapper
+      intltool
+    ]
+    # if python2 support is requested, it is needed at builtime as well as runtime.
+    ++ lib.optionals (enablePython) [ python2 ];
+  buildInputs = [
+    perl
+    nss
+    nspr
+    pam
+  ] ++ lib.optionals (enablePython) [ python2 ];
+  propagatedBuildInputs = [
+    coreutils
+    gettext
+    cryptsetup
+    lvm2
+    rsync
+    keyutils
+    which
+  ];
+
+  postInstall = ''
+    FILES="$(grep -r '/bin/sh' $out/bin -l)"
+    for file in $FILES; do
+      wrapProgram $file \
+        --prefix PATH ":" "${coreutils}/bin" \
+        --prefix PATH ":" "${gettext}/bin" \
+        --prefix PATH ":" "${rsync}/bin" \
+        --prefix PATH ":" "${keyutils}/bin" \
+        --prefix PATH ":" "${which}/bin" \
+        --prefix PATH ":" "${lsof}/bin" \
+        --prefix PATH ":" "$out/bin"
+    done
+  '';
+
+  passthru.tests = { inherit (nixosTests) ecryptfs; };
+
+  meta = with lib; {
+    description = "Enterprise-class stacked cryptographic filesystem";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ obadz ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/gi/gitmux/package.nix b/pkgs/by-name/gi/gitmux/package.nix
new file mode 100644
index 000000000000..4a74e082ca86
--- /dev/null
+++ b/pkgs/by-name/gi/gitmux/package.nix
@@ -0,0 +1,46 @@
+{
+  fetchFromGitHub,
+  buildGoModule,
+  lib,
+  testers,
+  git,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gitmux";
+  version = "0.11.2";
+
+  src = fetchFromGitHub {
+    owner = "arl";
+    repo = "gitmux";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-0Cw98hTg8qPu7BUTBDEgFBOpoCxstPW9HeNXQUUjgGA=";
+  };
+
+  vendorHash = "sha256-PHY020MIuLlC1LqNGyBJRNd7J+SzoHbNMPAil7CKP/M=";
+
+  nativeCheckInputs = [ git ];
+
+  # After bump of Go toolchain to version >1.22, tests fail with:
+  #   vendor/github.com/rogpeppe/go-internal/testscript/exe_go118.go:14:27:
+  #   cannot use nopTestDeps{} (value of struct type nopTestDeps) as testing.testDeps value in argument to testing.MainStart:
+  #   nopTestDeps does not implement testing.testDeps (missing method InitRuntimeCoverage)'.
+  doCheck = false;
+
+  ldflags = [ "-X main.version=${finalAttrs.version}" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "gitmux -V";
+  };
+
+  subPackages = [ "." ];
+
+  meta = with lib; {
+    description = "Git in your tmux status bar";
+    homepage = "https://github.com/arl/gitmux";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nialov ];
+    mainProgram = "gitmux";
+  };
+})
diff --git a/pkgs/by-name/gs/gshogi/package.nix b/pkgs/by-name/gs/gshogi/package.nix
new file mode 100644
index 000000000000..3fdd60a5fa2c
--- /dev/null
+++ b/pkgs/by-name/gs/gshogi/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  gobject-introspection,
+  gtk3,
+  python3,
+  wrapGAppsHook3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "gshogi";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "johncheetham";
+    repo = "gshogi";
+    rev = "v${version}";
+    hash = "sha256-EPOIYPSFAhilxuZeYfuZ4Cd29ReJs/E4KNF5/lyzbxs=";
+  };
+
+  doCheck = false; # no tests available
+
+  buildInputs = [
+    gtk3
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pygobject3
+    pycairo
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = with lib; {
+    homepage = "http://johncheetham.com/projects/gshogi/";
+    description = "Graphical implementation of the Shogi board game, also known as Japanese Chess";
+    mainProgram = "gshogi";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.ciil ];
+  };
+}
diff --git a/pkgs/by-name/ht/html5validator/package.nix b/pkgs/by-name/ht/html5validator/package.nix
new file mode 100644
index 000000000000..8692e4ad735b
--- /dev/null
+++ b/pkgs/by-name/ht/html5validator/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  openjdk,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "html5validator";
+  version = "0.4.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "svenkreiss";
+    repo = "html5validator";
+    tag = "v${version}";
+    hash = "sha256-yvclqE4+2R9q/UJU9W95U1/xVJeNj+5eKvT6VQel9k8=";
+  };
+
+  propagatedBuildInputs =
+    [
+      openjdk
+    ]
+    ++ (with python3.pkgs; [
+      pyyaml
+    ]);
+
+  nativeCheckInputs = with python3.pkgs; [
+    hacking
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export PATH="$PATH:$out/bin";
+  '';
+
+  meta = with lib; {
+    description = "Command line tool that tests files for HTML5 validity";
+    mainProgram = "html5validator";
+    homepage = "https://github.com/svenkreiss/html5validator";
+    changelog = "https://github.com/svenkreiss/html5validator/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ phunehehe ];
+  };
+}
diff --git a/pkgs/by-name/li/libepoxy/libgl-path.patch b/pkgs/by-name/li/libepoxy/libgl-path.patch
new file mode 100644
index 000000000000..8f38ee27174b
--- /dev/null
+++ b/pkgs/by-name/li/libepoxy/libgl-path.patch
@@ -0,0 +1,24 @@
+diff --git a/src/dispatch_common.c b/src/dispatch_common.c
+index b3e4f5f..303e8f5 100644
+--- a/src/dispatch_common.c
++++ b/src/dispatch_common.c
+@@ -310,6 +310,19 @@ get_dlopen_handle(void **handle, const char *lib_name, bool exit_on_fail, bool l
+             flags |= RTLD_NOLOAD;
+ 
+         *handle = dlopen(lib_name, flags);
++#ifdef LIBGL_PATH
++        if (!*handle) {
++          char pathbuf[sizeof(LIBGL_PATH) + 1 + 1024 + 1];
++          int l = snprintf(pathbuf, sizeof(pathbuf), "%s/%s", LIBGL_PATH, lib_name);
++          if (l < 0 || l >= sizeof(pathbuf)) {
++            // This really shouldn't happen
++            fprintf(stderr, "Error prefixing library pathname\n");
++            exit(1);
++          }
++          *handle = dlopen(pathbuf, flags);
++        }
++#endif
++
+         if (!*handle) {
+             if (exit_on_fail) {
+                 fprintf(stderr, "Couldn't open %s: %s\n", lib_name, dlerror());
diff --git a/pkgs/by-name/li/libepoxy/package.nix b/pkgs/by-name/li/libepoxy/package.nix
new file mode 100644
index 000000000000..1a99df8bdf55
--- /dev/null
+++ b/pkgs/by-name/li/libepoxy/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  utilmacros,
+  python3,
+  libGL,
+  libX11,
+  x11Support ? !stdenv.hostPlatform.isDarwin,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libepoxy";
+  version = "1.5.10";
+
+  src =
+    with finalAttrs;
+    fetchFromGitHub {
+      owner = "anholt";
+      repo = pname;
+      rev = version;
+      sha256 = "sha256-gZiyPOW2PeTMILcPiUTqPUGRNlMM5mI1z9563v4SgEs=";
+    };
+
+  patches = [ ./libgl-path.patch ];
+
+  postPatch =
+    ''
+      patchShebangs src/*.py
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace src/dispatch_common.h --replace-fail "PLATFORM_HAS_GLX 0" "PLATFORM_HAS_GLX 1"
+    ''
+    # cgl_core and cgl_epoxy_api fail in darwin sandbox and on Hydra (because it's headless?)
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace test/meson.build \
+        --replace-fail "[ 'cgl_core', [ 'cgl_core.c' ] ]," "" \
+        --replace-fail "[ 'cgl_epoxy_api', [ 'cgl_epoxy_api.c' ] ]," ""
+    '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    utilmacros
+    python3
+  ];
+
+  buildInputs =
+    lib.optionals (x11Support && !stdenv.hostPlatform.isDarwin) [
+      libGL
+    ]
+    ++ lib.optionals x11Support [
+      libX11
+    ];
+
+  mesonFlags = [
+    "-Degl=${if (x11Support && !stdenv.hostPlatform.isDarwin) then "yes" else "no"}"
+    "-Dglx=${if x11Support then "yes" else "no"}"
+    "-Dtests=${lib.boolToString finalAttrs.finalPackage.doCheck}"
+    "-Dx11=${lib.boolToString x11Support}"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString (
+    x11Support && !stdenv.hostPlatform.isDarwin
+  ) ''-DLIBGL_PATH="${lib.getLib libGL}/lib"'';
+
+  doCheck = true;
+
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = with lib; {
+    description = "Library for handling OpenGL function pointer management";
+    homepage = "https://github.com/anholt/libepoxy";
+    license = licenses.mit;
+    maintainers = [ ];
+    platforms = platforms.unix;
+    pkgConfigModules = [ "epoxy" ];
+  };
+})
diff --git a/pkgs/by-name/ly/ly/deps.nix b/pkgs/by-name/ly/ly/deps.nix
new file mode 100644
index 000000000000..17a9803b92f2
--- /dev/null
+++ b/pkgs/by-name/ly/ly/deps.nix
@@ -0,0 +1,115 @@
+# generated by zon2nix (https://github.com/Cloudef/zig2nix)
+
+{
+  lib,
+  linkFarm,
+  fetchurl,
+  fetchgit,
+  runCommandLocal,
+  zig,
+  name ? "zig-packages",
+}:
+
+with builtins;
+with lib;
+
+let
+  unpackZigArtifact =
+    { name, artifact }:
+    runCommandLocal name { nativeBuildInputs = [ zig ]; } ''
+      hash="$(zig fetch --global-cache-dir "$TMPDIR" ${artifact})"
+      mv "$TMPDIR/p/$hash" "$out"
+      chmod 755 "$out"
+    '';
+
+  fetchZig =
+    {
+      name,
+      url,
+      hash,
+    }:
+    let
+      artifact = fetchurl { inherit url hash; };
+    in
+    unpackZigArtifact { inherit name artifact; };
+
+  fetchGitZig =
+    {
+      name,
+      url,
+      hash,
+      rev ? throw "rev is required, remove and regenerate the zon2json-lock file",
+    }:
+    let
+      parts = splitString "#" url;
+      url_base = elemAt parts 0;
+      url_without_query = elemAt (splitString "?" url_base) 0;
+    in
+    fetchgit {
+      inherit name rev hash;
+      url = url_without_query;
+      deepClone = false;
+    };
+
+  fetchZigArtifact =
+    {
+      name,
+      url,
+      hash,
+      ...
+    }@args:
+    let
+      parts = splitString "://" url;
+      proto = elemAt parts 0;
+      path = elemAt parts 1;
+      fetcher = {
+        "git+http" = fetchGitZig (
+          args
+          // {
+            url = "http://${path}";
+          }
+        );
+        "git+https" = fetchGitZig (
+          args
+          // {
+            url = "https://${path}";
+          }
+        );
+        http = fetchZig {
+          inherit name hash;
+          url = "http://${path}";
+        };
+        https = fetchZig {
+          inherit name hash;
+          url = "https://${path}";
+        };
+      };
+    in
+    fetcher.${proto};
+in
+linkFarm name [
+  {
+    name = "122062d301a203d003547b414237229b09a7980095061697349f8bef41be9c30266b";
+    path = fetchZigArtifact {
+      name = "clap";
+      url = "https://github.com/Hejsil/zig-clap/archive/refs/tags/0.9.1.tar.gz";
+      hash = "sha256-7qxm/4xb+58MGG+iUzssUtR97OG2dRjAqyS0BAet4HY=";
+    };
+  }
+  {
+    name = "12209b971367b4066d40ecad4728e6fdffc4cc4f19356d424c2de57f5b69ac7a619a";
+    path = fetchZigArtifact {
+      name = "zigini";
+      url = "https://github.com/Kawaii-Ash/zigini/archive/0bba97a12582928e097f4074cc746c43351ba4c8.tar.gz";
+      hash = "sha256-OdaJ5tqmk2MPwaAbpK4HRD/CcQCN+Cjj8U63BqUcFMs=";
+    };
+  }
+  {
+    name = "1220b0979ea9891fa4aeb85748fc42bc4b24039d9c99a4d65d893fb1c83e921efad8";
+    path = fetchZigArtifact {
+      name = "ini";
+      url = "https://github.com/ziglibs/ini/archive/e18d36665905c1e7ba0c1ce3e8780076b33e3002.tar.gz";
+      hash = "sha256-RQ6OPJBqqH7PCL+xiI58JT7vnIo6zbwpLWn+byZO5iM=";
+    };
+  }
+]
diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
new file mode 100644
index 000000000000..dcd17d426390
--- /dev/null
+++ b/pkgs/by-name/ly/ly/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  linux-pam,
+  libxcb,
+  makeBinaryWrapper,
+  zig_0_13,
+  callPackage,
+  nixosTests,
+}:
+
+stdenv.mkDerivation {
+  pname = "ly";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "fairyglade";
+    repo = "ly";
+    rev = "v1.0.3";
+    hash = "sha256-TsEn0kH7j4myjjgwHnbOUmIZjHn8A1d/7IjamoWxpXQ=";
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    zig_0_13.hook
+  ];
+  buildInputs = [
+    libxcb
+    linux-pam
+  ];
+
+  postPatch = ''
+    ln -s ${
+      callPackage ./deps.nix {
+        zig = zig_0_13;
+      }
+    } $ZIG_GLOBAL_CACHE_DIR/p
+  '';
+
+  passthru.tests = { inherit (nixosTests) ly; };
+
+  meta = with lib; {
+    description = "TUI display manager";
+    license = licenses.wtfpl;
+    homepage = "https://github.com/fairyglade/ly";
+    maintainers = [ maintainers.vidister ];
+    platforms = platforms.linux;
+    mainProgram = "ly";
+  };
+}
diff --git a/pkgs/by-name/my/mymcplus/package.nix b/pkgs/by-name/my/mymcplus/package.nix
new file mode 100644
index 000000000000..4b64cd634fda
--- /dev/null
+++ b/pkgs/by-name/my/mymcplus/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromSourcehut,
+  python3Packages,
+  wrapGAppsHook3,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "mymcplus";
+  version = "3.0.5";
+
+  src = fetchFromSourcehut {
+    owner = "~thestr4ng3r";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-GFReOgM8zi5oyePpJm5HxtizUVqqUUINTRwyG/LGWB8=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    pyopengl
+    wxpython
+  ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~thestr4ng3r/mymcplus";
+    description = "PlayStation 2 memory card manager";
+    mainProgram = "mymcplus";
+    license = licenses.gpl3Plus;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/ne/nextinspace/package.nix b/pkgs/by-name/ne/nextinspace/package.nix
new file mode 100644
index 000000000000..b6e27482ee59
--- /dev/null
+++ b/pkgs/by-name/ne/nextinspace/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "nextinspace";
+  version = "2.0.5";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "not-stirred";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-CrhzCvIA3YAFsWvdemvK1RLMacsM5RtgMjLeiqz5MwY=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [
+    poetry-core
+  ];
+
+  pythonPath = with python3.pkgs; [
+    requests
+    tzlocal
+    colorama
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytest-lazy-fixture
+    pytestCheckHook
+    requests-mock
+  ];
+
+  pythonImportsCheck = [
+    "nextinspace"
+  ];
+
+  meta = with lib; {
+    description = "Print upcoming space-related events in your terminal";
+    mainProgram = "nextinspace";
+    homepage = "https://github.com/The-Kid-Gid/nextinspace";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ penguwin ];
+  };
+}
diff --git a/pkgs/by-name/ni/nimbo/package.nix b/pkgs/by-name/ni/nimbo/package.nix
new file mode 100644
index 000000000000..151393c804b4
--- /dev/null
+++ b/pkgs/by-name/ni/nimbo/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  installShellFiles,
+  awscli,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "nimbo";
+  version = "0.3.0";
+  disabled = python3.pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "nimbo-sh";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "YC5T02Sw22Uczufbyts8l99oCQW4lPq0gPMRXCoKsvw=";
+  };
+
+  # Rich + Colorama are added in `propagatedBuildInputs`
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "awscli>=1.19<2.0" "" \
+      --replace "colorama==0.4.3" "" \
+      --replace "rich>=10.1.0" ""
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    setuptools
+    boto3
+    requests
+    click
+    pyyaml
+    pydantic
+    rich
+    colorama
+  ];
+
+  # nimbo tests require an AWS instance
+  doCheck = false;
+  pythonImportsCheck = [ "nimbo" ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ awscli ])
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd nimbo \
+      --zsh <(_NIMBO_COMPLETE=source_zsh $out/bin/nimbo) \
+      --bash <(_NIMBO_COMPLETE=source_bash $out/bin/nimbo) \
+      --fish  <(_NIMBO_COMPLETE=source_fish $out/bin/nimbo)
+  '';
+
+  meta = with lib; {
+    description = "Run machine learning jobs on AWS with a single command";
+    homepage = "https://github.com/nimbo-sh/nimbo";
+    license = licenses.bsl11;
+    maintainers = with maintainers; [ noreferences ];
+  };
+}
diff --git a/pkgs/by-name/op/opentimestamps-client/package.nix b/pkgs/by-name/op/opentimestamps-client/package.nix
new file mode 100644
index 000000000000..fcb4c7a0851a
--- /dev/null
+++ b/pkgs/by-name/op/opentimestamps-client/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "opentimestamps-client";
+  version = "0.7.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "opentimestamps";
+    repo = "opentimestamps-client";
+    tag = "opentimestamps-client-v${version}";
+    hash = "sha256-ny2svB8WcoUky8UfeilANo1DlS+f3o9RtV4YNmUwjJk=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    appdirs
+    gitpython
+    opentimestamps
+    pysocks
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "otsclient"
+  ];
+
+  meta = with lib; {
+    description = "Command-line tool to create and verify OpenTimestamps proofs";
+    homepage = "https://github.com/opentimestamps/opentimestamps-client";
+    changelog = "https://github.com/opentimestamps/opentimestamps-client/releases/tag/opentimestamps-client-v${version}";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ erikarvstedt ];
+  };
+}
diff --git a/pkgs/by-name/pi/pingu/package.nix b/pkgs/by-name/pi/pingu/package.nix
new file mode 100644
index 000000000000..c5778b735bf4
--- /dev/null
+++ b/pkgs/by-name/pi/pingu/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "pingu";
+  version = "0.0.5";
+
+  src = fetchFromGitHub {
+    owner = "sheepla";
+    repo = "pingu";
+    rev = "v${version}";
+    sha256 = "sha256-iAHj6/qaZgpTfrUZZ9qdsjiNMJ2zH0CzhR4TVSC9oLE=";
+  };
+
+  vendorHash = "sha256-xn6la6E0C5QASXxNee1Py/rBs4ls9X/ePeg4Q1e2UyU=";
+
+  meta = with lib; {
+    description = "Ping command implementation in Go but with colorful output and pingu ascii art";
+    homepage = "https://github.com/sheepla/pingu/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ CactiChameleon9 ];
+    mainProgram = "pingu";
+    # Doesn't build with Go toolchain >1.22, build error:
+    # 'link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg'.
+    broken = true;
+  };
+}
diff --git a/pkgs/by-name/py/pysolfc/package.nix b/pkgs/by-name/py/pysolfc/package.nix
new file mode 100644
index 000000000000..1c8d0b852663
--- /dev/null
+++ b/pkgs/by-name/py/pysolfc/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  python311Packages,
+  desktop-file-utils,
+  freecell-solver,
+  black-hole-solver,
+  _experimental-update-script-combinators,
+  gitUpdater,
+}:
+
+python311Packages.buildPythonApplication rec {
+  pname = "pysolfc";
+  version = "3.2.0";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
+    hash = "sha256-0Thvg9sNNXkF0GJ03A4qt3yobezVtBsGT4U4Nd44Ftg=";
+  };
+
+  cardsets = stdenv.mkDerivation rec {
+    pname = "pysol-cardsets";
+    version = "3.0";
+
+    src = fetchzip {
+      url = "mirror://sourceforge/pysolfc/PySolFC-Cardsets-${version}.tar.bz2";
+      hash = "sha256-UP0dQjoZJg+iSKVOrWbkLj1KCzMWws8ZBVSBLly1a/Y=";
+    };
+
+    installPhase = ''
+      runHook preInstall
+      cp -r $src $out
+      runHook postInstall
+    '';
+  };
+
+  music = stdenv.mkDerivation rec {
+    pname = "pysol-music";
+    version = "4.50";
+
+    src = fetchzip {
+      url = "mirror://sourceforge/pysolfc/pysol-music-${version}.tar.xz";
+      hash = "sha256-sOl5U98aIorrQHJRy34s0HHaSW8hMUE7q84FMQAj5Yg=";
+    };
+
+    installPhase = ''
+      runHook preInstall
+      cp -r $src $out
+      runHook postInstall
+    '';
+  };
+
+  propagatedBuildInputs = with python311Packages; [
+    tkinter
+    six
+    random2
+    configobj
+    pysol-cards
+    attrs
+    pycotap
+    # optional :
+    pygame
+    freecell-solver
+    black-hole-solver
+    pillow
+  ];
+
+  patches = [ ./pysolfc-datadir.patch ];
+
+  nativeBuildInputs = [ desktop-file-utils ];
+
+  postInstall = ''
+    mkdir $out/share/PySolFC/cardsets
+    cp -r $cardsets/* $out/share/PySolFC/cardsets
+    cp -r $music/data/music $out/share/PySolFC
+  '';
+
+  # No tests in archive
+  doCheck = false;
+
+  passthru.updateScript = _experimental-update-script-combinators.sequence (
+    # Needed in order to work around requirement that only one updater with features enabled is in sequence
+    map (updater: updater.command) [
+      (gitUpdater {
+        url = "https://github.com/shlomif/PySolFC.git";
+        rev-prefix = "pysolfc-";
+      })
+      (gitUpdater {
+        url = "https://github.com/shlomif/PySolFC-CardSets.git";
+        attrPath = "pysolfc.cardsets";
+      })
+      (gitUpdater {
+        url = "https://github.com/shlomif/pysol-music.git";
+        attrPath = "pysolfc.music";
+      })
+    ]
+  );
+
+  meta = with lib; {
+    description = "A collection of more than 1000 solitaire card games";
+    mainProgram = "pysol.py";
+    homepage = "https://pysolfc.sourceforge.io";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/by-name/py/pysolfc/pysolfc-datadir.patch b/pkgs/by-name/py/pysolfc/pysolfc-datadir.patch
new file mode 100644
index 000000000000..d9f1cf4e09f5
--- /dev/null
+++ b/pkgs/by-name/py/pysolfc/pysolfc-datadir.patch
@@ -0,0 +1,19 @@
+diff --git a/pysollib/util.py b/pysollib/util.py
+index 8de3f00..26f4bc7 100644
+--- a/pysollib/util.py
++++ b/pysollib/util.py
+@@ -110,13 +110,7 @@ class DataLoader:
+         head, tail = os.path.split(argv0)
+         if not head:
+             head = os.curdir
+-        # dir where placed startup script
+-        path.append(head)
+-        path.append(os.path.join(head, "data"))
+-        path.append(os.path.join(head, os.pardir, "data"))
+-        # dir where placed pysol package
+-        path.append(os.path.join(sys.path[0], "data"))
+-        path.append(os.path.join(sys.path[0], "pysollib", "data"))
++        path.append(os.path.join(head, "..", "share", "PySolFC"))
+         # from settings.py
+         path.extend(DATA_DIRS)
+         # check path for valid directories
diff --git a/pkgs/by-name/sn/snagboot/package.nix b/pkgs/by-name/sn/snagboot/package.nix
new file mode 100644
index 000000000000..62ee94c756b0
--- /dev/null
+++ b/pkgs/by-name/sn/snagboot/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  snagboot,
+  testers,
+  gitUpdater,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "snagboot";
+  version = "2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bootlin";
+    repo = "snagboot";
+    tag = "v${version}";
+    hash = "sha256-JXhh+Ed/ZwytNrMwvGw7jaDBvwDQiUKe+gBDezOCHO4=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  pythonRemoveDeps = [
+    "pylibfdt"
+    "swig"
+  ];
+
+  dependencies = with python3Packages; [
+    pyyaml
+    pyusb
+    pyserial
+    tftpy
+    crccheck
+    # pylibfdt
+    # swig
+    packaging
+  ];
+
+  optional-dependencies = with python3Packages; {
+    gui = [ kivy ];
+  };
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    rules="src/snagrecover/50-snagboot.rules"
+    if [ ! -f "$rules" ]; then
+        echo "$rules is missing, must update the Nix file."
+        exit 1
+    fi
+
+    mkdir -p "$out/lib/udev/rules.d"
+    cp "$rules" "$out/lib/udev/rules.d/50-snagboot.rules"
+  '';
+
+  # There are no tests
+  doCheck = false;
+
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+      ignoredVersions = ".(rc|beta).*";
+    };
+
+    tests.version = testers.testVersion {
+      package = snagboot;
+      command = "snagrecover --version";
+      version = "v${version}";
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/bootlin/snagboot";
+    description = "Generic recovery and reflashing tool for embedded platforms";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ otavio ];
+  };
+}
diff --git a/pkgs/by-name/ta/tarmac/package.nix b/pkgs/by-name/ta/tarmac/package.nix
new file mode 100644
index 000000000000..f6290f51195d
--- /dev/null
+++ b/pkgs/by-name/ta/tarmac/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tarmac";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "Roblox";
+    repo = "tarmac";
+    tag = "v${version}";
+    hash = "sha256-WBkdC5YzZPtqQ9khxmvSFBHhZzfjICWkFcdi1PNsj5g=";
+  };
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-u6EQLCdANSi1TBy2O1P5Ro5gJlfBjh/Xm7/uzCHtRu0=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "Resource compiler and asset manager for Roblox";
+    mainProgram = "tarmac";
+    longDescription = ''
+      Tarmac is a resource compiler and asset manager for Roblox projects.
+      It helps enable hermetic place builds when used with tools like Rojo.
+    '';
+    homepage = "https://github.com/Roblox/tarmac";
+    downloadPage = "https://github.com/Roblox/tarmac/releases/tag/v${version}";
+    changelog = "https://github.com/Roblox/tarmac/raw/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wackbyte ];
+  };
+}
diff --git a/pkgs/by-name/tf/tftui/package.nix b/pkgs/by-name/tf/tftui/package.nix
new file mode 100644
index 000000000000..dcdc0128c1be
--- /dev/null
+++ b/pkgs/by-name/tf/tftui/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  python3,
+  enableUsageTracking ? false,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "tftui";
+  version = "0.13.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "idoavrah";
+    repo = "terraform-tui";
+    tag = "v${version}";
+    hash = "sha256-xOlPuPVwfVT7jfBJPqZ5FbOs80HE0k2ZqcA+Jcxh9p4=";
+  };
+
+  pythonRelaxDeps = [
+    "textual"
+  ];
+
+  nativeBuildInputs = with python3.pkgs; [
+    makeWrapper
+    poetry-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    posthog
+    pyperclip
+    requests
+    rich
+    textual
+  ];
+
+  pythonImportsCheck = [
+    "tftui"
+  ];
+
+  postInstall = lib.optionalString (!enableUsageTracking) ''
+    wrapProgram $out/bin/tftui \
+      --add-flags "--disable-usage-tracking"
+  '';
+
+  meta = with lib; {
+    description = "Textual UI to view and interact with Terraform state";
+    homepage = "https://github.com/idoavrah/terraform-tui";
+    changelog = "https://github.com/idoavrah/terraform-tui/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; teams.bitnomial.members;
+    mainProgram = "tftui";
+  };
+}
diff --git a/pkgs/by-name/tu/tunefish/package.nix b/pkgs/by-name/tu/tunefish/package.nix
new file mode 100644
index 000000000000..9f5772e5d8e1
--- /dev/null
+++ b/pkgs/by-name/tu/tunefish/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  python3,
+  alsa-lib,
+  curl,
+  freetype,
+  gtk3,
+  libGL,
+  libX11,
+  libXext,
+  libXinerama,
+  webkitgtk_4_0,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tunefish";
+  version = "0-unstable-2021-12-19";
+
+  src = fetchFromGitHub {
+    owner = "jpcima";
+    repo = "tunefish";
+    rev = "c801c6cab63bb9e78e38ed69bd92024f2c667f00";
+    hash = "sha256-ZH2VD0IydEFdbB3Ht5D6/lbcWLQHBuu9GyasVP7VefI=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    curl
+    freetype
+    gtk3
+    libGL
+    libX11
+    libXext
+    libXinerama
+    webkitgtk_4_0
+  ];
+
+  makeFlags = [
+    "-C"
+    "src/tunefish4/Builds/LinuxMakefile"
+    "CONFIG=Release"
+  ];
+
+  # silences build warnings
+  HOME = "/build";
+
+  postPatch = ''
+    patchShebangs src/tunefish4/generate-lv2-ttl.py
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/{lv2,vst,vst3/Tunefish4.vst3}
+
+    pushd src/tunefish4/Builds/LinuxMakefile/build
+    cp -r "Tunefish4.lv2" $out/lib/lv2
+    cp -r "Tunefish4.vst3/Contents/x86_64-linux"/* $out/lib/vst3/Tunefish4.vst3
+    cp "Tunefish4.so" $out/lib/vst
+    popd
+
+    runHook postInstall
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://tunefish-synth.com/";
+    description = "Virtual analog synthesizer LV2 plugin";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ orivej ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/tw/twtxt/package.nix b/pkgs/by-name/tw/twtxt/package.nix
new file mode 100644
index 000000000000..0725ae0b53db
--- /dev/null
+++ b/pkgs/by-name/tw/twtxt/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "twtxt";
+  version = "1.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "buckket";
+    repo = "twtxt";
+    tag = "v${version}";
+    sha256 = "sha256-CbFh1o2Ijinfb8X+h1GP3Tp+8D0D3/Czt/Uatd1B4cw=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    aiohttp
+    click
+    humanize
+    python-dateutil
+    setuptools
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "twtxt" ];
+
+  disabledTests = [
+    # Disable test using relative date and time
+    "test_tweet_relative_datetime"
+  ];
+
+  meta = with lib; {
+    description = "Decentralised, minimalist microblogging service for hackers";
+    homepage = "https://github.com/buckket/twtxt";
+    changelog = "https://github.com/buckket/twtxt/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ siraben ];
+    mainProgram = "twtxt";
+  };
+}
diff --git a/pkgs/by-name/ub/ubidump/package.nix b/pkgs/by-name/ub/ubidump/package.nix
new file mode 100644
index 000000000000..72ef56fa47f8
--- /dev/null
+++ b/pkgs/by-name/ub/ubidump/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication {
+  pname = "ubidump";
+  version = "0-unstable-2023-09-20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nlitsme";
+    repo = "ubidump";
+    rev = "c8cffcbb8c2d61ebece81dff643b8eccfe6d5642";
+    sha256 = "sha256-R568pV3bkdpNAexr8tfAbXVpvHEx/9r1KDWhDM+HyVg=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    setuptools # pkg_resources
+    python-lzo
+    crcmod
+  ];
+
+  meta = with lib; {
+    description = "View or extract the contents of UBIFS images";
+    homepage = "https://github.com/nlitsme/ubidump";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sgo ];
+    mainProgram = "ubidump";
+  };
+}
diff --git a/pkgs/development/libraries/alembic/default.nix b/pkgs/development/libraries/alembic/default.nix
deleted file mode 100644
index 091edf349412..000000000000
--- a/pkgs/development/libraries/alembic/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  openexr,
-  hdf5-threadsafe,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "alembic";
-  version = "1.8.8";
-
-  src = fetchFromGitHub {
-    owner = "alembic";
-    repo = "alembic";
-    rev = version;
-    hash = "sha256-R69UYyvLnMwv1JzEQ6S6elvR83Rmvc8acBJwSV/+hCk=";
-  };
-
-  # note: out is unused (but required for outputDoc anyway)
-  outputs = [
-    "bin"
-    "dev"
-    "out"
-    "lib"
-  ];
-
-  # Prevent cycle between bin and dev (only occurs on Darwin for some reason)
-  propagatedBuildOutputs = [ "lib" ];
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    openexr
-    hdf5-threadsafe
-  ];
-
-  # These flags along with the postPatch step ensure that all artifacts end up
-  # in the correct output without needing to move anything
-  #
-  # - bin: Uses CMAKE_INSTALL_BINDIR (set via CMake setup hooK)
-  # - lib (contains shared libraries): Uses ALEMBIC_LIB_INSTALL_DIR
-  # - dev (headers): Uses CMAKE_INSTALL_PREFIX
-  #   (this works because every other install rule uses an absolute DESTINATION)
-  # - dev (CMake files): Uses ConfigPackageLocation
-
-  cmakeFlags = [
-    "-DUSE_HDF5=ON"
-    "-DUSE_TESTS=ON"
-    "-DALEMBIC_LIB_INSTALL_DIR=${placeholder "lib"}/lib"
-    "-DConfigPackageLocation=${placeholder "dev"}/lib/cmake/Alembic"
-    "-DCMAKE_INSTALL_PREFIX=${placeholder "dev"}"
-    "-DQUIET=ON"
-  ];
-
-  postPatch = ''
-    find bin/ -type f -name CMakeLists.txt -print -exec \
-      sed -i 's/INSTALL(TARGETS \([a-zA-Z ]*\) DESTINATION bin)/INSTALL(TARGETS \1)/' {} \;
-  '';
-
-  doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-    ctest -j 1
-    runHook postCheck
-  '';
-
-  meta = with lib; {
-    description = "Open framework for storing and sharing scene data";
-    homepage = "http://alembic.io/";
-    license = licenses.bsd3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [
-      guibou
-      tmarkus
-    ];
-  };
-}
diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
deleted file mode 100644
index d0259c6016b2..000000000000
--- a/pkgs/development/libraries/arrayfire/default.nix
+++ /dev/null
@@ -1,250 +0,0 @@
-{
-  blas,
-  boost,
-  clblast,
-  cmake,
-  config,
-  cudaPackages,
-  fetchFromGitHub,
-  fftw,
-  fftwFloat,
-  fmt_9,
-  forge,
-  freeimage,
-  gtest,
-  lapack,
-  lib,
-  libGL,
-  mesa,
-  ocl-icd,
-  opencl-clhpp,
-  pkg-config,
-  python3,
-  span-lite,
-  stdenv,
-  # NOTE: We disable tests by default, because they cannot be run easily on
-  # non-NixOS systems when either CUDA or OpenCL support is enabled (CUDA and
-  # OpenCL need access to drivers that are installed outside of Nix on
-  # non-NixOS systems).
-  doCheck ? false,
-  cpuSupport ? true,
-  cudaSupport ? config.cudaSupport,
-  # OpenCL needs mesa which is broken on Darwin
-  openclSupport ? !stdenv.hostPlatform.isDarwin,
-  # This argument lets one run CUDA & OpenCL tests on non-NixOS systems by
-  # telling Nix where to find the drivers. If you know the version of the
-  # Nvidia driver that is installed on your system, you can do:
-  #
-  # arrayfire.override {
-  #   nvidiaComputeDrivers =
-  #     callPackage
-  #       (prev.linuxPackages.nvidiaPackages.mkDriver {
-  #         version = cudaVersion; # our driver version
-  #         sha256_64bit = cudaHash; # sha256 of the .run binary
-  #         useGLVND = false;
-  #         useProfiles = false;
-  #         useSettings = false;
-  #         usePersistenced = false;
-  #         ...
-  #       })
-  #       { libsOnly = true; };
-  # }
-  nvidiaComputeDrivers ? null,
-  fetchpatch,
-}:
-
-# ArrayFire compiles with 64-bit BLAS, but some tests segfault or throw
-# exceptions, which means that it isn't really supported yet...
-assert blas.isILP64 == false;
-
-stdenv.mkDerivation rec {
-  pname = "arrayfire";
-  version = "3.9.0";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = "v3.9.0";
-    hash = "sha256-80fxdkaeAQ5u0X/UGPaI/900cdkZ/vXNcOn5tkZ+C3Y=";
-  };
-
-  # We cannot use the clfft from Nixpkgs because ArrayFire maintain a fork
-  # of clfft where they've modified the CMake build system, and the
-  # CMakeLists.txt of ArrayFire assumes that we're using that fork.
-  #
-  # This can be removed once ArrayFire upstream their changes.
-  clfft = fetchFromGitHub {
-    owner = pname;
-    repo = "clfft";
-    rev = "760096b37dcc4f18ccd1aac53f3501a83b83449c";
-    sha256 = "sha256-vJo1YfC2AJIbbRj/zTfcOUmi0Oj9v64NfA9MfK8ecoY=";
-  };
-  glad = fetchFromGitHub {
-    owner = pname;
-    repo = "glad";
-    rev = "ef8c5508e72456b714820c98e034d9a55b970650";
-    sha256 = "sha256-u9Vec7XLhE3xW9vzM7uuf+b18wZsh/VMtGbB6nMVlno=";
-  };
-  threads = fetchFromGitHub {
-    owner = pname;
-    repo = "threads";
-    rev = "4d4a4f0384d1ac2f25b2c4fc1d57b9e25f4d6818";
-    sha256 = "sha256-qqsT9woJDtQvzuV323OYXm68pExygYs/+zZNmg2sN34=";
-  };
-  test-data = fetchFromGitHub {
-    owner = pname;
-    repo = "arrayfire-data";
-    rev = "a5f533d7b864a4d8f0dd7c9aaad5ff06018c4867";
-    sha256 = "sha256-AWzhsrDXyZrQN2bd0Ng/XlE8v02x7QWTiFTyaAuRXSw=";
-  };
-  # ArrayFire fails to compile with newer versions of spdlog, so we can't use
-  # the one in Nixpkgs. Once they upgrade, we can switch to using spdlog from
-  # Nixpkgs.
-  spdlog = fetchFromGitHub {
-    owner = "gabime";
-    repo = "spdlog";
-    rev = "v1.9.2";
-    hash = "sha256-GSUdHtvV/97RyDKy8i+ticnSlQCubGGWHg4Oo+YAr8Y=";
-  };
-
-  cmakeFlags =
-    [
-      "-DBUILD_TESTING=ON"
-      # We do not build examples, because building tests already takes long enough...
-      "-DAF_BUILD_EXAMPLES=OFF"
-      # No need to build forge, because it's a separate package
-      "-DAF_BUILD_FORGE=OFF"
-      "-DAF_COMPUTE_LIBRARY='FFTW/LAPACK/BLAS'"
-      # Prevent ArrayFire from trying to download some matrices from the Internet
-      "-DAF_TEST_WITH_MTX_FILES=OFF"
-      # Have to use the header-only version, because we're not using the version
-      # from Nixpkgs. Otherwise, libaf.so won't be able to find the shared
-      # library, because ArrayFire's CMake files do not run the install step of
-      # spdlog.
-      "-DAF_WITH_SPDLOG_HEADER_ONLY=ON"
-      (if cpuSupport then "-DAF_BUILD_CPU=ON" else "-DAF_BUILD_CPU=OFF")
-      (if openclSupport then "-DAF_BUILD_OPENCL=ON" else "-DAF_BUILD_OPENCL=OFF")
-      (if cudaSupport then "-DAF_BUILD_CUDA=ON" else "-DAF_BUILD_CUDA=OFF")
-    ]
-    ++ lib.optionals cudaSupport [
-      # ArrayFire use deprecated FindCUDA in their CMake files, so we help CMake
-      # locate cudatoolkit.
-      "-DCUDA_LIBRARIES_PATH=${cudaPackages.cudatoolkit}/lib"
-    ];
-
-  # ArrayFire have a repo with assets for the examples. Since we don't build
-  # the examples anyway, remove the dependency on assets.
-  patches = [
-    ./no-assets.patch
-    ./no-download.patch
-    # Fix for newer opencl-clhpp. Remove with the next release.
-    (fetchpatch {
-      url = "https://github.com/arrayfire/arrayfire/pull/3562.patch";
-      hash = "sha256-AdWlpcRTn9waNAaVpZfK6sJ/xBQLiBC4nBeEYiGNN50";
-    })
-  ];
-
-  postPatch = ''
-    mkdir -p ./extern/af_glad-src
-    mkdir -p ./extern/af_threads-src
-    mkdir -p ./extern/af_test_data-src
-    mkdir -p ./extern/ocl_clfft-src
-    mkdir -p ./extern/spdlog-src
-    cp -R --no-preserve=mode,ownership ${glad}/* ./extern/af_glad-src/
-    cp -R --no-preserve=mode,ownership ${threads}/* ./extern/af_threads-src/
-    cp -R --no-preserve=mode,ownership ${test-data}/* ./extern/af_test_data-src/
-    cp -R --no-preserve=mode,ownership ${clfft}/* ./extern/ocl_clfft-src/
-    cp -R --no-preserve=mode,ownership ${spdlog}/* ./extern/spdlog-src/
-
-    # libaf.so (the unified backend) tries to load the right shared library at
-    # runtime, and the search paths are hard-coded... We tweak them to point to
-    # the installation directory in the Nix store.
-    substituteInPlace src/api/unified/symbol_manager.cpp \
-      --replace '"/opt/arrayfire-3/lib/",' \
-                "\"$out/lib/\", \"/opt/arrayfire-3/lib/\","
-  '';
-
-  inherit doCheck;
-  checkPhase =
-    let
-      LD_LIBRARY_PATH = builtins.concatStringsSep ":" (
-        [
-          "${forge}/lib"
-          "${freeimage}/lib"
-        ]
-        ++ lib.optional cudaSupport "${cudaPackages.cudatoolkit}/lib64"
-        # On non-NixOS systems, help the tests find Nvidia drivers
-        ++ lib.optional (nvidiaComputeDrivers != null) "${nvidiaComputeDrivers}/lib"
-      );
-      ctestFlags = builtins.concatStringsSep " " (
-        # We have to run with "-j1" otherwise various segfaults occur on non-NixOS systems.
-        [
-          "--output-on-errors"
-          "-j1"
-        ]
-        # See https://github.com/arrayfire/arrayfire/issues/3484
-        ++ lib.optional openclSupport "-E '(inverse_dense|cholesky_dense)'"
-      );
-    in
-    ''
-      export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}
-    ''
-    +
-      # On non-NixOS systems, help the tests find Nvidia drivers
-      lib.optionalString (openclSupport && nvidiaComputeDrivers != null) ''
-        export OCL_ICD_VENDORS=${nvidiaComputeDrivers}/etc/OpenCL/vendors
-      ''
-    + ''
-      # Note: for debugging, enable AF_TRACE=all
-      AF_PRINT_ERRORS=1 ctest ${ctestFlags}
-    '';
-
-  buildInputs =
-    [
-      blas
-      boost.dev
-      boost.out
-      clblast
-      fftw
-      fftwFloat
-      # We need fmt_9 because ArrayFire fails to compile with newer versions.
-      fmt_9
-      forge
-      freeimage
-      gtest
-      lapack
-      libGL
-      ocl-icd
-      opencl-clhpp
-      span-lite
-    ]
-    ++ lib.optionals cudaSupport [
-      cudaPackages.cudatoolkit
-      cudaPackages.cudnn
-      cudaPackages.cuda_cccl
-    ]
-    ++ lib.optionals openclSupport [
-      mesa
-    ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    python3
-  ];
-
-  meta = with lib; {
-    description = "General-purpose library for parallel and massively-parallel computations";
-    longDescription = ''
-      A general-purpose library that simplifies the process of developing software that targets parallel and massively-parallel architectures including CPUs, GPUs, and other hardware acceleration devices.";
-    '';
-    license = licenses.bsd3;
-    homepage = "https://arrayfire.com/";
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      chessai
-      twesterhout
-    ];
-    broken = true;
-  };
-}
diff --git a/pkgs/development/libraries/arrayfire/no-assets.patch b/pkgs/development/libraries/arrayfire/no-assets.patch
deleted file mode 100644
index b8820f8aa55b..000000000000
--- a/pkgs/development/libraries/arrayfire/no-assets.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 12d6e557c..cc004555d 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -321,11 +321,6 @@ if(NOT TARGET nonstd::span-lite)
- 
- endif()
- 
--af_dep_check_and_populate(${assets_prefix}
--  URI https://github.com/arrayfire/assets.git
--  REF master
--)
--set(ASSETS_DIR ${${assets_prefix}_SOURCE_DIR})
- 
- # when crosscompiling use the bin2cpp file from the native bin directory
- if(CMAKE_CROSSCOMPILING)
-@@ -473,18 +468,6 @@ install(FILES ${ArrayFire_BINARY_DIR}/include/af/version.h
-         DESTINATION "${AF_INSTALL_INC_DIR}/af/"
-         COMPONENT headers)
- 
--# install the examples irrespective of the AF_BUILD_EXAMPLES value
--# only the examples source files are installed, so the installation of these
--# source files does not depend on AF_BUILD_EXAMPLES
--# when AF_BUILD_EXAMPLES is OFF, the examples source is installed without
--# building the example executables
--install(DIRECTORY examples/ #NOTE The slash at the end is important
--    DESTINATION ${AF_INSTALL_EXAMPLE_DIR}
--    COMPONENT examples)
--
--install(DIRECTORY ${ASSETS_DIR}/examples/ #NOTE The slash at the end is important
--    DESTINATION ${AF_INSTALL_EXAMPLE_DIR}
--    COMPONENT examples)
- 
- install(DIRECTORY "${ArrayFire_SOURCE_DIR}/LICENSES/"
-     DESTINATION LICENSES
diff --git a/pkgs/development/libraries/arrayfire/no-download.patch b/pkgs/development/libraries/arrayfire/no-download.patch
deleted file mode 100644
index f7903e74112d..000000000000
--- a/pkgs/development/libraries/arrayfire/no-download.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff --git a/CMakeModules/AFconfigure_deps_vars.cmake b/CMakeModules/AFconfigure_deps_vars.cmake
-index aac332f5a..e9e711159 100644
---- a/CMakeModules/AFconfigure_deps_vars.cmake
-+++ b/CMakeModules/AFconfigure_deps_vars.cmake
-@@ -94,7 +94,7 @@ macro(af_dep_check_and_populate dep_prefix)
-         URL            ${adcp_args_URI}
-         URL_HASH       ${adcp_args_REF}
-         DOWNLOAD_COMMAND \"\"
--        UPDATE_DISCONNECTED ON
-+        UPDATE_COMMAND \"\"
-         SOURCE_DIR     "${ArrayFire_SOURCE_DIR}/extern/${dep_prefix}-src"
-         BINARY_DIR     "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-build"
-         SUBBUILD_DIR   "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-subbuild"
-@@ -104,7 +104,7 @@ macro(af_dep_check_and_populate dep_prefix)
-         QUIET
-         URL            ${adcp_args_URI}
-         DOWNLOAD_COMMAND \"\"
--        UPDATE_DISCONNECTED ON
-+        UPDATE_COMMAND \"\"
-         SOURCE_DIR     "${ArrayFire_SOURCE_DIR}/extern/${dep_prefix}-src"
-         BINARY_DIR     "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-build"
-         SUBBUILD_DIR   "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-subbuild"
-@@ -116,7 +116,7 @@ macro(af_dep_check_and_populate dep_prefix)
-         GIT_REPOSITORY ${adcp_args_URI}
-         GIT_TAG        ${adcp_args_REF}
-         DOWNLOAD_COMMAND \"\"
--        UPDATE_DISCONNECTED ON
-+        UPDATE_COMMAND \"\"
-         SOURCE_DIR     "${ArrayFire_SOURCE_DIR}/extern/${dep_prefix}-src"
-         BINARY_DIR     "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-build"
-         SUBBUILD_DIR   "${ArrayFire_BINARY_DIR}/extern/${dep_prefix}-subbuild"
diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
deleted file mode 100644
index 1a99df8bdf55..000000000000
--- a/pkgs/development/libraries/libepoxy/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  utilmacros,
-  python3,
-  libGL,
-  libX11,
-  x11Support ? !stdenv.hostPlatform.isDarwin,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libepoxy";
-  version = "1.5.10";
-
-  src =
-    with finalAttrs;
-    fetchFromGitHub {
-      owner = "anholt";
-      repo = pname;
-      rev = version;
-      sha256 = "sha256-gZiyPOW2PeTMILcPiUTqPUGRNlMM5mI1z9563v4SgEs=";
-    };
-
-  patches = [ ./libgl-path.patch ];
-
-  postPatch =
-    ''
-      patchShebangs src/*.py
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace src/dispatch_common.h --replace-fail "PLATFORM_HAS_GLX 0" "PLATFORM_HAS_GLX 1"
-    ''
-    # cgl_core and cgl_epoxy_api fail in darwin sandbox and on Hydra (because it's headless?)
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace test/meson.build \
-        --replace-fail "[ 'cgl_core', [ 'cgl_core.c' ] ]," "" \
-        --replace-fail "[ 'cgl_epoxy_api', [ 'cgl_epoxy_api.c' ] ]," ""
-    '';
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    utilmacros
-    python3
-  ];
-
-  buildInputs =
-    lib.optionals (x11Support && !stdenv.hostPlatform.isDarwin) [
-      libGL
-    ]
-    ++ lib.optionals x11Support [
-      libX11
-    ];
-
-  mesonFlags = [
-    "-Degl=${if (x11Support && !stdenv.hostPlatform.isDarwin) then "yes" else "no"}"
-    "-Dglx=${if x11Support then "yes" else "no"}"
-    "-Dtests=${lib.boolToString finalAttrs.finalPackage.doCheck}"
-    "-Dx11=${lib.boolToString x11Support}"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    x11Support && !stdenv.hostPlatform.isDarwin
-  ) ''-DLIBGL_PATH="${lib.getLib libGL}/lib"'';
-
-  doCheck = true;
-
-  passthru.tests = {
-    pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-    };
-  };
-
-  meta = with lib; {
-    description = "Library for handling OpenGL function pointer management";
-    homepage = "https://github.com/anholt/libepoxy";
-    license = licenses.mit;
-    maintainers = [ ];
-    platforms = platforms.unix;
-    pkgConfigModules = [ "epoxy" ];
-  };
-})
diff --git a/pkgs/development/libraries/libepoxy/libgl-path.patch b/pkgs/development/libraries/libepoxy/libgl-path.patch
deleted file mode 100644
index 8f38ee27174b..000000000000
--- a/pkgs/development/libraries/libepoxy/libgl-path.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/src/dispatch_common.c b/src/dispatch_common.c
-index b3e4f5f..303e8f5 100644
---- a/src/dispatch_common.c
-+++ b/src/dispatch_common.c
-@@ -310,6 +310,19 @@ get_dlopen_handle(void **handle, const char *lib_name, bool exit_on_fail, bool l
-             flags |= RTLD_NOLOAD;
- 
-         *handle = dlopen(lib_name, flags);
-+#ifdef LIBGL_PATH
-+        if (!*handle) {
-+          char pathbuf[sizeof(LIBGL_PATH) + 1 + 1024 + 1];
-+          int l = snprintf(pathbuf, sizeof(pathbuf), "%s/%s", LIBGL_PATH, lib_name);
-+          if (l < 0 || l >= sizeof(pathbuf)) {
-+            // This really shouldn't happen
-+            fprintf(stderr, "Error prefixing library pathname\n");
-+            exit(1);
-+          }
-+          *handle = dlopen(pathbuf, flags);
-+        }
-+#endif
-+
-         if (!*handle) {
-             if (exit_on_fail) {
-                 fprintf(stderr, "Couldn't open %s: %s\n", lib_name, dlerror());
diff --git a/pkgs/development/tools/devpi-client/default.nix b/pkgs/development/tools/devpi-client/default.nix
deleted file mode 100644
index ef2584ab99e9..000000000000
--- a/pkgs/development/tools/devpi-client/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  devpi-server,
-  git,
-  glibcLocales,
-  python3,
-  fetchPypi,
-  nix-update-script,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "devpi-client";
-  version = "7.2.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "devpi-client";
-    inherit version;
-    hash = "sha256-wUM2hFjDh4unvuah2bQY4uZZVxo4VmFPWNdriigmnXs=";
-  };
-
-  build-system = with python3.pkgs; [
-    setuptools
-    setuptools-changelog-shortener
-  ];
-
-  buildInputs = [ glibcLocales ];
-
-  dependencies = with python3.pkgs; [
-    build
-    check-manifest
-    devpi-common
-    iniconfig
-    pkginfo
-    pluggy
-    platformdirs
-  ];
-
-  nativeCheckInputs =
-    [
-      devpi-server
-      git
-    ]
-    ++ (with python3.pkgs; [
-      mercurial
-      mock
-      pypitoken
-      pytestCheckHook
-      sphinx
-      virtualenv
-      webtest
-      wheel
-    ]);
-
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
-  pytestFlagsArray = [
-    # --fast skips tests which try to start a devpi-server improperly
-    "--fast"
-  ];
-
-  LC_ALL = "en_US.UTF-8";
-
-  __darwinAllowLocalNetworking = true;
-
-  pythonImportsCheck = [ "devpi" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Client for devpi, a pypi index server and packaging meta tool";
-    homepage = "http://doc.devpi.net";
-    changelog = "https://github.com/devpi/devpi/blob/client-${version}/client/CHANGELOG";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      lewo
-      makefu
-    ];
-    mainProgram = "devpi";
-  };
-}
diff --git a/pkgs/development/tools/rust/cargo-vet/default.nix b/pkgs/development/tools/rust/cargo-vet/default.nix
deleted file mode 100644
index 25bde7e2bbd2..000000000000
--- a/pkgs/development/tools/rust/cargo-vet/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "cargo-vet";
-  version = "0.10.1";
-
-  src = fetchFromGitHub {
-    owner = "mozilla";
-    repo = "cargo-vet";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-HSEhFCcdC79OA8MP73De+iLIjcr1XMHxfJ9a1Q3JJYI=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-+X6DLxWPWMcGzJMVZAj3C5P5MyywIb4ml0Jsyo9/uAE=";
-
-  # the test_project tests require internet access
-  checkFlags = [ "--skip=test_project" ];
-
-  meta = {
-    description = "Tool to help projects ensure that third-party Rust dependencies have been audited by a trusted source";
-    mainProgram = "cargo-vet";
-    homepage = "https://mozilla.github.io/cargo-vet";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
-    maintainers = with lib.maintainers; [
-      figsoda
-      jk
-      matthiasbeyer
-    ];
-  };
-})
diff --git a/pkgs/development/tools/tarmac/default.nix b/pkgs/development/tools/tarmac/default.nix
deleted file mode 100644
index f6290f51195d..000000000000
--- a/pkgs/development/tools/tarmac/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  openssl,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "tarmac";
-  version = "0.8.2";
-
-  src = fetchFromGitHub {
-    owner = "Roblox";
-    repo = "tarmac";
-    tag = "v${version}";
-    hash = "sha256-WBkdC5YzZPtqQ9khxmvSFBHhZzfjICWkFcdi1PNsj5g=";
-  };
-
-  useFetchCargoVendor = true;
-
-  cargoHash = "sha256-u6EQLCdANSi1TBy2O1P5Ro5gJlfBjh/Xm7/uzCHtRu0=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ openssl ];
-
-  meta = {
-    description = "Resource compiler and asset manager for Roblox";
-    mainProgram = "tarmac";
-    longDescription = ''
-      Tarmac is a resource compiler and asset manager for Roblox projects.
-      It helps enable hermetic place builds when used with tools like Rojo.
-    '';
-    homepage = "https://github.com/Roblox/tarmac";
-    downloadPage = "https://github.com/Roblox/tarmac/releases/tag/v${version}";
-    changelog = "https://github.com/Roblox/tarmac/raw/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ wackbyte ];
-  };
-}
diff --git a/pkgs/games/gshogi/default.nix b/pkgs/games/gshogi/default.nix
deleted file mode 100644
index 3fdd60a5fa2c..000000000000
--- a/pkgs/games/gshogi/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  gobject-introspection,
-  gtk3,
-  python3,
-  wrapGAppsHook3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "gshogi";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "johncheetham";
-    repo = "gshogi";
-    rev = "v${version}";
-    hash = "sha256-EPOIYPSFAhilxuZeYfuZ4Cd29ReJs/E4KNF5/lyzbxs=";
-  };
-
-  doCheck = false; # no tests available
-
-  buildInputs = [
-    gtk3
-  ];
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    pygobject3
-    pycairo
-  ];
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  meta = with lib; {
-    homepage = "http://johncheetham.com/projects/gshogi/";
-    description = "Graphical implementation of the Shogi board game, also known as Japanese Chess";
-    mainProgram = "gshogi";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.ciil ];
-  };
-}
diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
deleted file mode 100644
index 1c8d0b852663..000000000000
--- a/pkgs/games/pysolfc/default.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  python311Packages,
-  desktop-file-utils,
-  freecell-solver,
-  black-hole-solver,
-  _experimental-update-script-combinators,
-  gitUpdater,
-}:
-
-python311Packages.buildPythonApplication rec {
-  pname = "pysolfc";
-  version = "3.2.0";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
-    hash = "sha256-0Thvg9sNNXkF0GJ03A4qt3yobezVtBsGT4U4Nd44Ftg=";
-  };
-
-  cardsets = stdenv.mkDerivation rec {
-    pname = "pysol-cardsets";
-    version = "3.0";
-
-    src = fetchzip {
-      url = "mirror://sourceforge/pysolfc/PySolFC-Cardsets-${version}.tar.bz2";
-      hash = "sha256-UP0dQjoZJg+iSKVOrWbkLj1KCzMWws8ZBVSBLly1a/Y=";
-    };
-
-    installPhase = ''
-      runHook preInstall
-      cp -r $src $out
-      runHook postInstall
-    '';
-  };
-
-  music = stdenv.mkDerivation rec {
-    pname = "pysol-music";
-    version = "4.50";
-
-    src = fetchzip {
-      url = "mirror://sourceforge/pysolfc/pysol-music-${version}.tar.xz";
-      hash = "sha256-sOl5U98aIorrQHJRy34s0HHaSW8hMUE7q84FMQAj5Yg=";
-    };
-
-    installPhase = ''
-      runHook preInstall
-      cp -r $src $out
-      runHook postInstall
-    '';
-  };
-
-  propagatedBuildInputs = with python311Packages; [
-    tkinter
-    six
-    random2
-    configobj
-    pysol-cards
-    attrs
-    pycotap
-    # optional :
-    pygame
-    freecell-solver
-    black-hole-solver
-    pillow
-  ];
-
-  patches = [ ./pysolfc-datadir.patch ];
-
-  nativeBuildInputs = [ desktop-file-utils ];
-
-  postInstall = ''
-    mkdir $out/share/PySolFC/cardsets
-    cp -r $cardsets/* $out/share/PySolFC/cardsets
-    cp -r $music/data/music $out/share/PySolFC
-  '';
-
-  # No tests in archive
-  doCheck = false;
-
-  passthru.updateScript = _experimental-update-script-combinators.sequence (
-    # Needed in order to work around requirement that only one updater with features enabled is in sequence
-    map (updater: updater.command) [
-      (gitUpdater {
-        url = "https://github.com/shlomif/PySolFC.git";
-        rev-prefix = "pysolfc-";
-      })
-      (gitUpdater {
-        url = "https://github.com/shlomif/PySolFC-CardSets.git";
-        attrPath = "pysolfc.cardsets";
-      })
-      (gitUpdater {
-        url = "https://github.com/shlomif/pysol-music.git";
-        attrPath = "pysolfc.music";
-      })
-    ]
-  );
-
-  meta = with lib; {
-    description = "A collection of more than 1000 solitaire card games";
-    mainProgram = "pysol.py";
-    homepage = "https://pysolfc.sourceforge.io";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/games/pysolfc/pysolfc-datadir.patch b/pkgs/games/pysolfc/pysolfc-datadir.patch
deleted file mode 100644
index d9f1cf4e09f5..000000000000
--- a/pkgs/games/pysolfc/pysolfc-datadir.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/pysollib/util.py b/pysollib/util.py
-index 8de3f00..26f4bc7 100644
---- a/pysollib/util.py
-+++ b/pysollib/util.py
-@@ -110,13 +110,7 @@ class DataLoader:
-         head, tail = os.path.split(argv0)
-         if not head:
-             head = os.curdir
--        # dir where placed startup script
--        path.append(head)
--        path.append(os.path.join(head, "data"))
--        path.append(os.path.join(head, os.pardir, "data"))
--        # dir where placed pysol package
--        path.append(os.path.join(sys.path[0], "data"))
--        path.append(os.path.join(sys.path[0], "pysollib", "data"))
-+        path.append(os.path.join(head, "..", "share", "PySolFC"))
-         # from settings.py
-         path.extend(DATA_DIRS)
-         # check path for valid directories
diff --git a/pkgs/tools/filesystems/catcli/default.nix b/pkgs/tools/filesystems/catcli/default.nix
deleted file mode 100644
index 2e330b671508..000000000000
--- a/pkgs/tools/filesystems/catcli/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "catcli";
-  version = "1.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "deadc0de6";
-    repo = pname;
-    tag = "v${version}";
-    hash = "sha256-dAt9NysH3q5YC+vO9XTnapBxFZmC4vWwJ8SxT9CzCQE=";
-  };
-
-  postPatch = "patchShebangs . ";
-
-  propagatedBuildInputs = with python3.pkgs; [
-    anytree
-    docopt
-    fusepy
-    pyfzf
-    types-docopt
-    cmd2
-    natsort
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
-
-  meta = with lib; {
-    description = "Command line catalog tool for your offline data";
-    mainProgram = "catcli";
-    homepage = "https://github.com/deadc0de6/catcli";
-    changelog = "https://github.com/deadc0de6/catcli/releases/tag/v${version}";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ petersjt014 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/tools/filesystems/ubidump/default.nix b/pkgs/tools/filesystems/ubidump/default.nix
deleted file mode 100644
index 72ef56fa47f8..000000000000
--- a/pkgs/tools/filesystems/ubidump/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication {
-  pname = "ubidump";
-  version = "0-unstable-2023-09-20";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "nlitsme";
-    repo = "ubidump";
-    rev = "c8cffcbb8c2d61ebece81dff643b8eccfe6d5642";
-    sha256 = "sha256-R568pV3bkdpNAexr8tfAbXVpvHEx/9r1KDWhDM+HyVg=";
-  };
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  dependencies = with python3.pkgs; [
-    setuptools # pkg_resources
-    python-lzo
-    crcmod
-  ];
-
-  meta = with lib; {
-    description = "View or extract the contents of UBIFS images";
-    homepage = "https://github.com/nlitsme/ubidump";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sgo ];
-    mainProgram = "ubidump";
-  };
-}
diff --git a/pkgs/tools/games/mymcplus/default.nix b/pkgs/tools/games/mymcplus/default.nix
deleted file mode 100644
index 4b64cd634fda..000000000000
--- a/pkgs/tools/games/mymcplus/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  fetchFromSourcehut,
-  python3Packages,
-  wrapGAppsHook3,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "mymcplus";
-  version = "3.0.5";
-
-  src = fetchFromSourcehut {
-    owner = "~thestr4ng3r";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-GFReOgM8zi5oyePpJm5HxtizUVqqUUINTRwyG/LGWB8=";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    pyopengl
-    wxpython
-  ];
-
-  meta = with lib; {
-    homepage = "https://git.sr.ht/~thestr4ng3r/mymcplus";
-    description = "PlayStation 2 memory card manager";
-    mainProgram = "mymcplus";
-    license = licenses.gpl3Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/tools/misc/opentimestamps-client/default.nix b/pkgs/tools/misc/opentimestamps-client/default.nix
deleted file mode 100644
index fcb4c7a0851a..000000000000
--- a/pkgs/tools/misc/opentimestamps-client/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "opentimestamps-client";
-  version = "0.7.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "opentimestamps";
-    repo = "opentimestamps-client";
-    tag = "opentimestamps-client-v${version}";
-    hash = "sha256-ny2svB8WcoUky8UfeilANo1DlS+f3o9RtV4YNmUwjJk=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    appdirs
-    gitpython
-    opentimestamps
-    pysocks
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "otsclient"
-  ];
-
-  meta = with lib; {
-    description = "Command-line tool to create and verify OpenTimestamps proofs";
-    homepage = "https://github.com/opentimestamps/opentimestamps-client";
-    changelog = "https://github.com/opentimestamps/opentimestamps-client/releases/tag/opentimestamps-client-v${version}";
-    license = licenses.lgpl3Only;
-    maintainers = with maintainers; [ erikarvstedt ];
-  };
-}
diff --git a/pkgs/tools/networking/pingu/default.nix b/pkgs/tools/networking/pingu/default.nix
deleted file mode 100644
index c5778b735bf4..000000000000
--- a/pkgs/tools/networking/pingu/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "pingu";
-  version = "0.0.5";
-
-  src = fetchFromGitHub {
-    owner = "sheepla";
-    repo = "pingu";
-    rev = "v${version}";
-    sha256 = "sha256-iAHj6/qaZgpTfrUZZ9qdsjiNMJ2zH0CzhR4TVSC9oLE=";
-  };
-
-  vendorHash = "sha256-xn6la6E0C5QASXxNee1Py/rBs4ls9X/ePeg4Q1e2UyU=";
-
-  meta = with lib; {
-    description = "Ping command implementation in Go but with colorful output and pingu ascii art";
-    homepage = "https://github.com/sheepla/pingu/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ CactiChameleon9 ];
-    mainProgram = "pingu";
-    # Doesn't build with Go toolchain >1.22, build error:
-    # 'link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg'.
-    broken = true;
-  };
-}
diff --git a/pkgs/tools/security/ecryptfs/default.nix b/pkgs/tools/security/ecryptfs/default.nix
deleted file mode 100644
index 2d94a4a27ba3..000000000000
--- a/pkgs/tools/security/ecryptfs/default.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  perl,
-  util-linux,
-  keyutils,
-  nss,
-  nspr,
-  python2,
-  pam,
-  enablePython ? false,
-  intltool,
-  makeWrapper,
-  coreutils,
-  bash,
-  gettext,
-  cryptsetup,
-  lvm2,
-  rsync,
-  which,
-  lsof,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ecryptfs";
-  version = "111";
-
-  src = fetchurl {
-    url = "https://launchpad.net/ecryptfs/trunk/${version}/+download/ecryptfs-utils_${version}.orig.tar.gz";
-    sha256 = "0zwq19siiwf09h7lwa7n7mgmrr8cxifp45lmwgcfr8c1gviv6b0i";
-  };
-
-  # TODO: replace wrapperDir below with from <nixos> config.security.wrapperDir;
-  wrapperDir = "/run/wrappers/bin";
-
-  postPatch = ''
-    FILES="$(grep -r '/bin/sh' src/utils -l; find src -name \*.c)"
-    for file in $FILES; do
-      substituteInPlace "$file" \
-        --replace /bin/mount ${util-linux}/bin/mount \
-        --replace /bin/umount ${util-linux}/bin/umount \
-        --replace /sbin/mount.ecryptfs_private ${wrapperDir}/mount.ecryptfs_private \
-        --replace /sbin/umount.ecryptfs_private ${wrapperDir}/umount.ecryptfs_private \
-        --replace /sbin/mount.ecryptfs $out/sbin/mount.ecryptfs \
-        --replace /sbin/umount.ecryptfs $out/sbin/umount.ecryptfs \
-        --replace /usr/bin/ecryptfs-rewrite-file $out/bin/ecryptfs-rewrite-file \
-        --replace /usr/bin/ecryptfs-mount-private $out/bin/ecryptfs-mount-private \
-        --replace /usr/bin/ecryptfs-setup-private $out/bin/ecryptfs-setup-private \
-        --replace /sbin/cryptsetup ${cryptsetup}/sbin/cryptsetup \
-        --replace /sbin/dmsetup ${lvm2}/sbin/dmsetup \
-        --replace /sbin/unix_chkpwd ${wrapperDir}/unix_chkpwd \
-        --replace /bin/bash ${bash}/bin/bash
-    done
-  '';
-
-  configureFlags = [ " --disable-openssl" ] ++ lib.optionals (!enablePython) [ "--disable-pywrap" ];
-
-  nativeBuildInputs =
-    [
-      pkg-config
-      makeWrapper
-      intltool
-    ]
-    # if python2 support is requested, it is needed at builtime as well as runtime.
-    ++ lib.optionals (enablePython) [ python2 ];
-  buildInputs = [
-    perl
-    nss
-    nspr
-    pam
-  ] ++ lib.optionals (enablePython) [ python2 ];
-  propagatedBuildInputs = [
-    coreutils
-    gettext
-    cryptsetup
-    lvm2
-    rsync
-    keyutils
-    which
-  ];
-
-  postInstall = ''
-    FILES="$(grep -r '/bin/sh' $out/bin -l)"
-    for file in $FILES; do
-      wrapProgram $file \
-        --prefix PATH ":" "${coreutils}/bin" \
-        --prefix PATH ":" "${gettext}/bin" \
-        --prefix PATH ":" "${rsync}/bin" \
-        --prefix PATH ":" "${keyutils}/bin" \
-        --prefix PATH ":" "${which}/bin" \
-        --prefix PATH ":" "${lsof}/bin" \
-        --prefix PATH ":" "$out/bin"
-    done
-  '';
-
-  passthru.tests = { inherit (nixosTests) ecryptfs; };
-
-  meta = with lib; {
-    description = "Enterprise-class stacked cryptographic filesystem";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ obadz ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6be7b7913055..07e582472069 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -357,8 +357,6 @@ with pkgs;
 
   copilot-language-server-fhs = copilot-language-server.fhs;
 
-  databricks-sql-cli = callPackage ../applications/misc/databricks-sql-cli { };
-
   deck = callPackage ../by-name/de/deck/package.nix {
     buildGoModule = buildGo123Module;
   };
@@ -399,8 +397,6 @@ with pkgs;
 
   inherit (gridlock) nyarr;
 
-  html5validator = callPackage ../applications/misc/html5validator { };
-
   inspec = callPackage ../tools/misc/inspec { };
 
   lshw-gui = lshw.override { withGUI = true; };
@@ -1170,8 +1166,6 @@ with pkgs;
 
   mpy-utils = python3Packages.callPackage ../tools/misc/mpy-utils { };
 
-  mymcplus = callPackage ../tools/games/mymcplus { };
-
   networkd-notify = python3Packages.callPackage ../tools/networking/networkd-notify {
     systemd = pkgs.systemd;
   };
@@ -1201,8 +1195,6 @@ with pkgs;
 
   shaperglot = with python3Packages; toPythonApplication shaperglot;
 
-  snagboot = callPackage ../applications/misc/snagboot { };
-
   slipstream = callPackage ../tools/games/slipstream {
     jdk = jdk8;
   };
@@ -1387,8 +1379,6 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  gitmux = callPackage ../applications/version-management/gitmux { };
-
   gittyup = libsForQt5.callPackage ../applications/version-management/gittyup { };
 
   lucky-commit = callPackage ../applications/version-management/lucky-commit {
@@ -1848,8 +1838,6 @@ with pkgs;
 
   certipy = with python3Packages; toPythonApplication certipy-ad;
 
-  catcli = callPackage ../tools/filesystems/catcli { };
-
   chipsec = callPackage ../tools/security/chipsec {
     kernel = null;
     withDriver = false;
@@ -2205,8 +2193,6 @@ with pkgs;
 
   catch2_3 = callPackage ../development/libraries/catch2/3.nix { };
 
-  cardpeek = callPackage ../applications/misc/cardpeek { };
-
   ceres-solver = callPackage ../development/libraries/ceres-solver {
     gflags = null; # only required for examples/tests
   };
@@ -2228,8 +2214,6 @@ with pkgs;
 
   cloud-init = callPackage ../tools/virtualization/cloud-init { inherit systemd; };
 
-  cloudflared = callPackage ../applications/networking/cloudflared { };
-
   clingo = callPackage ../applications/science/logic/potassco/clingo.nix { };
 
   clingcon = callPackage ../applications/science/logic/potassco/clingcon.nix { };
@@ -2350,8 +2334,6 @@ with pkgs;
     enableSSH = true;
   };
 
-  easyabc = callPackage ../applications/audio/easyabc { };
-
   easyaudiosync = qt6Packages.callPackage ../applications/audio/easyaudiosync { };
 
   easycrypt = callPackage ../applications/science/logic/easycrypt {
@@ -3235,8 +3217,6 @@ with pkgs;
 
   dvtm-unstable = callPackage ../tools/misc/dvtm/unstable.nix { };
 
-  ecryptfs = callPackage ../tools/security/ecryptfs { };
-
   eid-mw = callPackage ../tools/security/eid-mw {
     autoreconfHook = buildPackages.autoreconfHook269;
   };
@@ -4827,8 +4807,6 @@ with pkgs;
 
   pinentry_mac = callPackage ../tools/security/pinentry/mac.nix { };
 
-  pingu = callPackage ../tools/networking/pingu { };
-
   pinnwand = callPackage ../servers/pinnwand { };
 
   piping-server-rust = callPackage ../servers/piping-server-rust {
@@ -5424,12 +5402,8 @@ with pkgs;
     python3Packages.callPackage ../applications/misc/twitch-chat-downloader
       { };
 
-  twtxt = callPackage ../applications/networking/twtxt { };
-
   twurl = callPackage ../tools/misc/twurl { };
 
-  ubidump = callPackage ../tools/filesystems/ubidump { };
-
   ubpm = libsForQt5.callPackage ../applications/misc/ubpm { };
 
   uftraceFull = uftrace.override {
@@ -5922,8 +5896,6 @@ with pkgs;
     llvmPackages = crystal.llvmPackages;
   };
 
-  devpi-client = callPackage ../development/tools/devpi-client { };
-
   devpi-server = python3Packages.callPackage ../development/tools/devpi-server { };
 
   dprint-plugins = recurseIntoAttrs (callPackage ../by-name/dp/dprint/plugins { });
@@ -6996,7 +6968,6 @@ with pkgs;
   cargo-udeps = callPackage ../development/tools/rust/cargo-udeps {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
   };
-  cargo-vet = callPackage ../development/tools/rust/cargo-vet { };
   cargo-watch = callPackage ../development/tools/rust/cargo-watch {
     inherit (darwin.apple_sdk.frameworks) Foundation Cocoa;
   };
@@ -8524,8 +8495,6 @@ with pkgs;
     )
       haskellPackages.haskell-ci;
 
-  nimbo = callPackage ../applications/misc/nimbo { };
-
   nixbang = callPackage ../development/tools/misc/nixbang {
     pythonPackages = python3Packages;
   };
@@ -8751,8 +8720,6 @@ with pkgs;
     stdenv = gccStdenv;
   };
 
-  tarmac = callPackage ../development/tools/tarmac { };
-
   teensyduino = arduino-core.override {
     withGui = true;
     withTeensyduino = true;
@@ -8924,8 +8891,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) PCSC;
   };
 
-  arrayfire = callPackage ../development/libraries/arrayfire { };
-
   asio_1_10 = callPackage ../development/libraries/asio/1.10.nix { };
   asio = callPackage ../development/libraries/asio { };
 
@@ -9172,8 +9137,6 @@ with pkgs;
   };
   enchant = enchant2;
 
-  libepoxy = callPackage ../development/libraries/libepoxy { };
-
   factorPackages-0_99 = callPackage ./factor-packages.nix {
     factor-unwrapped = callPackage ../development/compilers/factor-lang/0.99.nix { };
   };
@@ -13672,8 +13635,6 @@ with pkgs;
 
   airwave = libsForQt5.callPackage ../applications/audio/airwave { };
 
-  alembic = callPackage ../development/libraries/alembic { };
-
   amarok = libsForQt5.callPackage ../applications/audio/amarok { };
   amarok-kf5 = amarok; # for compatibility
 
@@ -15585,8 +15546,6 @@ with pkgs;
 
   openscad = libsForQt5.callPackage ../applications/graphics/openscad { };
 
-  opentimestamps-client = callPackage ../tools/misc/opentimestamps-client { };
-
   opentoonz = libsForQt5.callPackage ../applications/graphics/opentoonz { };
 
   opentx = libsForQt5.callPackage ../applications/misc/opentx { };
@@ -16019,8 +15978,6 @@ with pkgs;
     inherit (xfce) xfce4-dev-tools;
   };
 
-  ly = callPackage ../applications/display-managers/ly { };
-
   curaengine_stable = callPackage ../applications/misc/curaengine/stable.nix { };
 
   curaengine = callPackage ../applications/misc/curaengine {
@@ -16315,8 +16272,6 @@ with pkgs;
 
   trojita = libsForQt5.callPackage ../applications/networking/mailreaders/trojita { };
 
-  tunefish = callPackage ../applications/audio/tunefish { };
-
   tuxclocker = libsForQt5.callPackage ../applications/misc/tuxclocker {
     tuxclocker-plugins = tuxclocker-plugins-with-unfree;
   };
@@ -17231,8 +17186,6 @@ with pkgs;
 
   gscrabble = python3Packages.callPackage ../games/gscrabble { };
 
-  gshogi = callPackage ../games/gshogi { };
-
   qtads = qt5.callPackage ../games/qtads { };
 
   ibmcloud-cli = callPackage ../tools/admin/ibmcloud-cli { stdenv = stdenvNoCC; };
@@ -17406,8 +17359,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  pysolfc = callPackage ../games/pysolfc { };
-
   quake3wrapper = callPackage ../games/quake3/wrapper { };
 
   quake3demo = quake3wrapper {
@@ -18382,8 +18333,6 @@ with pkgs;
     inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
   };
 
-  nextinspace = callPackage ../applications/science/misc/nextinspace { };
-
   ns-3 = callPackage ../development/libraries/science/networking/ns-3 { python = python3; };
 
   rink = callPackage ../applications/science/misc/rink {
@@ -18983,8 +18932,6 @@ with pkgs;
 
   terraform-landscape = callPackage ../applications/networking/cluster/terraform-landscape { };
 
-  tftui = callPackage ../applications/networking/cluster/tftui { };
-
   trufflehog = callPackage ../tools/security/trufflehog {
     buildGoModule = buildGo123Module;
   };
