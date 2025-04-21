From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex-htpc: init at 1.71.1
Date: Mon, 21 Apr 2025 21:56:07 +0000
Message-ID: <400661.patch.05d1ce858b12@nixpkgs.nixlore.dev>
In-Reply-To: <400661@nixpkgs.nixlore.dev>
References: <400661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400661/commits/05d1ce858b12b15b7a0f6ec896ffdaa36fa508fb
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-htpc/package.nix | 166 ++++++++++++++++++++++++++
 pkgs/by-name/pl/plex-htpc/update.sh   |  71 +++++++++++
 2 files changed, 237 insertions(+)
 create mode 100644 pkgs/by-name/pl/plex-htpc/package.nix
 create mode 100755 pkgs/by-name/pl/plex-htpc/update.sh

diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
new file mode 100644
index 000000000000..9c7332c7c405
--- /dev/null
+++ b/pkgs/by-name/pl/plex-htpc/package.nix
@@ -0,0 +1,166 @@
+{
+  alsa-lib,
+  autoPatchelfHook,
+  buildFHSEnv,
+  elfutils,
+  extraEnv ? { },
+  fetchurl,
+  ffmpeg_6-headless,
+  lib,
+  libdrm,
+  libgbm,
+  libpulseaudio,
+  libva,
+  libxkbcommon,
+  libxml2_13,
+  makeShellWrapper,
+  minizip,
+  nss,
+  squashfsTools,
+  stdenv,
+  writeShellScript,
+  xkeyboard_config,
+  xorg,
+}:
+let
+  pname = "plex-htpc";
+  version = "1.71.1";
+  rev = "73";
+  meta = {
+    homepage = "https://plex.tv/";
+    description = "Plex HTPC client for the big screen";
+    longDescription = ''
+      Plex HTPC for Linux is your client for playing on your Linux computer
+      connected to the big screen. It features a 10-foot interface with a
+      powerful playback engine.
+    '';
+    maintainers = with lib.maintainers; [ detroyejr ];
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "plex-htpc";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+  plex-htpc = stdenv.mkDerivation {
+    inherit pname version meta;
+
+    src = fetchurl {
+      url = "https://api.snapcraft.io/api/v1/snaps/download/81OP06hEXlwmMrpMAhe5hyLy5bQ9q6Kz_${rev}.snap";
+      hash = "sha512-n9pXRx8s6AwhIJm7PmUIOB8pXqzyNFzdmwJMonQ4WzWvA5tPI27x0slQ6WUxRBQJoLScGckyGAFxIGWRylNr3g==";
+    };
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+      makeShellWrapper
+      squashfsTools
+    ];
+
+    buildInputs = [
+      elfutils
+      ffmpeg_6-headless
+      libgbm
+      libpulseaudio
+      libva
+      libxkbcommon
+      libxml2_13
+      minizip
+      nss
+      stdenv.cc.cc
+      xorg.libXcomposite
+      xorg.libXdamage
+      xorg.libXinerama
+      xorg.libXrandr
+      xorg.libXrender
+      xorg.libXtst
+      xorg.libxshmfence
+      xorg.xcbutilimage
+      xorg.xcbutilkeysyms
+      xorg.xcbutilrenderutil
+      xorg.xcbutilwm
+      xorg.xrandr
+    ];
+
+    strictDeps = true;
+
+    unpackPhase = ''
+      runHook preUnpack
+      unsquashfs "$src"
+      cd squashfs-root
+      runHook postUnpack
+    '';
+
+    dontStrip = true;
+    dontWrapQtApps = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r . $out
+      rm -r $out/etc
+      rm -r $out/usr
+
+      # flatpak removes these during installation.
+      rm -r $out/lib/dri
+      rm $out/lib/libpciaccess.so*
+      rm $out/lib/libswresample.so*
+      rm $out/lib/libva-*.so*
+      rm $out/lib/libva.so*
+      rm $out/lib/libEGL.so*
+      rm $out/lib/libdrm.so*
+      rm $out/lib/libdrm*
+
+      # Keep some dependencies from the snap.
+      cp usr/lib/x86_64-linux-gnu/liblcms2.so.2 $out/lib/liblcms2.so.2
+      cp usr/lib/x86_64-linux-gnu/libjbig.so.0 $out/lib/libjbig.so.0
+      cp usr/lib/x86_64-linux-gnu/libjpeg.so.8 $out/lib/libjpeg.so.8
+      cp usr/lib/x86_64-linux-gnu/libpci.so.3 $out/lib/libpci.so.3
+      cp usr/lib/x86_64-linux-gnu/libsnappy.so.1 $out/lib/libsnappy.so.1
+      cp usr/lib/x86_64-linux-gnu/libtiff.so.5 $out/lib/libtiff.so.5
+      cp usr/lib/x86_64-linux-gnu/libwebp.so.6 $out/lib/libwebp.so.6
+      cp usr/lib/x86_64-linux-gnu/libxkbfile.so.1 $out/lib/libxkbfile.so.1
+      cp usr/lib/x86_64-linux-gnu/libxslt.so.1 $out/lib/libxslt.so.1
+
+      runHook postInstall
+    '';
+  };
+in
+buildFHSEnv {
+  inherit pname version meta;
+  targetPkgs = pkgs: [
+    alsa-lib
+    libdrm
+    xkeyboard_config
+  ];
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications $out/share/icons/hicolor/scalable/apps
+    install -m 444 -D ${plex-htpc}/meta/gui/plex-htpc.desktop $out/share/applications/plex-htpc.desktop
+    substituteInPlace $out/share/applications/plex-htpc.desktop \
+      --replace-fail \
+      'Icon=''${SNAP}/meta/gui/icon.png' \
+      'Icon=${plex-htpc}/meta/gui/icon.png'
+  '';
+
+  runScript = writeShellScript "plex-htpc.sh" ''
+    # Widevine won't download unless this directory exists.
+    mkdir -p $HOME/.cache/plex/
+
+    # Copy the sqlite plugin database on first run.
+    PLEX_DB="$HOME/.local/share/plex/Plex Media Server/Plug-in Support/Databases"
+    if [[ ! -d "$PLEX_DB" ]]; then
+      mkdir -p "$PLEX_DB"
+      cp "${plex-htpc}/resources/com.plexapp.plugins.library.db" "$PLEX_DB"
+    fi
+
+    # db files should have write access.
+    chmod --recursive 750 "$PLEX_DB"
+
+    # These environment variables sometimes silently cause plex to crash.
+    unset QT_QPA_PLATFORM QT_STYLE_OVERRIDE
+
+    set -o allexport
+    ${lib.toShellVars extraEnv}
+    set +o allexport
+    exec ${plex-htpc}/Plex.sh
+  '';
+  passthru.updateScript = ./update.sh;
+}
diff --git a/pkgs/by-name/pl/plex-htpc/update.sh b/pkgs/by-name/pl/plex-htpc/update.sh
new file mode 100755
index 000000000000..687e7e3fd715
--- /dev/null
+++ b/pkgs/by-name/pl/plex-htpc/update.sh
@@ -0,0 +1,71 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p curl jq git gnused gnugrep
+
+
+# executing this script without arguments will
+# - find the newest stable plex-htpc version avaiable on snapcraft (https://snapcraft.io/plex-htpc)
+# - read the current plex-htpc version from the current nix expression
+# - update the nix expression if the versions differ
+# - try to build the updated version, exit if that fails
+# - give instructions for upstreaming
+
+# As an optional argument you can specify the snapcraft channel to update to.
+# Default is `stable` and only stable updates should be pushed to nixpkgs. For
+# testing you may specify `candidate` or `edge`.
+
+
+channel="${1:-stable}" # stable/candidate/edge
+nixpkgs="$(git rev-parse --show-toplevel)"
+plex_nix="$nixpkgs/pkgs/by-name/pl/plex-htpc/package.nix"
+
+
+#
+# find the newest stable plex-htpc version avaiable on snapcraft
+#
+
+# create bash array from snap info
+snap_info=($(
+  curl -s -H 'X-Ubuntu-Series: 16' \
+    "https://api.snapcraft.io/api/v1/snaps/details/plex-htpc?channel=$channel" \
+  | jq --raw-output \
+    '.revision,.download_sha512,.version,.last_updated'
+))
+
+# "revision" is the actual version identifier on snapcraft, the "version" is
+# just for human consumption. Revision is just an integer that gets increased
+# by one every (stable or unstable) release.
+revision="${snap_info[0]}"
+# We need to escape the slashes
+hash="$(nix-hash --to-sri --type sha512 ${snap_info[1]} | sed 's|/|\\/|g')"
+upstream_version="${snap_info[2]}"
+last_updated="${snap_info[3]}"
+echo "Latest $channel release is $upstream_version from $last_updated."
+#
+# read the current plex-htpc version from the currently *committed* nix expression
+#
+
+current_version=$(
+  grep 'version\s*=' "$plex_nix" \
+  | sed -Ene 's/.*"(.*)".*/\1/p'
+)
+
+echo "Current version: $current_version"
+
+#
+# update the nix expression if the versions differ
+#
+
+if [[ "$current_version" == "$upstream_version" ]]; then
+  echo "Plex is already up-to-date"
+  exit 0
+fi
+
+echo "Updating from ${current_version} to ${upstream_version}, released on ${last_updated}"
+
+# search-and-replace revision, hash and version
+sed --regexp-extended \
+  -e 's/rev\s*=\s*"[0-9]+"\s*;/rev = "'"${revision}"'";/' \
+  -e 's/hash\s*=\s*"[^"]*"\s*;/hash = "'"${hash}"'";/' \
+  -e 's/version\s*=\s*".*"\s*;/version = "'"${upstream_version}"'";/' \
+  -i "$plex_nix"
+
