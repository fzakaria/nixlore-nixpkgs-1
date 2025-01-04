From: "Ionut Nechita" <ionut_n2001@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yandex-browser: 24.7.1.1120-1 -> 24.12.1.712-1
Date: Sat, 04 Jan 2025 13:08:47 +0000
Message-ID: <370847.patch.b93313e89878@nixpkgs.nixlore.dev>
In-Reply-To: <370847@nixpkgs.nixlore.dev>
References: <370847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370847/commits/b93313e89878b0e653dc50e279a8c8c701113079
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description:
 - yandex-browser{stable,beta,corporate} is updated to:

    corporate = "24.10.4.817-1"
    beta = "24.12.1.704-1"
    stable = "24.12.1.712-1"

 + yandex-ffmpeg-codecs: init 0.90.0

Change-Id: Id8dc384696c1648c07446ebc66f74d6975b45452
Signed-off-by: Ionut Nechita <ionut_n2001@yahoo.com>
---
 .../ya/yandex-browser/make-yandex-browser.nix | 318 ++++++++++++++++++
 pkgs/by-name/ya/yandex-browser/package.nix    | 227 +++----------
 2 files changed, 373 insertions(+), 172 deletions(-)
 create mode 100644 pkgs/by-name/ya/yandex-browser/make-yandex-browser.nix

