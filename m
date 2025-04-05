From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 15:17:12 +0000
Message-ID: <396271.c2780818127@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780818127
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built this and it runs just fine.

```nix
{
  lib,
  stdenv,
  fetchurl,
  dpkg,
  kdePackages,
  gtk3,
  atk,
  cairo,
  gdk-pixbuf,
  pango,
  openssl,
  icu,
  mysql80,
  libdrm,
  autoPatchelfHook,
  patchelf,
  desktop-file-utils,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "freedownloadmanager";
  version = "6.26.1.6177";

  src = fetchurl {
    url = "http://debrepo.freedownloadmanager.org/pool/main/f/freedownloadmanager/freedownloadmanager_${finalAttrs.version}_amd64.deb";
    hash = "sha256-yjyRB/4vnVXB8ZmicZxsrENCCUtp7bRR0YY5x0JtmTg=";
  };

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
    patchelf
    kdePackages.wrapQtAppsHook
    desktop-file-utils
  ];

  buildInputs = [
    kdePackages.qtbase
    kdePackages.qtdeclarative # QML
    kdePackages.qtmultimedia
    kdePackages.qtwayland
    kdePackages.qt5compat # Some Qt6 apps still need this

    # GTK3 dependencies (likely for QPA platform theme like qt6gtk2)
    gtk3
    atk
    cairo
    gdk-pixbuf
    pango

    openssl
    icu
    mysql80 # Provides libmysqlclient.so

    libdrm
    # Removed lower-level XCB/Pulse/GST libs as they should be pulled in
    # transitively by the Qt modules if needed.
  ];

  preFixup = ''
    echo "Removing bundled libraries in preFixup..."
    local lib_dir="$out/opt/freedownloadmanager/lib"
    rm -vf $lib_dir/libQt6*.so.6
    rm -vf $lib_dir/libicu*.so.*
    rm -vf $lib_dir/libcrypto.so*
    rm -vf $lib_dir/libssl.so*

    echo "Removing bundled QML files..."
    rm -vrf $out/opt/freedownloadmanager/qml
  '';

  installPhase = ''
    runHook preInstall

    # Note: FDM installs everything into /opt/freedownloadmanager within the deb
    mkdir -p $out/bin $out/share/pixmaps
    cp -r opt/freedownloadmanager $out/opt/

    cp -r usr/share $out/share/

    ln -s $out/opt/freedownloadmanager/fdm $out/bin/fdm

    ln -s $out/opt/freedownloadmanager/icon.png $out/share/pixmaps/freedownloadmanager.png

    local desktopFile="$out/share/applications/freedownloadmanager.desktop"
    echo "Editing desktop file: $desktopFile"
    desktop-file-edit --set-key=Exec --set-value=fdm "$desktopFile"
    desktop-file-edit --set-key=Icon --set-value=freedownloadmanager "$desktopFile"

    echo "Attempting to manually remove optional SQL dependencies..."
    local sql_plugin_dir="$out/opt/freedownloadmanager/plugins/sqldrivers"
    if [ -f "$sql_plugin_dir/libqsqlmimer.so" ]; then
      echo "Patching libqsqlmimer.so..."
      patchelf --remove-needed libmimerapi.so "$sql_plugin_dir/libqsqlmimer.so" || echo "Warning: Failed to patch libqsqlmimer.so"
    else
       echo "Info: libqsqlmimer.so not found, skipping."
    fi

    if [ -f "$sql_plugin_dir/libqsqlmysql.so" ]; then
      echo "Patching libqsqlmysql.so..."
      patchelf --remove-needed libmysqlclient.so.21 "$sql_plugin_dir/libqsqlmysql.so" || echo "Warning: Failed to patch libqsqlmysql.so"
    else
      echo "Info: libqsqlmysql.so not found, skipping."
    fi
    echo "Manual SQL dependency removal finished."

    runHook postInstall
  '';

  # postFixup phase removed as rm commands moved to preFixup

  meta = {
    description = "Download manager supporting many protocols";
    homepage = "https://www.freedownloadmanager.org";
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ]; 
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    maintainers = with lib.maintainers; [ scriptod ];
    mainProgram = "fdm";
  };
})
```

and the app is 49MB like you said:
```nix
[abdoz@nixos:~/nixpkgs]$ du -shL ./result
49M	./result
```

Here is the `nix path-info -Sh ./result` btw:

```nix
/nix/store/zrgdph1mhixqzvga385a9ck7yrz654kj-freedownloadmanager-6.26.1.6177	   1.2 GiB
```

@dtomvan
