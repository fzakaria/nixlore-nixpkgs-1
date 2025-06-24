From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavebox: drop
Date: Tue, 24 Jun 2025 18:35:45 +0000
Message-ID: <419647.patch.b8397cadab26@nixpkgs.nixlore.dev>
In-Reply-To: <419647@nixpkgs.nixlore.dev>
References: <419647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419647/commits/b8397cadab263a8d7aa9473fbb07e66734e2e95a
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wavebox was only updated by r-ryantm since mid 2024.
Backports are often done late or missing (24.11 received its last update in Feb).
This is not acceptable for a browser, a security critical package.

Also, it has no commiter among its maintainers, which [is required](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package).
---
 pkgs/by-name/wa/wavebox/package.nix | 247 ----------------------------
 pkgs/top-level/aliases.nix          |   1 +
 2 files changed, 1 insertion(+), 247 deletions(-)
 delete mode 100644 pkgs/by-name/wa/wavebox/package.nix

diff --git a/pkgs/by-name/wa/wavebox/package.nix b/pkgs/by-name/wa/wavebox/package.nix
deleted file mode 100644
index 22f49638e404..000000000000
--- a/pkgs/by-name/wa/wavebox/package.nix
+++ /dev/null
@@ -1,247 +0,0 @@
-{
-  lib,
-  stdenv,
-  patchelf,
-  makeWrapper,
-  fetchurl,
-  writeScript,
-
-  # Libraries
-  glib,
-  fontconfig,
-  freetype,
-  pango,
-  cairo,
-  libX11,
-  libXi,
-  atk,
-  nss,
-  nspr,
-  libXcursor,
-  libXext,
-  libXfixes,
-  libXrender,
-  libXScrnSaver,
-  libXcomposite,
-  libxcb,
-  alsa-lib,
-  libXdamage,
-  libXtst,
-  libXrandr,
-  libxshmfence,
-  expat,
-  cups,
-  dbus,
-  gtk3,
-  gtk4,
-  gdk-pixbuf,
-  gcc-unwrapped,
-  at-spi2-atk,
-  at-spi2-core,
-  libkrb5,
-  libdrm,
-  libglvnd,
-  libgbm,
-  libxkbcommon,
-  pipewire,
-  wayland,
-
-  coreutils,
-
-  # command line arguments which are always set e.g "--disable-gpu"
-  commandLineArgs ? "",
-
-  systemd,
-
-  # Loaded at runtime.
-  libexif,
-  pciutils,
-
-  liberation_ttf,
-  curl,
-  util-linux,
-  xdg-utils,
-  wget,
-  flac,
-  harfbuzz,
-  icu,
-  libpng,
-  libopus,
-  snappy,
-  speechd,
-  bzip2,
-  libcap,
-
-  # Necessary for USB audio devices.
-  pulseSupport ? true,
-  libpulseaudio,
-
-  gsettings-desktop-schemas,
-
-  # Allow video acceleration via VA-API to be disabled on systems where is doesn't
-  # work reliably (--enable-features=VaapiVideoDecoder)
-  libvaSupport ? true,
-  libva,
-
-  # For Vulkan support (--enable-features=Vulkan)
-  addDriverRunpath,
-}:
-
-let
-  opusWithCustomModes = libopus.override { withCustomModes = true; };
-
-  deps =
-    [
-      glib
-      fontconfig
-      freetype
-      pango
-      cairo
-      libX11
-      libXi
-      atk
-      nss
-      nspr
-      libXcursor
-      libXext
-      libXfixes
-      libXrender
-      libXScrnSaver
-      libXcomposite
-      libxcb
-      alsa-lib
-      libXdamage
-      libXtst
-      libXrandr
-      libxshmfence
-      expat
-      cups
-      dbus
-      gdk-pixbuf
-      gcc-unwrapped.lib
-      systemd
-      libexif
-      pciutils
-      liberation_ttf
-      curl
-      util-linux
-      wget
-      flac
-      harfbuzz
-      icu
-      libpng
-      opusWithCustomModes
-      snappy
-      speechd
-      bzip2
-      libcap
-      at-spi2-atk
-      at-spi2-core
-      libkrb5
-      libdrm
-      libglvnd
-      libgbm
-      coreutils
-      libxkbcommon
-      pipewire
-      wayland
-    ]
-    ++ lib.optional pulseSupport libpulseaudio
-    ++ lib.optional libvaSupport libva
-    ++ [
-      gtk3
-      gtk4
-    ];
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wavebox";
-  version = "10.137.11-2";
-
-  src = fetchurl {
-    url = "https://download.wavebox.app/stable/linux/deb/amd64/wavebox_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-sdkpTGhpBfMgczUuyIlhYw7bB91uLW1DzMLUht54eK4=";
-  };
-
-  nativeBuildInputs = [
-    patchelf
-    makeWrapper
-  ];
-  buildInputs = [
-    gsettings-desktop-schemas # needed for GSETTINGS_SCHEMAS_PATH
-    glib
-    gtk3
-  ];
-
-  unpackPhase = ''
-    ar x $src
-    tar xf data.tar.xz
-  '';
-
-  rpath = lib.makeLibraryPath deps + ":" + lib.makeSearchPathOutput "lib" "lib64" deps;
-
-  installPhase = ''
-    runHook preInstall
-
-    exe=$out/bin/wavebox
-
-    mkdir -p $out/bin $out/share
-
-    cp -a opt/* $out/share
-    cp -a usr/share/* $out/share
-
-
-    substituteInPlace $out/share/wavebox.io/wavebox/wavebox-launcher \
-      --replace-fail 'CHROME_WRAPPER' 'WRAPPER'
-    substituteInPlace $out/share/applications/wavebox.desktop \
-      --replace-fail /opt/wavebox.io/wavebox/wavebox-launcher $exe
-    substituteInPlace $out/share/menu/wavebox.menu \
-      --replace-fail /opt $out/share \
-      --replace-fail $out/share/wavebox.io/wavebox/wavebox $exe
-
-    for icon_file in $out/share/wavebox.io/wavebox/product_logo_[0-9]*.png; do
-      num_and_suffix="''${icon_file##*logo_}"
-      icon_size="''${num_and_suffix%.*}"
-      logo_output_prefix="$out/share/icons/hicolor"
-      logo_output_path="$logo_output_prefix/''${icon_size}x''${icon_size}/apps"
-      mkdir -p "$logo_output_path"
-      mv "$icon_file" "$logo_output_path/wavebox.png"
-    done
-
-    makeWrapper "$out/share/wavebox.io/wavebox/wavebox" "$exe" \
-      --prefix LD_LIBRARY_PATH : "$rpath" \
-      --prefix PATH            : "${lib.makeBinPath deps}" \
-      --suffix PATH            : "${lib.makeBinPath [ xdg-utils ]}" \
-      --prefix XDG_DATA_DIRS   : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH:${addDriverRunpath.driverLink}/share" \
-      --set CHROME_WRAPPER "wavebox" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-      --add-flags ${lib.escapeShellArg commandLineArgs}
-
-    for elf in $out/share/wavebox.io/wavebox/{wavebox,chrome-sandbox,chrome_crashpad_handler}; do
-      patchelf --set-rpath $rpath $elf
-      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $elf
-    done
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = writeScript "update-wavebox.sh" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p nix-update curl jq
-
-      version=$(curl "https://download.wavebox.app/stable/linux/latest.json" | jq --raw-output '.["urls"]["deb"] | match("https://download.wavebox.app/stable/linux/deb/amd64/wavebox_(.+)_amd64.deb").captures[0]["string"]')
-      nix-update wavebox --version "$version"
-    '';
-  };
-
-  meta = {
-    description = "Wavebox Productivity Browser";
-    homepage = "https://wavebox.io";
-    license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "wavebox";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fda28c60bc70..d8b5165dbdd8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2077,6 +2077,7 @@ mapAliases {
   wakatime = wakatime-cli; # 2024-05-30
   wal_e = throw "wal_e was removed as it is unmaintained upstream and depends on the removed boto package; upstream recommends using wal-g or pgbackrest"; # Added 2024-09-22
   wapp = tclPackages.wapp; # Added 2024-10-02
+  wavebox = throw "'wavebox' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-24
   wasm-bindgen-cli = wasm-bindgen-cli_0_2_100;
   watershot = throw "'watershot' has been removed as it is unmaintained upstream and no longer works"; # Added 2025-06-01
   wayfireApplications-unwrapped = throw ''
