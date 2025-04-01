From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: rename to signal-desktop-bin
Date: Tue, 01 Apr 2025 21:20:53 +0000
Message-ID: <395301.patch.9d4eae5ed206@nixpkgs.nixlore.dev>
In-Reply-To: <395301@nixpkgs.nixlore.dev>
References: <395301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395301/commits/9d4eae5ed206647e73dab1d941ee08b95a4f7d06
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../si/signal-desktop-bin/copy-noto-emoji.py  | 118 +++++++
 .../by-name/si/signal-desktop-bin/generic.nix | 292 ++++++++++++++++++
 .../by-name/si/signal-desktop-bin/package.nix |   7 +
 .../si/signal-desktop-bin/pyproject.toml      |  15 +
 .../signal-desktop-aarch64.nix                |  15 +
 .../signal-desktop-darwin.nix                 |  61 ++++
 .../si/signal-desktop-bin/signal-desktop.nix  |  12 +
 pkgs/by-name/si/signal-desktop-bin/update.sh  |  33 ++
 .../si/signal-desktop/copy-noto-emoji.py      | 118 -------
 pkgs/by-name/si/signal-desktop/generic.nix    | 292 ------------------
 pkgs/by-name/si/signal-desktop/package.nix    |   7 -
 pkgs/by-name/si/signal-desktop/pyproject.toml |  15 -
 .../signal-desktop/signal-desktop-aarch64.nix |  15 -
 .../signal-desktop/signal-desktop-darwin.nix  |  61 ----
 .../si/signal-desktop/signal-desktop.nix      |  12 -
 pkgs/by-name/si/signal-desktop/update.sh      |  33 --
 pkgs/top-level/aliases.nix                    |   1 +
 17 files changed, 554 insertions(+), 553 deletions(-)
 create mode 100644 pkgs/by-name/si/signal-desktop-bin/copy-noto-emoji.py
 create mode 100644 pkgs/by-name/si/signal-desktop-bin/generic.nix
 create mode 100644 pkgs/by-name/si/signal-desktop-bin/package.nix
 create mode 100644 pkgs/by-name/si/signal-desktop-bin/pyproject.toml
 create mode 100644 pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix
 create mode 100644 pkgs/by-name/si/signal-desktop-bin/signal-desktop-darwin.nix
 create mode 100644 pkgs/by-name/si/signal-desktop-bin/signal-desktop.nix
 create mode 100755 pkgs/by-name/si/signal-desktop-bin/update.sh
 delete mode 100644 pkgs/by-name/si/signal-desktop/copy-noto-emoji.py
 delete mode 100644 pkgs/by-name/si/signal-desktop/generic.nix
 delete mode 100644 pkgs/by-name/si/signal-desktop/package.nix
 delete mode 100644 pkgs/by-name/si/signal-desktop/pyproject.toml
 delete mode 100644 pkgs/by-name/si/signal-desktop/signal-desktop-aarch64.nix
 delete mode 100644 pkgs/by-name/si/signal-desktop/signal-desktop-darwin.nix
 delete mode 100644 pkgs/by-name/si/signal-desktop/signal-desktop.nix
 delete mode 100755 pkgs/by-name/si/signal-desktop/update.sh

