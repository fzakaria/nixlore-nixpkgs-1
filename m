From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Fri, 01 Mar 2024 14:59:01 +0000
Message-ID: <289642.rc1509124605@nixpkgs.nixlore.dev>
In-Reply-To: <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1509124605
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    mv $out/deltatouch $out/bin
> +    cp --no-preserve=mode ${libdeltachat}/lib/libdeltachat.so $out/lib/libdeltachat.so
> +    cp --no-preserve=mode ${quirc}/lib/libquirc.so.1.0 $out/lib/libquirc.so.1.2
> +  '';

This should fix abunch of things, minor & major.

```suggestion
  postPatch = ''
    # Fix all sorts of install locations
    substituteInPlace CMakeLists.txt \
      --replace-fail 'set(DATA_DIR /)' "set(DATA_DIR $out/share)" \
      --replace-fail 'RUNTIME DESTINATION ''${CMAKE_INSTALL_PREFIX}' 'RUNTIME DESTINATION ''${CMAKE_INSTALL_PREFIX}/bin' \
      --replace-fail 'assets/logo.svg DESTINATION assets' 'assets/logo.svg DESTINATION ''${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/scalable/apps RENAME deltatouch.svg' \
      --replace-fail "\''${DESKTOP_FILE_NAME} DESTINATION \''${DATA_DIR}" "\''${DESKTOP_FILE_NAME} DESTINATION \''${CMAKE_INSTALL_PREFIX}/share/applications"

    substituteInPlace plugins/DeltaHandler/CMakeLists.txt plugins/DTWebEngineProfile/CMakeLists.txt \
      --replace-fail 'set(QT_IMPORTS_DIR "/lib/''${ARCH_TRIPLET}")' 'set(QT_IMPORTS_DIR "${placeholder "out"}/${qt5.qtbase.qtQmlPrefix}")'

    substituteInPlace po/CMakeLists.txt \
      --replace-fail 'INSTALL_DIR ''${CMAKE_INSTALL_LOCALEDIR}/share/locale' 'INSTALL_DIR ''${CMAKE_INSTALL_LOCALEDIR}'

    # Fix import of library dependencies
    substituteInPlace plugins/DeltaHandler/CMakeLists.txt \
      --replace-fail 'IMPORTED_LOCATION "''${CMAKE_CURRENT_BINARY_DIR}/libdeltachat.so"' 'IMPORTED_LOCATION "${lib.getLib libdeltachat}/lib/libdeltachat.so"' \
      --replace-fail 'IMPORTED_LOCATION "''${CMAKE_CURRENT_BINARY_DIR}/libquirc.so.1.2"' 'IMPORTED_LOCATION "${lib.getLib quirc}/lib/libquirc.so.1.0"'

    # Fix icon reference in desktop file
    substituteInPlace deltatouch.desktop.in \
      --replace-fail 'Icon=assets/logo.svg' 'Icon=deltatouch'

    # Make localisation work
    substituteInPlace qml/Main.qml \
      --replace-fail 'Component.onCompleted: {' 'Component.onCompleted: {
        i18n.domain = "deltatouch.lotharketterer"
        i18n.bindtextdomain("deltatouch.lotharketterer", "${placeholder "out"}/share/locale")'
  '';

  postInstall = ''
    # Remove clickable metadata & helpers from out
    rm $out/{manifest.json,share/push*}
  '';
```

1. The fix for the localisation should be submitted upstream if possible, but it might require some logic for the more common click usecase to not break.
2. This still leaves an `$out/share/deltatouch.apparmor` file. I *think* this something exclusively used by click and can be removed, but I wasn't absolutely certain. Please check if that's the case, and remove it / patch the installation to the correct location accordingly.