diff --git a/pkgs/by-name/ya/yandex-browser/make-yandex-browser.nix b/pkgs/by-name/ya/yandex-browser/make-yandex-browser.nix
new file mode 100644
index 000000000000..b832ec598b17
--- /dev/null
+++ b/pkgs/by-name/ya/yandex-browser/make-yandex-browser.nix
@@ -0,0 +1,318 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  buildPackages,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  curl,
+  dbus,
+  dpkg,
+  expat,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gst_all_1,
+  adwaita-icon-theme,
+  gsettings-desktop-schemas,
+  gtk3,
+  gtk4,
+  qt6,
+  libX11,
+  libXScrnSaver,
+  libXcomposite,
+  libXcursor,
+  libXdamage,
+  libXext,
+  libXfixes,
+  libXi,
+  libXrandr,
+  libXrender,
+  libXtst,
+  libdrm,
+  libkrb5,
+  libuuid,
+  libxkbcommon,
+  libxshmfence,
+  libgbm,
+  mesa,
+  nspr,
+  nss,
+  pango,
+  pipewire,
+  snappy,
+  udev,
+  wayland,
+  xdg-utils,
+  coreutils,
+  xorg,
+  zlib,
+  yandex-ffmpeg-codecs,
+  flutter,
+
+  # command line arguments which are always set e.g "--disable-gpu"
+  commandLineArgs ? "",
+
+  # Necessary for USB audio devices.
+  pulseSupport ? stdenv.hostPlatform.isLinux,
+  libpulseaudio,
+
+  # For GPU acceleration support on Wayland (without the lib it doesn't seem to work)
+  libGL,
+  libGLU,
+
+  # For video acceleration via VA-API (--enable-features=VaapiVideoDecoder,VaapiVideoEncoder)
+  libvaSupport ? stdenv.hostPlatform.isLinux,
+  libva,
+  enableVideoAcceleration ? libvaSupport,
+
+  # For Vulkan support (--enable-features=Vulkan); disabled by default as it seems to break VA-API
+  vulkanSupport ? false,
+  addDriverRunpath,
+  enableVulkan ? vulkanSupport,
+  vulkan-loader,
+
+  edition,
+}:
+
+{
+  pname,
+  version,
+  hash,
+  url,
+  app,
+}:
+
+let
+  inherit (lib)
+    optional
+    optionals
+    makeLibraryPath
+    makeSearchPathOutput
+    makeBinPath
+    optionalString
+    strings
+    escapeShellArg
+    ;
+
+  deps =
+    [
+      alsa-lib
+      atk
+      at-spi2-atk
+      at-spi2-core
+      cairo
+      cups
+      curl
+      dbus
+      expat
+      flutter
+      fontconfig
+      freetype
+      gdk-pixbuf
+      glib
+      gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-good
+      gst_all_1.gstreamer
+      gtk3
+      gtk4
+      libdrm
+      libgbm
+      libGL
+      libGLU
+      libkrb5
+      libuuid
+      libX11
+      libXcomposite
+      libXcursor
+      libXdamage
+      libXext
+      libXfixes
+      libXi
+      libxkbcommon
+      libXrandr
+      libXrender
+      libXScrnSaver
+      libxshmfence
+      libXtst
+      mesa
+      mesa.drivers
+      nspr
+      nss
+      pango
+      pipewire
+      qt6.qtbase
+      snappy
+      udev
+      vulkan-loader
+      wayland
+      xorg.libX11
+      xorg.libxcb
+      xorg.libXcomposite
+      xorg.libXext
+      xorg.libXi
+      xorg.libXrandr
+      xorg.libXxf86vm
+      yandex-ffmpeg-codecs
+      zlib
+    ]
+    ++ optional pulseSupport libpulseaudio
+    ++ optional libvaSupport libva;
+
+  rpath = makeLibraryPath deps + ":" + makeSearchPathOutput "lib" "lib64" deps;
+  binpath = makeBinPath deps;
+
+  enableFeatures =
+    optionals enableVideoAcceleration [
+      "VaapiVideoDecoder"
+      "VaapiVideoEncoder"
+    ]
+    ++ optional enableVulkan "Vulkan";
+
+  disableFeatures =
+    [ "OutdatedBuildDetector" ] # disable automatic updates
+    # The feature disable is needed for VAAPI to work correctly.
+    ++ optionals enableVideoAcceleration [ "UseChromeOSDirectVideoDecoder" ];
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    inherit url hash;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontPatchELF = true;
+  doInstallCheck = stdenv.hostPlatform.isLinux;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    dpkg
+    # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
+    # Has to use `makeShellWrapper` from `buildPackages` even though `makeShellWrapper` from the inputs is spliced because `propagatedBuildInputs` would pick the wrong one because of a different offset.
+    (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    # needed for GSETTINGS_SCHEMAS_PATH
+    glib
+    gsettings-desktop-schemas
+    gtk3
+    gtk4
+
+    # needed for XDG_ICON_DIRS
+    adwaita-icon-theme
+  ];
+
+  installPhase = lib.optionalString stdenv.hostPlatform.isLinux ''
+    runHook preInstall
+
+    mkdir -p $out $out/bin
+
+    cp -R usr/share $out
+    cp -R opt/ $out/opt
+
+    export BINARYWRAPPER=$out/opt/yandex/browser${app}/yandex-browser${app}
+
+    # Fix path to bash in $BINARYWRAPPER
+    substituteInPlace $BINARYWRAPPER \
+        --replace-quiet /bin/bash ${stdenv.shell}
+
+    ln -sf $BINARYWRAPPER $out/bin/yandex-browser-${edition}
+
+    for exe in $out/opt/yandex/browser${app}/{yandex_browser,chrome_crashpad_handler,find_ffmpeg}; do
+        patchelf \
+            --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+            --set-rpath "${rpath}" $exe
+    done
+
+    # Fix paths
+    substituteInPlace $out/share/applications/yandex-browser${app}.desktop \
+        --replace-quiet /usr/bin/yandex-browser-${edition} $out/bin/yandex-browser-${edition}
+    substituteInPlace $out/share/gnome-control-center/default-apps/yandex-browser${app}.xml \
+        --replace-quiet /opt/yandex $out/opt/yandex
+    substituteInPlace $out/share/menu/yandex-browser${app}.menu \
+        --replace-quiet /opt/yandex $out/opt/yandex
+    substituteInPlace $out/opt/yandex/browser${app}/default-app-block \
+        --replace-quiet /opt/yandex $out/opt/yandex
+
+    # Correct icons location
+    icon_sizes=("16" "24" "32" "48" "64" "128" "256")
+
+    for icon in ''${icon_sizes[*]}
+    do
+        mkdir -p $out/share/icons/hicolor/$icon\x$icon/apps
+        ln -s $out/opt/yandex/browser${app}/product_logo_$icon.png $out/share/icons/hicolor/$icon\x$icon/apps/yandex-browser.png
+    done
+
+    # Replace xdg-settings and xdg-mime
+    ln -sf ${xdg-utils}/bin/xdg-settings $out/opt/yandex/browser${app}/xdg-settings
+    ln -sf ${xdg-utils}/bin/xdg-mime $out/opt/yandex/browser${app}/xdg-mime
+
+    ln -sf ${yandex-ffmpeg-codecs}/lib/libffmpeg.so $out/opt/yandex/browser${app}/libffmpeg.so
+
+    runHook postInstall
+  '';
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-needed "libGL.so.1" "$out/opt/yandex/browser${app}/yandex_browser"
+    # Add command line args to wrapGApp.
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : ${rpath}
+      --prefix PATH : ${binpath}
+      --suffix PATH : ${
+        lib.makeBinPath [
+          xdg-utils
+          coreutils
+        ]
+      }
+      --set LIBGL_DRIVERS_PATH "${mesa.drivers}/lib/dri"
+      --set GBM_BACKENDS_PATH "${mesa.drivers}/lib/gbm"
+      ${optionalString (enableFeatures != [ ]) ''
+        --add-flags "--enable-features=${strings.concatStringsSep "," enableFeatures}\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+,WaylandWindowDecorations --enable-wayland-ime=true}}"
+      ''}
+      ${optionalString (disableFeatures != [ ]) ''
+        --add-flags "--disable-features=${strings.concatStringsSep "," disableFeatures}"
+      ''}
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto}}"
+      ${optionalString vulkanSupport ''
+        --prefix XDG_DATA_DIRS  : "${addDriverRunpath.driverLink}/share"
+      ''}
+      --add-flags "--in-process-gpu"
+      --add-flags "--disable-gpu-compositing"
+      --add-flags ${escapeShellArg commandLineArgs}
+    )
+  '';
+
+  installCheckPhase = ''
+    # Bypass upstream wrapper which suppresses errors
+    $out/opt/yandex/browser${app}/yandex_browser --version
+  '';
+
+  meta = {
+    homepage = "https://browser.yandex.ru/";
+    description = "Yandex Web Browser";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      dan4ik605743
+      ionutnechita
+    ];
+    platforms = [
+      "x86_64-linux"
+    ];
+
+    knownVulnerabilities = [
+      ''
+        Trusts a Russian government issued CA certificate for some websites.
+        See https://habr.com/en/company/yandex/blog/655185/ (Russian) for details.
+      ''
+    ];
+
+  };
+}
diff --git a/pkgs/by-name/ya/yandex-browser/package.nix b/pkgs/by-name/ya/yandex-browser/package.nix
index 125a262eb0b6..aee17cf91e64 100644
--- a/pkgs/by-name/ya/yandex-browser/package.nix
+++ b/pkgs/by-name/ya/yandex-browser/package.nix
@@ -1,176 +1,59 @@
-{ stdenv
-, lib
-, fetchurl
-, autoPatchelfHook
-, wrapGAppsHook3
-, flac
-, gnome2
-, harfbuzzFull
-, nss
-, snappy
-, xdg-utils
-, xorg
-, alsa-lib
-, atk
-, cairo
-, cups
-, curl
-, dbus
-, expat
-, fontconfig
-, freetype
-, gdk-pixbuf
-, glib
-, gtk3
-, libX11
-, libxcb
-, libXScrnSaver
-, libXcomposite
-, libXcursor
-, libXdamage
-, libXext
-, libXfixes
-, libXi
-, libXrandr
-, libXrender
-, libXtst
-, libdrm
-, libnotify
-, libopus
-, libpulseaudio
-, libuuid
-, libxshmfence
-, libgbm
-, nspr
-, pango
-, systemd
-, at-spi2-atk
-, at-spi2-core
-, libsForQt5
-, qt6
-, vivaldi-ffmpeg-codecs
-, edition ? "stable"
-}:
+{
+  stdenv,
+  callPackage,
+  edition ? "stable",
+  ...
+}@args:
 
 let