diff --git a/pkgs/by-name/si/signal-desktop-bin/copy-noto-emoji.py b/pkgs/by-name/si/signal-desktop-bin/copy-noto-emoji.py
new file mode 100644
index 000000000000..393519e5c1f0
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop-bin/copy-noto-emoji.py
@@ -0,0 +1,118 @@
+"""Copy Noto Color Emoji PNGs into an extracted Signal ASAR archive.
+
+Signal loads small Apple emoji PNGs directly from
+`node_modules/emoji-datasource-apple/img/apple/64`, and downloads and
+caches large Apple emoji WebP files in `.proto` bundles on the fly. The
+latter are not a copyright concern for the Nixpkgs cache, but would
+result in inconsistent presentation between small and large emoji.
+
+We skip the complexity and buy some additional privacy by replacing the
+`emoji://jumbo?emoji=` URL prefix with a `file://` path to the copied
+PNGs inside the ASAR archive, and linking the `node_modules` PNG paths
+directly to them.
+"""
+
+import json
+import shutil
+import sys
+from pathlib import Path
+
+
+def signal_name_to_emoji(signal_emoji_name: str) -> str:
+    r"""Return the emoji corresponding to a Signal emoji name.
+
+    Signal emoji names are concatenations of UTF‐16 code units,
+    represented in lowercase big‐endian hex padded to four digits.
+
+    >>> signal_name_to_emoji("d83dde36200dd83cdf2bfe0f")
+    '😶‍🌫️'
+    >>> b"\xd8\x3d\xde\x36\x20\x0d\xd8\x3c\xdf\x2b\xfe\x0f".decode("utf-16-be")
+    '😶‍🌫️'
+    """
+    hex_bytes = zip(signal_emoji_name[::2], signal_emoji_name[1::2])
+    emoji_utf_16_be = bytes(
+        int("".join(hex_pair), 16) for hex_pair in hex_bytes
+    )
+    return emoji_utf_16_be.decode("utf-16-be")
+
+
+def emoji_to_noto_name(emoji: str) -> str:
+    r"""Return the Noto emoji name of an emoji.
+
+    Noto emoji names are underscore‐separated Unicode scalar values,
+    represented in lowercase big‐endian hex padded to at least four
+    digits. Any U+FE0F variant selectors are omitted.
+
+    >>> emoji_to_noto_name("😶‍🌫️")
+    '1f636_200d_1f32b'
+    >>> emoji_to_noto_name("\U0001f636\u200d\U0001f32b\ufe0f")
+    '1f636_200d_1f32b'
+    """
+    return "_".join(
+        f"{ord(scalar_value):04x}"
+        for scalar_value in emoji
+        if scalar_value != "\ufe0f"
+    )
+
+
+def emoji_to_emoji_data_name(emoji: str) -> str:
+    r"""Return the npm emoji-data emoji name of an emoji.
+
+    emoji-data emoji names are hyphen‐minus‐separated Unicode scalar
+    values, represented in lowercase big‐endian hex padded to at least
+    four digits.
+
+    >>> emoji_to_emoji_data_name("😶‍🌫️")
+    '1f636-200d-1f32b-fe0f'
+    >>> emoji_to_emoji_data_name("\U0001f636\u200d\U0001f32b\ufe0f")
+    '1f636-200d-1f32b-fe0f'
+    """
+    return "-".join(f"{ord(scalar_value):04x}" for scalar_value in emoji)
+
+
+def _main() -> None:
+    noto_png_path, asar_root = (Path(arg) for arg in sys.argv[1:])
+    asar_root = asar_root.absolute()
+
+    out_path = asar_root / "images" / "nixpkgs-emoji"
+    out_path.mkdir(parents=True)
+
+    emoji_data_out_path = (
+        asar_root
+        / "node_modules"
+        / "emoji-datasource-apple"
+        / "img"
+        / "apple"
+        / "64"
+    )
+    emoji_data_out_path.mkdir(parents=True)
+
+    jumbomoji_json_path = asar_root / "build" / "jumbomoji.json"
+    with jumbomoji_json_path.open() as jumbomoji_json_file:
+        jumbomoji_packs = json.load(jumbomoji_json_file)
+
+    for signal_emoji_names in jumbomoji_packs.values():
+        for signal_emoji_name in signal_emoji_names:
+            emoji = signal_name_to_emoji(signal_emoji_name)
+
+            try:
+                shutil.copy(
+                    noto_png_path / f"emoji_u{emoji_to_noto_name(emoji)}.png",
+                    out_path / emoji,
+                )
+            except FileNotFoundError:
+                print(
+                    f"Missing Noto emoji: {emoji} {signal_emoji_name}",
+                    file=sys.stderr,
+                )
+                continue
+
+            (
+                emoji_data_out_path / f"{emoji_to_emoji_data_name(emoji)}.png"
+            ).symlink_to(out_path / emoji)
+
+    print(out_path.relative_to(asar_root))
+
+
+if __name__ == "__main__":
+    _main()
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
new file mode 100644
index 000000000000..9478ac430f02
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -0,0 +1,292 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  autoPatchelfHook,
+  noto-fonts-color-emoji,
+  dpkg,
+  libarchive,
+  asar,
+  rsync,
+  python3,
+  buildPackages,
+  nixosTests,
+  gtk3,
+  atk,
+  at-spi2-atk,
+  cairo,
+  pango,
+  pipewire,
+  gdk-pixbuf,
+  glib,
+  freetype,
+  fontconfig,
+  dbus,
+  libX11,
+  xorg,
+  libXi,
+  libXcursor,
+  libXdamage,
+  libXrandr,
+  libXcomposite,
+  libXext,
+  libXfixes,
+  libXrender,
+  libXtst,
+  libXScrnSaver,
+  nss,
+  nspr,
+  alsa-lib,
+  cups,
+  expat,
+  libuuid,
+  at-spi2-core,
+  libappindicator-gtk3,
+  libgbm,
+  # Runtime dependencies:
+  systemd,
+  libnotify,
+  libdbusmenu,
+  libpulseaudio,
+  xdg-utils,
+  wayland,
+}:
+
+{
+  pname,
+  libdir,
+  bindir,
+  extractPkg,
+  version,
+  hash,
+  url,
+}:
+
+let
+  inherit (stdenv) targetPlatform;
+  ARCH = if targetPlatform.isAarch64 then "arm64" else "x64";
+
+  # Noto Color Emoji PNG files for emoji replacement; see below.
+  noto-fonts-color-emoji-png = noto-fonts-color-emoji.overrideAttrs (prevAttrs: {
+    pname = "noto-fonts-color-emoji-png";
+
+    # The build produces 136×128 PNGs by default for arcane font
+    # reasons, but we want square PNGs.
+    buildFlags = prevAttrs.buildFlags or [ ] ++ [ "BODY_DIMENSIONS=128x128" ];
+
+    makeTargets = [ "compressed" ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/share
+      mv build/compressed_pngs $out/share/noto-fonts-color-emoji-png
+      python3 add_aliases.py --srcdir=$out/share/noto-fonts-color-emoji-png
+
+      runHook postInstall
+    '';
+  });
+in
+stdenv.mkDerivation rec {
+  inherit pname version;
+
+  # Please backport all updates to the stable channel.
+  # All releases have a limited lifetime and "expire" 90 days after the release.
+  # When releases "expire" the application becomes unusable until an update is
+  # applied. The expiration date for the current release can be extracted with:
+  # $ grep -a "^{\"buildExpiration" "${signal-desktop}/lib/${dir}/resources/app.asar"
+  # (Alternatively we could try to patch the asar archive, but that requires a
+  # few additional steps and might not be the best idea.)
+
+  src = fetchurl {
+    inherit url hash;
+    recursiveHash = true;
+    downloadToTemp = true;
+    nativeBuildInputs = [
+      (if ARCH == "x64" then dpkg else libarchive)
+      asar
+    ];
+    # Signal ships the Apple emoji set without a licence via an npm
+    # package and upstream does not seem terribly interested in fixing
+    # this; see:
+    #
+    # * <https://github.com/signalapp/Signal-Android/issues/5862>
+    # * <https://whispersystems.discoursehosting.net/t/signal-is-likely-violating-apple-license-terms-by-using-apple-emoji-in-the-sticker-creator-and-android-and-desktop-apps/52883>
+    #
+    # We work around this by replacing it with the Noto Color Emoji
+    # set, which is available under a FOSS licence and more likely to
+    # be used on a NixOS machine anyway. The Apple emoji are removed
+    # during `fetchurl` to ensure that the build doesn’t cache the
+    # unlicensed emoji files, but the rest of the work is done in the
+    # main derivation.
+    postFetch = ''
+      ${extractPkg}
+      asar extract "$out/${libdir}/resources/app.asar" $out/asar-contents
+      rm -r \
+        "$out/${libdir}/resources/app.asar"{,.unpacked} \
+        $out/asar-contents/node_modules/emoji-datasource-apple
+    '';
+  };
+
+  nativeBuildInputs = [
+    rsync
+    asar
+    python3
+    autoPatchelfHook
+    # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
+    # Has to use `makeShellWrapper` from `buildPackages` even though `makeShellWrapper` from the inputs is spliced because `propagatedBuildInputs` would pick the wrong one because of a different offset.
+    (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gtk3
+    libX11
+    libXScrnSaver
+    libXcomposite
+    libXcursor
+    libXdamage
+    libXext
+    libXfixes
+    libXi
+    libXrandr
+    libXrender
+    libXtst
+    libappindicator-gtk3
+    libpulseaudio
+    libnotify
+    libuuid
+    libgbm
+    nspr
+    nss
+    pango
+    systemd
+    xorg.libxcb
+    xorg.libxshmfence
+  ];
+
+  runtimeDependencies = [
+    (lib.getLib systemd)
+    libappindicator-gtk3
+    libnotify
+    libdbusmenu
+    pipewire
+    xdg-utils
+    wayland
+  ];
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  unpackPhase = ''
+    rsync -a --chmod=+w $src/ .
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+
+    mv usr/share $out/share
+    mv "${libdir}" "$out/lib/signal-desktop"
+
+    # Symlink to bin
+    mkdir -p $out/bin
+    ln -s "$out/lib/signal-desktop/signal-desktop" $out/bin/${meta.mainProgram}
+
+    # Create required symlinks:
+    ln -s libGLESv2.so "$out/lib/signal-desktop/libGLESv2.so.2"
+
+    # Copy the Noto Color Emoji PNGs into the ASAR contents. See `src`
+    # for the motivation, and the script for the technical details.
+    emojiPrefix=$(
+      python3 ${./copy-noto-emoji.py} \
+      ${noto-fonts-color-emoji-png}/share/noto-fonts-color-emoji-png \
+      asar-contents
+    )
+
+    # Replace the URL used for fetching large versions of emoji with
+    # the local path to our copied PNGs.
+    substituteInPlace asar-contents/preload.bundle.js \
+      --replace-fail \
+        'emoji://jumbo?emoji=' \
+        "file://$out/lib/signal-desktop/resources/app.asar/$emojiPrefix/"
+
+    # `asar(1)` copies files from the corresponding `.unpacked`
+    # directory when extracting, and will put them back in the modified
+    # archive if you don’t specify them again when repacking. Signal
+    # leaves their native `.node` libraries unpacked, so we match that.
+    asar pack \
+      --unpack '*.node' \
+      asar-contents \
+      "$out/lib/signal-desktop/resources/app.asar"
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+    )
+
+    # Fix the desktop link
+    substituteInPlace $out/share/applications/signal-desktop.desktop \
+      --replace-fail "/${bindir}/signal-desktop" ${meta.mainProgram} \
+      --replace-fail "StartupWMClass=Signal" "StartupWMClass=signal"
+
+    # Note: The following path contains bundled libraries:
+    # $out/lib/signal-desktop/resources/app.asar.unpacked/node_modules/
+    patchelf --add-needed ${libpulseaudio}/lib/libpulse.so "$out/lib/signal-desktop/resources/app.asar.unpacked/node_modules/@signalapp/ringrtc/build/linux/libringrtc-${ARCH}.node"
+  '';
+
+  passthru = {
+    # Tests if the application launches and waits for "Link your phone to Signal Desktop":
+    tests.application-launch = nixosTests.signal-desktop;
+    updateScript.command = [ ./update.sh ];
+  };
+
+  meta = {
+    description = "Private, simple, and secure messenger";
+    longDescription = ''
+      Signal Desktop is an Electron application that links with your
+      "Signal Android" or "Signal iOS" app.
+    '';
+    homepage = "https://signal.org/";
+    changelog = "https://github.com/signalapp/Signal-Desktop/releases/tag/v${version}";
+    license = [
+      lib.licenses.agpl3Only
+
+      # Various npm packages
+      lib.licenses.free
+    ];
+    maintainers = with lib.maintainers; [
+      mic92
+      equirosa
+      urandom
+      bkchr
+      teutat3s
+      emily
+      Gliczy
+    ];
+    mainProgram = pname;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/si/signal-desktop-bin/package.nix b/pkgs/by-name/si/signal-desktop-bin/package.nix
new file mode 100644
index 000000000000..f2faec1ccb35
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop-bin/package.nix
@@ -0,0 +1,7 @@
+{ stdenv, callPackage }:
+if stdenv.hostPlatform.system == "aarch64-linux" then
+  callPackage ./signal-desktop-aarch64.nix { }
+else if stdenv.hostPlatform.isDarwin then
+  callPackage ./signal-desktop-darwin.nix { }
+else
+  callPackage ./signal-desktop.nix { }
diff --git a/pkgs/by-name/si/signal-desktop-bin/pyproject.toml b/pkgs/by-name/si/signal-desktop-bin/pyproject.toml
new file mode 100644
index 000000000000..eeee9c7287a0
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop-bin/pyproject.toml
@@ -0,0 +1,15 @@
+[tool.mypy]
+files = ["*.py"]
+strict = true
+
+[tool.ruff]
+line-length = 80
+
+[tool.ruff.lint]
+select = ["ALL"]
+ignore = ["COM812", "D203", "D213", "ISC001", "T201"]
+allowed-confusables = ["‐"]
+
+[tool.ruff.format]
+docstring-code-format = true
+docstring-code-line-length = "dynamic"
diff --git a/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix
new file mode 100644
index 000000000000..9280347b8965
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix
@@ -0,0 +1,15 @@
+{ callPackage }:
+callPackage ./generic.nix { } {
+  pname = "signal-desktop";
+  version = "7.47.0-1";
+
+  libdir = "usr/lib64/signal-desktop";
+  bindir = "usr/bin";
+  extractPkg = ''
+    mkdir -p $out
+    bsdtar -xf $downloadedFile -C "$out"
+  '';
+
+  url = "https://download.copr.fedorainfracloud.org/results/useidel/signal-desktop/fedora-42-aarch64/08795262-signal-desktop/signal-desktop-7.47.0-1.fc42.aarch64.rpm";
+  hash = "sha256-CDj9OX6OfEzbP8kusqnWN+MCPPEi9u2Hj1LkpsCg3vI=";
+}
diff --git a/pkgs/by-name/si/signal-desktop-bin/signal-desktop-darwin.nix b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-darwin.nix
new file mode 100644
index 000000000000..b0ab336efd86
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-darwin.nix
@@ -0,0 +1,61 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  _7zz,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "signal-desktop";
+  version = "7.47.0";
+
+  src = fetchurl {
+    url = "https://updates.signal.org/desktop/signal-desktop-mac-universal-${finalAttrs.version}.dmg";
+    hash = "sha256-PP8D6D/DJiONJp0UNUSoy8zDwWGVWRRMsqfPTWQCgs8=";
+  };
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ _7zz ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r Signal.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript.command = [ ./update.sh ];
+  };
+
+  meta = {
+    description = "Private, simple, and secure messenger";
+    longDescription = ''
+      Signal Desktop is an Electron application that links with your
+      "Signal Android" or "Signal iOS" app.
+    '';
+    homepage = "https://signal.org/";
+    downloadPage = "https://signal.org/download/macos/";
+    changelog = "https://github.com/signalapp/Signal-Desktop/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      agpl3Only
+
+      # Various npm packages
+      free
+
+      # has non-redistributable Apple emoji packaged, see main derivation
+      unfree
+    ];
+    maintainers = with lib.maintainers; [ nickhu ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/si/signal-desktop-bin/signal-desktop.nix b/pkgs/by-name/si/signal-desktop-bin/signal-desktop.nix
new file mode 100644
index 000000000000..3f64c17b254a
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop-bin/signal-desktop.nix
@@ -0,0 +1,12 @@
+{ callPackage }:
+callPackage ./generic.nix { } rec {
+  pname = "signal-desktop";
+  version = "7.47.0";
+
+  libdir = "opt/Signal";
+  bindir = libdir;
+  extractPkg = "dpkg-deb -x $downloadedFile $out";
+
+  url = "https://updates.signal.org/desktop/apt/pool/s/signal-desktop/signal-desktop_${version}_amd64.deb";
+  hash = "sha256-rH1iuyVYoUNFvj2Z9DI5MXcX+sXjN2NSW2uaKafTO9M=";
+}
diff --git a/pkgs/by-name/si/signal-desktop-bin/update.sh b/pkgs/by-name/si/signal-desktop-bin/update.sh
new file mode 100755
index 000000000000..dc2c6864cec6
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop-bin/update.sh
@@ -0,0 +1,33 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash common-updater-scripts curl coreutils jq
+
+set -ex
+
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
+
+latestTag=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
+  "https://api.github.com/repos/signalapp/Signal-Desktop/releases/latest" \
+  | jq -r ".tag_name")
+latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
+
+latestBuildInfoAarch64=$(curl \
+  "https://copr.fedorainfracloud.org/api_3/package/?ownername=useidel&projectname=signal-desktop&packagename=signal-desktop&with_latest_succeeded_build=true" \
+  | jq '.builds.latest_succeeded')
+latestBuildAarch64=$(jq '.id' <<< $latestBuildInfoAarch64)
+latestVersionAarch64=$(jq -r '.source_package.version' <<< $latestBuildInfoAarch64)
+
+echo "Updating signal-desktop for x86_64-linux"
+update-source-version signal-desktop "$latestVersion" \
+  --system=x86_64-linux \
+  --file="$SCRIPT_DIR/signal-desktop.nix"
+
+echo "Updating signal-desktop for aarch64-linux"
+update-source-version signal-desktop "$latestVersionAarch64" "" \
+  "https://download.copr.fedorainfracloud.org/results/useidel/signal-desktop/fedora-42-aarch64/$(printf "%08d" $latestBuildAarch64)-signal-desktop/signal-desktop-$latestVersionAarch64.fc42.aarch64.rpm" \
+  --system=aarch64-linux \
+  --file="$SCRIPT_DIR/signal-desktop-aarch64.nix"
+
+echo "Updating signal-desktop for darwin"
+update-source-version signal-desktop "$latestVersion" \
+  --system=aarch64-darwin \
+  --file="$SCRIPT_DIR/signal-desktop-darwin.nix"
diff --git a/pkgs/by-name/si/signal-desktop/copy-noto-emoji.py b/pkgs/by-name/si/signal-desktop/copy-noto-emoji.py
deleted file mode 100644
index 393519e5c1f0..000000000000
--- a/pkgs/by-name/si/signal-desktop/copy-noto-emoji.py
+++ /dev/null
@@ -1,118 +0,0 @@
-"""Copy Noto Color Emoji PNGs into an extracted Signal ASAR archive.
-
-Signal loads small Apple emoji PNGs directly from
-`node_modules/emoji-datasource-apple/img/apple/64`, and downloads and
-caches large Apple emoji WebP files in `.proto` bundles on the fly. The
-latter are not a copyright concern for the Nixpkgs cache, but would
-result in inconsistent presentation between small and large emoji.
-
-We skip the complexity and buy some additional privacy by replacing the
-`emoji://jumbo?emoji=` URL prefix with a `file://` path to the copied
-PNGs inside the ASAR archive, and linking the `node_modules` PNG paths
-directly to them.
-"""
-
-import json
-import shutil
-import sys
-from pathlib import Path
-
-
-def signal_name_to_emoji(signal_emoji_name: str) -> str:
-    r"""Return the emoji corresponding to a Signal emoji name.
-
-    Signal emoji names are concatenations of UTF‐16 code units,
-    represented in lowercase big‐endian hex padded to four digits.
-
-    >>> signal_name_to_emoji("d83dde36200dd83cdf2bfe0f")
-    '😶‍🌫️'
-    >>> b"\xd8\x3d\xde\x36\x20\x0d\xd8\x3c\xdf\x2b\xfe\x0f".decode("utf-16-be")
-    '😶‍🌫️'
-    """
-    hex_bytes = zip(signal_emoji_name[::2], signal_emoji_name[1::2])
-    emoji_utf_16_be = bytes(
-        int("".join(hex_pair), 16) for hex_pair in hex_bytes
-    )
-    return emoji_utf_16_be.decode("utf-16-be")
-
-
-def emoji_to_noto_name(emoji: str) -> str:
-    r"""Return the Noto emoji name of an emoji.
-
-    Noto emoji names are underscore‐separated Unicode scalar values,
-    represented in lowercase big‐endian hex padded to at least four
-    digits. Any U+FE0F variant selectors are omitted.
-
-    >>> emoji_to_noto_name("😶‍🌫️")
-    '1f636_200d_1f32b'
-    >>> emoji_to_noto_name("\U0001f636\u200d\U0001f32b\ufe0f")
-    '1f636_200d_1f32b'
-    """
-    return "_".join(
-        f"{ord(scalar_value):04x}"
-        for scalar_value in emoji
-        if scalar_value != "\ufe0f"
-    )
-
-
-def emoji_to_emoji_data_name(emoji: str) -> str:
-    r"""Return the npm emoji-data emoji name of an emoji.
-
-    emoji-data emoji names are hyphen‐minus‐separated Unicode scalar
-    values, represented in lowercase big‐endian hex padded to at least
-    four digits.
-
-    >>> emoji_to_emoji_data_name("😶‍🌫️")
-    '1f636-200d-1f32b-fe0f'
-    >>> emoji_to_emoji_data_name("\U0001f636\u200d\U0001f32b\ufe0f")
-    '1f636-200d-1f32b-fe0f'
-    """
-    return "-".join(f"{ord(scalar_value):04x}" for scalar_value in emoji)
-
-
-def _main() -> None:
-    noto_png_path, asar_root = (Path(arg) for arg in sys.argv[1:])
-    asar_root = asar_root.absolute()
-
-    out_path = asar_root / "images" / "nixpkgs-emoji"
-    out_path.mkdir(parents=True)
-
-    emoji_data_out_path = (
-        asar_root
-        / "node_modules"
-        / "emoji-datasource-apple"
-        / "img"
-        / "apple"
-        / "64"
-    )
-    emoji_data_out_path.mkdir(parents=True)
-
-    jumbomoji_json_path = asar_root / "build" / "jumbomoji.json"
-    with jumbomoji_json_path.open() as jumbomoji_json_file:
-        jumbomoji_packs = json.load(jumbomoji_json_file)
-
-    for signal_emoji_names in jumbomoji_packs.values():
-        for signal_emoji_name in signal_emoji_names:
-            emoji = signal_name_to_emoji(signal_emoji_name)
-
-            try:
-                shutil.copy(
-                    noto_png_path / f"emoji_u{emoji_to_noto_name(emoji)}.png",
-                    out_path / emoji,
-                )
-            except FileNotFoundError:
-                print(
-                    f"Missing Noto emoji: {emoji} {signal_emoji_name}",
-                    file=sys.stderr,
-                )
-                continue
-
-            (
-                emoji_data_out_path / f"{emoji_to_emoji_data_name(emoji)}.png"
-            ).symlink_to(out_path / emoji)
-
-    print(out_path.relative_to(asar_root))
-
-
-if __name__ == "__main__":
-    _main()
diff --git a/pkgs/by-name/si/signal-desktop/generic.nix b/pkgs/by-name/si/signal-desktop/generic.nix
deleted file mode 100644
index 9478ac430f02..000000000000
--- a/pkgs/by-name/si/signal-desktop/generic.nix
+++ /dev/null
@@ -1,292 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  autoPatchelfHook,
-  noto-fonts-color-emoji,
-  dpkg,
-  libarchive,
-  asar,
-  rsync,
-  python3,
-  buildPackages,
-  nixosTests,
-  gtk3,
-  atk,
-  at-spi2-atk,
-  cairo,
-  pango,
-  pipewire,
-  gdk-pixbuf,
-  glib,
-  freetype,
-  fontconfig,
-  dbus,
-  libX11,
-  xorg,
-  libXi,
-  libXcursor,
-  libXdamage,
-  libXrandr,
-  libXcomposite,
-  libXext,
-  libXfixes,
-  libXrender,
-  libXtst,
-  libXScrnSaver,
-  nss,
-  nspr,
-  alsa-lib,
-  cups,
-  expat,
-  libuuid,
-  at-spi2-core,
-  libappindicator-gtk3,
-  libgbm,
-  # Runtime dependencies:
-  systemd,
-  libnotify,
-  libdbusmenu,
-  libpulseaudio,
-  xdg-utils,
-  wayland,
-}:
-
-{
-  pname,
-  libdir,
-  bindir,
-  extractPkg,
-  version,
-  hash,
-  url,
-}:
-
-let
-  inherit (stdenv) targetPlatform;
-  ARCH = if targetPlatform.isAarch64 then "arm64" else "x64";
-
-  # Noto Color Emoji PNG files for emoji replacement; see below.
-  noto-fonts-color-emoji-png = noto-fonts-color-emoji.overrideAttrs (prevAttrs: {
-    pname = "noto-fonts-color-emoji-png";
-
-    # The build produces 136×128 PNGs by default for arcane font
-    # reasons, but we want square PNGs.
-    buildFlags = prevAttrs.buildFlags or [ ] ++ [ "BODY_DIMENSIONS=128x128" ];
-
-    makeTargets = [ "compressed" ];
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/share
-      mv build/compressed_pngs $out/share/noto-fonts-color-emoji-png
-      python3 add_aliases.py --srcdir=$out/share/noto-fonts-color-emoji-png
-
-      runHook postInstall
-    '';
-  });
-in
-stdenv.mkDerivation rec {
-  inherit pname version;
-
-  # Please backport all updates to the stable channel.
-  # All releases have a limited lifetime and "expire" 90 days after the release.
-  # When releases "expire" the application becomes unusable until an update is
-  # applied. The expiration date for the current release can be extracted with:
-  # $ grep -a "^{\"buildExpiration" "${signal-desktop}/lib/${dir}/resources/app.asar"
-  # (Alternatively we could try to patch the asar archive, but that requires a
-  # few additional steps and might not be the best idea.)
-
-  src = fetchurl {
-    inherit url hash;
-    recursiveHash = true;
-    downloadToTemp = true;
-    nativeBuildInputs = [
-      (if ARCH == "x64" then dpkg else libarchive)
-      asar
-    ];
-    # Signal ships the Apple emoji set without a licence via an npm
-    # package and upstream does not seem terribly interested in fixing
-    # this; see:
-    #
-    # * <https://github.com/signalapp/Signal-Android/issues/5862>
-    # * <https://whispersystems.discoursehosting.net/t/signal-is-likely-violating-apple-license-terms-by-using-apple-emoji-in-the-sticker-creator-and-android-and-desktop-apps/52883>
-    #
-    # We work around this by replacing it with the Noto Color Emoji
-    # set, which is available under a FOSS licence and more likely to
-    # be used on a NixOS machine anyway. The Apple emoji are removed
-    # during `fetchurl` to ensure that the build doesn’t cache the
-    # unlicensed emoji files, but the rest of the work is done in the
-    # main derivation.
-    postFetch = ''
-      ${extractPkg}
-      asar extract "$out/${libdir}/resources/app.asar" $out/asar-contents
-      rm -r \
-        "$out/${libdir}/resources/app.asar"{,.unpacked} \
-        $out/asar-contents/node_modules/emoji-datasource-apple
-    '';
-  };
-
-  nativeBuildInputs = [
-    rsync
-    asar
-    python3
-    autoPatchelfHook
-    # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
-    # Has to use `makeShellWrapper` from `buildPackages` even though `makeShellWrapper` from the inputs is spliced because `propagatedBuildInputs` would pick the wrong one because of a different offset.
-    (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
-  ];
-
-  buildInputs = [
-    alsa-lib
-    at-spi2-atk
-    at-spi2-core
-    atk
-    cairo
-    cups
-    dbus
-    expat
-    fontconfig
-    freetype
-    gdk-pixbuf
-    glib
-    gtk3
-    libX11
-    libXScrnSaver
-    libXcomposite
-    libXcursor
-    libXdamage
-    libXext
-    libXfixes
-    libXi
-    libXrandr
-    libXrender
-    libXtst
-    libappindicator-gtk3
-    libpulseaudio
-    libnotify
-    libuuid
-    libgbm
-    nspr
-    nss
-    pango
-    systemd
-    xorg.libxcb
-    xorg.libxshmfence
-  ];
-
-  runtimeDependencies = [
-    (lib.getLib systemd)
-    libappindicator-gtk3
-    libnotify
-    libdbusmenu
-    pipewire
-    xdg-utils
-    wayland
-  ];
-
-  dontBuild = true;
-  dontConfigure = true;
-
-  unpackPhase = ''
-    rsync -a --chmod=+w $src/ .
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib
-
-    mv usr/share $out/share
-    mv "${libdir}" "$out/lib/signal-desktop"
-
-    # Symlink to bin
-    mkdir -p $out/bin
-    ln -s "$out/lib/signal-desktop/signal-desktop" $out/bin/${meta.mainProgram}
-
-    # Create required symlinks:
-    ln -s libGLESv2.so "$out/lib/signal-desktop/libGLESv2.so.2"
-
-    # Copy the Noto Color Emoji PNGs into the ASAR contents. See `src`
-    # for the motivation, and the script for the technical details.
-    emojiPrefix=$(
-      python3 ${./copy-noto-emoji.py} \
-      ${noto-fonts-color-emoji-png}/share/noto-fonts-color-emoji-png \
-      asar-contents
-    )
-
-    # Replace the URL used for fetching large versions of emoji with
-    # the local path to our copied PNGs.
-    substituteInPlace asar-contents/preload.bundle.js \
-      --replace-fail \
-        'emoji://jumbo?emoji=' \
-        "file://$out/lib/signal-desktop/resources/app.asar/$emojiPrefix/"
-
-    # `asar(1)` copies files from the corresponding `.unpacked`
-    # directory when extracting, and will put them back in the modified
-    # archive if you don’t specify them again when repacking. Signal
-    # leaves their native `.node` libraries unpacked, so we match that.
-    asar pack \
-      --unpack '*.node' \
-      asar-contents \
-      "$out/lib/signal-desktop/resources/app.asar"
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
-    )
-
-    # Fix the desktop link
-    substituteInPlace $out/share/applications/signal-desktop.desktop \
-      --replace-fail "/${bindir}/signal-desktop" ${meta.mainProgram} \
-      --replace-fail "StartupWMClass=Signal" "StartupWMClass=signal"
-
-    # Note: The following path contains bundled libraries:
-    # $out/lib/signal-desktop/resources/app.asar.unpacked/node_modules/
-    patchelf --add-needed ${libpulseaudio}/lib/libpulse.so "$out/lib/signal-desktop/resources/app.asar.unpacked/node_modules/@signalapp/ringrtc/build/linux/libringrtc-${ARCH}.node"
-  '';
-
-  passthru = {
-    # Tests if the application launches and waits for "Link your phone to Signal Desktop":
-    tests.application-launch = nixosTests.signal-desktop;
-    updateScript.command = [ ./update.sh ];
-  };
-
-  meta = {
-    description = "Private, simple, and secure messenger";
-    longDescription = ''
-      Signal Desktop is an Electron application that links with your
-      "Signal Android" or "Signal iOS" app.
-    '';
-    homepage = "https://signal.org/";
-    changelog = "https://github.com/signalapp/Signal-Desktop/releases/tag/v${version}";
-    license = [
-      lib.licenses.agpl3Only
-
-      # Various npm packages
-      lib.licenses.free
-    ];
-    maintainers = with lib.maintainers; [
-      mic92
-      equirosa
-      urandom
-      bkchr
-      teutat3s
-      emily
-      Gliczy
-    ];
-    mainProgram = pname;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-}
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
deleted file mode 100644
index f2faec1ccb35..000000000000
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ stdenv, callPackage }:
-if stdenv.hostPlatform.system == "aarch64-linux" then
-  callPackage ./signal-desktop-aarch64.nix { }
-else if stdenv.hostPlatform.isDarwin then
-  callPackage ./signal-desktop-darwin.nix { }
-else
-  callPackage ./signal-desktop.nix { }
diff --git a/pkgs/by-name/si/signal-desktop/pyproject.toml b/pkgs/by-name/si/signal-desktop/pyproject.toml
deleted file mode 100644
index eeee9c7287a0..000000000000
--- a/pkgs/by-name/si/signal-desktop/pyproject.toml
+++ /dev/null
@@ -1,15 +0,0 @@
-[tool.mypy]
-files = ["*.py"]
-strict = true
-
-[tool.ruff]
-line-length = 80
-
-[tool.ruff.lint]
-select = ["ALL"]
-ignore = ["COM812", "D203", "D213", "ISC001", "T201"]
-allowed-confusables = ["‐"]
-
-[tool.ruff.format]
-docstring-code-format = true
-docstring-code-line-length = "dynamic"
diff --git a/pkgs/by-name/si/signal-desktop/signal-desktop-aarch64.nix b/pkgs/by-name/si/signal-desktop/signal-desktop-aarch64.nix
deleted file mode 100644
index 9280347b8965..000000000000
--- a/pkgs/by-name/si/signal-desktop/signal-desktop-aarch64.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ callPackage }:
-callPackage ./generic.nix { } {
-  pname = "signal-desktop";
-  version = "7.47.0-1";
-
-  libdir = "usr/lib64/signal-desktop";
-  bindir = "usr/bin";
-  extractPkg = ''
-    mkdir -p $out
-    bsdtar -xf $downloadedFile -C "$out"
-  '';
-
-  url = "https://download.copr.fedorainfracloud.org/results/useidel/signal-desktop/fedora-42-aarch64/08795262-signal-desktop/signal-desktop-7.47.0-1.fc42.aarch64.rpm";
-  hash = "sha256-CDj9OX6OfEzbP8kusqnWN+MCPPEi9u2Hj1LkpsCg3vI=";
-}
diff --git a/pkgs/by-name/si/signal-desktop/signal-desktop-darwin.nix b/pkgs/by-name/si/signal-desktop/signal-desktop-darwin.nix
deleted file mode 100644
index b0ab336efd86..000000000000
--- a/pkgs/by-name/si/signal-desktop/signal-desktop-darwin.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  _7zz,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "signal-desktop";
-  version = "7.47.0";
-
-  src = fetchurl {
-    url = "https://updates.signal.org/desktop/signal-desktop-mac-universal-${finalAttrs.version}.dmg";
-    hash = "sha256-PP8D6D/DJiONJp0UNUSoy8zDwWGVWRRMsqfPTWQCgs8=";
-  };
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ _7zz ];
-
-  dontConfigure = true;
-  dontBuild = true;
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    cp -r Signal.app $out/Applications
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript.command = [ ./update.sh ];
-  };
-
-  meta = {
-    description = "Private, simple, and secure messenger";
-    longDescription = ''
-      Signal Desktop is an Electron application that links with your
-      "Signal Android" or "Signal iOS" app.
-    '';
-    homepage = "https://signal.org/";
-    downloadPage = "https://signal.org/download/macos/";
-    changelog = "https://github.com/signalapp/Signal-Desktop/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      agpl3Only
-
-      # Various npm packages
-      free
-
-      # has non-redistributable Apple emoji packaged, see main derivation
-      unfree
-    ];
-    maintainers = with lib.maintainers; [ nickhu ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
diff --git a/pkgs/by-name/si/signal-desktop/signal-desktop.nix b/pkgs/by-name/si/signal-desktop/signal-desktop.nix
deleted file mode 100644
index 3f64c17b254a..000000000000
--- a/pkgs/by-name/si/signal-desktop/signal-desktop.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ callPackage }:
-callPackage ./generic.nix { } rec {
-  pname = "signal-desktop";
-  version = "7.47.0";
-
-  libdir = "opt/Signal";
-  bindir = libdir;
-  extractPkg = "dpkg-deb -x $downloadedFile $out";
-
-  url = "https://updates.signal.org/desktop/apt/pool/s/signal-desktop/signal-desktop_${version}_amd64.deb";
-  hash = "sha256-rH1iuyVYoUNFvj2Z9DI5MXcX+sXjN2NSW2uaKafTO9M=";
-}
diff --git a/pkgs/by-name/si/signal-desktop/update.sh b/pkgs/by-name/si/signal-desktop/update.sh
deleted file mode 100755
index dc2c6864cec6..000000000000
--- a/pkgs/by-name/si/signal-desktop/update.sh
+++ /dev/null
@@ -1,33 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash common-updater-scripts curl coreutils jq
-
-set -ex
-
-SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
-
-latestTag=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
-  "https://api.github.com/repos/signalapp/Signal-Desktop/releases/latest" \
-  | jq -r ".tag_name")
-latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
-
-latestBuildInfoAarch64=$(curl \
-  "https://copr.fedorainfracloud.org/api_3/package/?ownername=useidel&projectname=signal-desktop&packagename=signal-desktop&with_latest_succeeded_build=true" \
-  | jq '.builds.latest_succeeded')
-latestBuildAarch64=$(jq '.id' <<< $latestBuildInfoAarch64)
-latestVersionAarch64=$(jq -r '.source_package.version' <<< $latestBuildInfoAarch64)
-
-echo "Updating signal-desktop for x86_64-linux"
-update-source-version signal-desktop "$latestVersion" \
-  --system=x86_64-linux \
-  --file="$SCRIPT_DIR/signal-desktop.nix"
-
-echo "Updating signal-desktop for aarch64-linux"
-update-source-version signal-desktop "$latestVersionAarch64" "" \
-  "https://download.copr.fedorainfracloud.org/results/useidel/signal-desktop/fedora-42-aarch64/$(printf "%08d" $latestBuildAarch64)-signal-desktop/signal-desktop-$latestVersionAarch64.fc42.aarch64.rpm" \
-  --system=aarch64-linux \
-  --file="$SCRIPT_DIR/signal-desktop-aarch64.nix"
-
-echo "Updating signal-desktop for darwin"
-update-source-version signal-desktop "$latestVersion" \
-  --system=aarch64-darwin \
-  --file="$SCRIPT_DIR/signal-desktop-darwin.nix"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d007fa62b3e7..99547c038813 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1550,6 +1550,7 @@ mapAliases {
   shipyard = jumppad; # Added 2023-06-06
   siduck76-st = st-snazzy; # Added 2024-12-24
   signal-desktop-beta = throw "signal-desktop-beta has been removed to make the signal-desktop package easier to maintain";
+  signal-desktop = lib.warnOnInstantiate "'signal-desktop' has been renamed to 'signal-desktop-bin'; in the future, 'signal-desktop' will point to 'signal-desktop-source'" signal-desktop-bin; # Added 2025-04-01
   sheesy-cli = throw "'sheesy-cli' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
   shout = nodePackages.shout; # Added unknown; moved 2024-10-19
   sky = throw "'sky' has been removed because its upstream website disappeared"; # Added 2024-07-21