-  version = {
-    corporate = "24.7.1.1195-1";
-    beta = "24.7.1.1124-1";
-    stable = "24.7.1.1120-1";
-  }.${edition};
-
-  hash = {
-    corporate = "sha256-HPEUeIZl9nRhMzrMv4MzIOnbF8mJ789vCtTWf9TcCH4=";
-    beta = "sha256-vcX/9MWqeUd/YlczHivcL6+TignE8Nk6rO5DaCjf2SQ=";
-    stable = "sha256-wrYPQ8WrttF/tlafA0+e3eDZMq9SFmLk5NOIeHQr14U=";
-  }.${edition};
-
-  app = {
-    corporate = "";
-    beta = "-beta";
-    stable = "";
-  }.${edition};
-
-in stdenv.mkDerivation rec {
-  pname = "yandex-browser-${edition}";
-  inherit version;
-
-  src = fetchurl {
-    url = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y/${pname}/${pname}_${version}_amd64.deb";
-    inherit hash;
+  pname =
+    {
+      corporate = "yandex-browser-corporate";
+      beta = "yandex-browser-beta";
+      stable = "yandex-browser-stable";
+    }
+    .${edition};
+
+  version =
+    {
+      corporate = "24.10.4.817-1";
+      beta = "24.12.1.704-1";
+      stable = "24.12.1.712-1";
+    }
+    .${edition};
+
+  allArchives = {
+    x86_64-linux = {
+      url = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y/${pname}/${pname}_${version}_amd64.deb";
+      hash =
+        {
+          corporate = "sha256-xvlBMRQb9blx/fWk/Rmx4Z6HOV9q6CERKyhaa9QBdBo=";
+          beta = "sha256-dK6uxD2D5QUhbTIWV2UPQfbr/2HwCiCYVecxa4P3O6M=";
+          stable = "sha256-HVkyTw02xgCPQyo/RuAsJvO2kdzjm9R9Q35nJAuUbEc=";
+        }
+        .${edition};
+    };
   };
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    qt6.wrapQtAppsHook
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    flac
-    harfbuzzFull
-    nss
-    snappy
-    xdg-utils
-    xorg.libxkbfile
-    alsa-lib
-    at-spi2-atk
-    at-spi2-core
-    atk
-    cairo
-    cups
-    curl
-    dbus
-    expat
-    fontconfig.lib
-    freetype
-    gdk-pixbuf
-    glib
-    gnome2.GConf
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
-    libdrm
-    libnotify
-    libopus
-    libuuid
-    libxcb
-    libxshmfence
-    libgbm
-    nspr
-    nss
-    pango
-    (lib.getLib stdenv.cc.cc)
-    libsForQt5.libqtpas
-    qt6.qtbase
-  ];
-
-  unpackPhase = ''
-    mkdir $TMP/ya/ $out/bin/ -p
-    ar vx $src
-    tar --no-overwrite-dir -xvf data.tar.xz -C $TMP/ya/
-  '';
-
-  installPhase = ''
-    cp $TMP/ya/{usr/share,opt} $out/ -R
-    cp $out/share/applications/yandex-browser${app}.desktop $out/share/applications/${pname}.desktop || true
-    rm -f $out/share/applications/yandex-browser.desktop
-    substituteInPlace $out/share/applications/${pname}.desktop --replace /usr/ $out/
-    substituteInPlace $out/share/menu/yandex-browser${app}.menu --replace /opt/ $out/opt/
-    substituteInPlace $out/share/gnome-control-center/default-apps/yandex-browser${app}.xml --replace /opt/ $out/opt/
-    ln -sf ${vivaldi-ffmpeg-codecs}/lib/libffmpeg.so $out/opt/yandex/browser${app}/libffmpeg.so
-    ln -sf $out/opt/yandex/browser${app}/yandex-browser${app} $out/bin/${pname}
-  '';
-
-  runtimeDependencies = map lib.getLib [
-    libpulseaudio
-    curl
-    systemd
-    vivaldi-ffmpeg-codecs
-  ] ++ buildInputs;
-
-  meta = with lib; {
-    description = "Yandex Web Browser";
-    homepage = "https://browser.yandex.ru/";
-    license = licenses.unfree;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ dan4ik605743 ionutnechita ];
-    platforms = [ "x86_64-linux" ];
-
-    knownVulnerabilities = [
-      ''
-      Trusts a Russian government issued CA certificate for some websites.
-      See https://habr.com/en/company/yandex/blog/655185/ (Russian) for details.
-      ''
-    ];
-  };
-}
+  app =
+    {
+      corporate = "";
+      beta = "-beta";
+      stable = "";
+    }
+    .${edition};
+
+  archive =
+    if builtins.hasAttr stdenv.system allArchives then
+      allArchives.${stdenv.system}
+    else
+      throw "Unsupported platform.";
+in
+callPackage ./make-yandex-browser.nix
+  ({ edition = "stable"; } // (removeAttrs args [ "callPackage" ]))
+  (
+    archive
+    // {
+      inherit app pname version;
+    }
+  )
